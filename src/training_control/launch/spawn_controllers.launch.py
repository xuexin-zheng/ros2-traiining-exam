from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    return LaunchDescription([
        Node(
            package='controller_manager',
            executable='spawner',
            arguments=[
                'joint_state_broadcaster',
                'diff_drive_controller',
                'arm_controller',
                '--controller-manager', '/controller_manager',
            ],
            parameters=[{'use_sim_time': True}],
            output='screen',
        ),
    ])
