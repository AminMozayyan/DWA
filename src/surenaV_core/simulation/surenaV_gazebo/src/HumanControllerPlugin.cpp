#include <gazebo/gazebo.hh>
#include <gazebo/physics/physics.hh>
#include <gazebo/common/common.hh>
#include <ignition/math/Vector3.hh>

#include <vector>
#include <string>
#include <cmath>
#include <cstdlib>

namespace gazebo
{

class SimpleHumanCrowdPlugin : public ModelPlugin
{
public:

  void Load(physics::ModelPtr _model, sdf::ElementPtr) override
  {
    world = _model->GetWorld();

    physics = world->Physics();

    prefix = "human";

    v0 = 0.25;
    v_max = 0.45;

    separation_radius = 1.2;
    obstacle_radius   = 1.8;

    xmin = -10.5;
    xmax =  10.5;
    ymin = -10.5;
    ymax =  10.5;

    last_time = world->SimTime();

    ray = boost::dynamic_pointer_cast<physics::RayShape>(
      physics->CreateShape("ray", physics::CollisionPtr()));

    for (auto m : world->Models())
    {
      std::string n = m->GetName();

      if (n.find(prefix) != std::string::npos)
        humans.push_back(m);
      else
        obstacles.push_back(m);
    }

    goals.resize(humans.size());
    for (size_t i = 0; i < humans.size(); i++)
      goals[i] = RandomGoal();

    updateConn = event::Events::ConnectWorldUpdateBegin(
      std::bind(&SimpleHumanCrowdPlugin::OnUpdate, this));
  }

private:

  ignition::math::Vector3d RandomGoal()
  {
    double x = xmin + (double(rand()) / RAND_MAX) * (xmax - xmin);
    double y = ymin + (double(rand()) / RAND_MAX) * (ymax - ymin);
    return {x, y, 0};
  }

  double RayDistance(const ignition::math::Vector3d &start,
                     const ignition::math::Vector3d &dir)
  {
    double max_range = 2.5;

    ray->SetPoints(start, start + dir * max_range);

    std::string entity;
    double dist;

    ray->GetIntersection(dist, entity);

    if (dist < 0 || dist > max_range)
      return max_range;

    return dist;
  }

  void OnUpdate()
  {
    auto now = world->SimTime();
    double dt = (now - last_time).Double();
    if (dt <= 0) return;
    last_time = now;

    for (size_t i = 0; i < humans.size(); i++)
    {
      auto me = humans[i];
      if (!me) continue;

      auto pose = me->WorldPose();
      ignition::math::Vector3d pos = pose.Pos();
      pos.Z() = 0.0;

      double yaw = pose.Rot().Yaw();

      ignition::math::Vector3d v_cmd(0,0,0);

      // =========================
      // GOAL ATTRACTION
      // =========================
      ignition::math::Vector3d to_goal = goals[i] - pos;

      if (to_goal.Length() < 0.8)
        goals[i] = RandomGoal();
      else
        v_cmd += to_goal.Normalized() * v0;

      // =========================
      // HUMAN SEPARATION
      // =========================
      for (size_t j = 0; j < humans.size(); j++)
      {
        if (i == j) continue;

        auto other = humans[j];
        if (!other) continue;

        auto op = other->WorldPose().Pos();
        op.Z() = 0.0;

        ignition::math::Vector3d diff = pos - op;
        double d = diff.Length();

        if (d < separation_radius && d > 0.01)
        {
          double w = (separation_radius - d) / separation_radius;
          v_cmd += diff.Normalized() * w * 0.8;
        }
      }

      // =========================
      // REAL OBSTACLE AVOIDANCE (FIXED)
      // =========================
      std::vector<ignition::math::Vector3d> dirs = {
        {1,0,0},{0.7,0.7,0},{0,1,0},{-0.7,0.7,0},
        {-1,0,0},{-0.7,-0.7,0},{0,-1,0},{0.7,-0.7,0}
      };

      for (auto &d : dirs)
      {
        double dist = RayDistance(pos, d.Normalized());

        if (dist < 1.5)
        {
          double w = (1.5 - dist) / 1.5;
          v_cmd += (-d.Normalized()) * w * 2.0;
        }
      }

      // =========================
      // BOUNDARY FORCE
      // =========================
      double margin = 2.0;

      if (pos.X() < xmin + margin)
        v_cmd.X() += (xmin + margin - pos.X()) * 0.5;

      if (pos.X() > xmax - margin)
        v_cmd.X() -= (pos.X() - (xmax - margin)) * 0.5;

      if (pos.Y() < ymin + margin)
        v_cmd.Y() += (ymin + margin - pos.Y()) * 0.5;

      if (pos.Y() > ymax - margin)
        v_cmd.Y() -= (pos.Y() - (ymax - margin)) * 0.5;

      // =========================
      // STABILITY FIX
      // =========================
      v_cmd *= 0.92;

      if (v_cmd.Length() > v_max)
        v_cmd = v_cmd.Normalized() * v_max;

      if (v_cmd.Length() > 1e-3)
        yaw = std::atan2(v_cmd.Y(), v_cmd.X()) + M_PI_2;

      ignition::math::Pose3d new_pose;
      new_pose.Pos() = pos;
      new_pose.Rot() = ignition::math::Quaterniond(0,0,yaw);

      me->SetWorldPose(new_pose);
      me->SetLinearVel(v_cmd);
      me->SetAngularVel(ignition::math::Vector3d::Zero);
    }
  }

private:

  physics::WorldPtr world;
  physics::PhysicsEnginePtr physics;
  physics::RayShapePtr ray;

  event::ConnectionPtr updateConn;
  common::Time last_time;

  std::vector<physics::ModelPtr> humans;
  std::vector<physics::ModelPtr> obstacles;
  std::vector<ignition::math::Vector3d> goals;

  std::string prefix;

  double v0;
  double v_max;

  double separation_radius;
  double obstacle_radius;

  double xmin, xmax, ymin, ymax;
};

GZ_REGISTER_MODEL_PLUGIN(SimpleHumanCrowdPlugin)

}