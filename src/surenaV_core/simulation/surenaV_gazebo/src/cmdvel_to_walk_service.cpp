#include <ros/ros.h>
#include <geometry_msgs/Twist.h>
#include <std_msgs/Float64MultiArray.h>
#include <ros/package.h>
#include "Robot.h"
#include <mutex>
#include <memory>
#include <array>
#include <cmath>

class CmdVelToWalkService
{
private:
    ros::NodeHandle nh_;
    ros::Subscriber cmd_sub_;
    ros::Publisher gazebo_joint_pub_;
    ros::Timer planner_timer_;
    ros::Timer execution_timer_;
    std::unique_ptr<Robot> robot_;

    geometry_msgs::Twist latest_cmd_;
    std::mutex cmd_mutex_;

    bool has_cmd_ = false;
    bool is_executing_ = false;   // planning/executing a generated trajectory
    bool traj_ready_ = false;     // trajectory has been generated and can be played

    int traj_iter_ = 0;
    int traj_size_ = 0;
    const double dt_ = 0.005;
    std::array<double, 12> last_leg_config_{{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0}};

public:
    CmdVelToWalkService()
    {
        cmd_sub_ = nh_.subscribe("/cmd_vel", 1, &CmdVelToWalkService::cmdCallback, this);
        gazebo_joint_pub_ = nh_.advertise<std_msgs::Float64MultiArray>("/joint_angles_gazebo", 10);

        const std::string config_path = ros::package::getPath("gait_planner") + "/config/surenav_config.json";
        robot_.reset(new Robot(&nh_, config_path, true));

        initializeHeightTransition();

        planner_timer_ = nh_.createTimer(ros::Duration(0.1), &CmdVelToWalkService::plannerTimerCallback, this);
        execution_timer_ = nh_.createTimer(ros::Duration(dt_), &CmdVelToWalkService::executionTimerCallback, this);

        ROS_INFO("cmd_vel to direct Robot planner bridge started.");
    }

    void cmdCallback(const geometry_msgs::Twist::ConstPtr& msg)
    {
        std::lock_guard<std::mutex> lock(cmd_mutex_);
        latest_cmd_ = *msg;
        has_cmd_ = true;
    }

    void plannerTimerCallback(const ros::TimerEvent&)
    {
        if (is_executing_ || !has_cmd_)
            return;

        geometry_msgs::Twist cmd;

        {
            std::lock_guard<std::mutex> lock(cmd_mutex_);
            cmd = latest_cmd_;
        }

        // Convert cmd_vel to walking parameters
        double step_length = 0.0;
        double theta = 0.0;
        int step_count = 3;



        if (cmd.linear.x > 0 && std::abs(cmd.angular.z) < 0.05)
            {
                step_length = cmd.linear.x;
                theta = 0.0;
                step_count = 3;
            }
        else if (cmd.linear.x > 0 && cmd.angular.z > 0.05)
            {
                step_length = -cmd.linear.x;
                theta = std::abs(cmd.angular.z);
                step_count = 3;
            }
        else if (cmd.linear.x > 0 && cmd.angular.z < -0.05)
            {
                step_length = cmd.linear.x;
                theta = std::abs(cmd.angular.z);
                step_count = 3;
            }
        else if (cmd.linear.x < 0)
            {
                step_length = cmd.linear.x;
                theta = 0.0;
                step_count = 2;
            }
        else
            {
                return;
            }

        planTrajectory(step_length, theta, step_count);
    }

    void initializeHeightTransition()
    {
        double init_com_pos[3] = {0.0, 0.0, 0.71};
        double init_com_orient[3] = {0.0, 0.0, 0.0};
        double final_com_pos[3] = {0.0, 0.0, 0.68};
        double final_com_orient[3] = {0.0, 0.0, 0.0};
        double init_lankle_pos[3] = {0.0, 0.0975, 0.0};
        double init_lankle_orient[3] = {0.0, 0.0, 0.0};
        double final_lankle_pos[3] = {0.0, 0.0975, 0.0};
        double final_lankle_orient[3] = {0.0, 0.0, 0.0};
        double init_rankle_pos[3] = {0.0, -0.0975, 0.0};
        double init_rankle_orient[3] = {0.0, 0.0, 0.0};
        double final_rankle_pos[3] = {0.0, -0.0975, 0.0};
        double final_rankle_orient[3] = {0.0, 0.0, 0.0};

        robot_->generalTrajGen(dt_, 2.0, init_com_pos, final_com_pos, init_com_orient, final_com_orient,
                               init_lankle_pos, final_lankle_pos, init_lankle_orient, final_lankle_orient,
                               init_rankle_pos, final_rankle_pos, init_rankle_orient, final_rankle_orient);
    }

    void planTrajectory(double step_length, double theta, int step_count)
    {
        const double alpha = 0.44;
        const double t_double_support = 0.1;
        const double t_step = 1.0;
        const double step_width = 0.0;
        const double COM_height = 0.68;
        const double ankle_height = 0.025;
        const double step_height = 0.0;
        const double slope = 0.0;
        const double com_offset = 0.01;
        const bool is_config = false;
        const double hand_swing_angle_deg = 15.0;

        is_executing_ = true;
        traj_ready_ = false;

        robot_->trajGen(step_count, t_step, alpha, t_double_support, COM_height, step_length,
                        step_width, dt_, theta, ankle_height, step_height, slope, com_offset, is_config);
        robot_->handMotion(t_step, step_count, hand_swing_angle_deg, dt_, false, true);

        traj_size_ = robot_->getTrajSize();
        traj_iter_ = 0;
        traj_ready_ = (traj_size_ > 0);

        if (!traj_ready_)
        {
            ROS_WARN("Generated trajectory is empty.");
            is_executing_ = false;
            return;
        }
    }

    void executionTimerCallback(const ros::TimerEvent&)
    {
        if (!is_executing_ || !traj_ready_ || traj_iter_ >= traj_size_)
            return;

        double jnt_vel[12] = {0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0};
        double right_ft[3] = {0.0, 0.0, 0.0};
        double left_ft[3] = {0.0, 0.0, 0.0};
        int right_bump[4] = {0, 0, 0, 0};
        int left_bump[4] = {0, 0, 0, 0};
        double gyro[3] = {0.0, 0.0, 0.0};
        double accelerometer[3] = {0.0, 0.0, 0.0};
        double jnt_command[12] = {0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0};
        int status = 0;

        if (!robot_->getJointAngs(traj_iter_, last_leg_config_.data(), jnt_vel, right_ft, left_ft,
                                  right_bump, left_bump, gyro, accelerometer, jnt_command, status))
        {
            ROS_WARN("Robot::getJointAngs failed at iteration %d", traj_iter_);
        }
        else
        {
            for (size_t i = 0; i < last_leg_config_.size(); ++i)
                last_leg_config_[i] = jnt_command[i];

            const double* q_gazebo = robot_->getRobotGazeboCommands();
            std_msgs::Float64MultiArray msg;
            msg.data.resize(29, 0.0);
            for (size_t i = 0; i < msg.data.size(); ++i)
                msg.data[i] = q_gazebo[i];
            gazebo_joint_pub_.publish(msg);
        }

        ++traj_iter_;

        if (traj_iter_ >= traj_size_)
        {
            robot_->resetTraj();
            traj_ready_ = false;
            is_executing_ = false;
        }
    }
};

int main(int argc, char** argv)
{
    ros::init(argc, argv, "cmdvel_to_walk_service");

    CmdVelToWalkService node;

    ros::spin();
    return 0;
}