# training_control

Ubuntu 24.04 + ROS 2 Jazzy + Gazebo Harmonic 公共考核 A 部分。

## 构建
source /opt/ros/jazzy/setup.bash
cd ~/training_ws
rosdep install --from-paths src --ignore-src --rosdistro jazzy -y
colcon build --symlink-install
source install/local_setup.bash

## 启动仿真
ros2 launch training_bringup sim.launch.py robot_xacro:=/home/xuexin/training_ws/src/training_control/urdf/training_robot.urdf.xacro

A4 固定工位加 spawn:=pickup。

## 拉起控制器
ros2 launch training_control spawn_controllers.launch.py
ros2 control list_controllers

## A2 键盘
python3 $(ros2 pkg prefix training_control)/share/training_control/scripts/twist_bridge.py --ros-args -p use_sim_time:=true
ros2 run teleop_twist_keyboard teleop_twist_keyboard

反馈：
ros2 topic echo /joint_states --once
ros2 topic echo /diff_drive_controller/odom --once

## A3 机械臂
~/send_approach.sh
~/send_lift.sh

## A4 吸盘
ros2 topic echo /suction/sealed --qos-durability transient_local
ros2 service call /suction/set std_srvs/srv/SetBool "{data: true}"
~/send_lift.sh

## 开源包与 AI
使用 ros2_control、controller_manager、joint_state_broadcaster、diff_drive_controller、joint_trajectory_controller、gz_ros2_control、teleop_twist_keyboard。AI 用于辅助生成模板和排查报错，参数与验证均已实际运行确认。
