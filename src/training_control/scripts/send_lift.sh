#!/bin/bash
source /opt/ros/jazzy/setup.bash
source ~/training_ws/install/local_setup.bash
ros2 action send_goal /arm_controller/follow_joint_trajectory \
  control_msgs/action/FollowJointTrajectory \
  "{
    trajectory: {
      joint_names: [arm_1_joint, arm_2_joint, arm_3_joint, arm_4_joint],
      points: [
        {positions: [0.0, 1.25, -1.25, 1.6], time_from_start: {sec: 2, nanosec: 0}},
        {positions: [0.0, 0.9, -0.9, 1.6], time_from_start: {sec: 4, nanosec: 0}}
      ]
    }
  }"
