#include <ros/ros.h>
#include <gazebo_msgs/ModelStates.h>
#include <tf/transform_broadcaster.h>
#include <tf/transform_datatypes.h>

class GazeboTFPublisher
{
private:
    ros::Subscriber sub_;
    tf::TransformBroadcaster br_;
    std::string robot_name_;
    ros::Time last_stamp_;

public:
    GazeboTFPublisher(ros::NodeHandle& nh)
    {
        nh.param<std::string>("robot_name", robot_name_, "surenaV");
        sub_ = nh.subscribe("/gazebo/model_states", 1,
                            &GazeboTFPublisher::callback, this);
    }

    void callback(const gazebo_msgs::ModelStates::ConstPtr& msg)
    {
        int index = -1;

        for (size_t i = 0; i < msg->name.size(); ++i)
        {
            if (msg->name[i] == robot_name_)
            {
                index = i;
                break;
            }
        }

        if (index == -1)
            return;

        const geometry_msgs::Pose& pose = msg->pose[index];

        tf::Transform odom_to_footprint;
        odom_to_footprint.setOrigin(tf::Vector3(
            pose.position.x,
            pose.position.y,
            0.0));  // footprint

        tf::Quaternion q_base(
            pose.orientation.x,
            pose.orientation.y,
            pose.orientation.z,
            pose.orientation.w);

        const double yaw = tf::getYaw(q_base);
        tf::Quaternion q_yaw_only;
        q_yaw_only.setRPY(0.0, 0.0, yaw);
        odom_to_footprint.setRotation(q_yaw_only);

        ros::Time stamp = ros::Time::now();
        if (!last_stamp_.isZero() && stamp <= last_stamp_)
        {
            stamp = last_stamp_ + ros::Duration(1e-4);
        }
        last_stamp_ = stamp;

        br_.sendTransform(tf::StampedTransform(
            odom_to_footprint,
            stamp,
            "odom",
            "base_footprint"));

        // base_link offset (height)
        tf::Transform link_tf;
        link_tf.setOrigin(tf::Vector3(0, 0, pose.position.z));
        link_tf.setRotation(tf::Quaternion(0, 0, 0, 1));

        br_.sendTransform(tf::StampedTransform(
            link_tf,
            stamp,
            "base_footprint",
            "base_link"));
    }
};

int main(int argc, char** argv)
{
    ros::init(argc, argv, "gazebo_tf_publisher");
    ros::NodeHandle nh;

    GazeboTFPublisher node(nh);

    ros::spin();
    return 0;
}