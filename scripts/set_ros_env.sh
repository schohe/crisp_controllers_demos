# ROS network settings of the pixi environment, run on activation (see [activation] in pixi.toml).
# Your own settings go in scripts/personal_ros_env.sh, which git ignores; without it, the defaults below apply.
# They are not in [activation.env]: pixi exports that after the activation scripts, which would undo personal settings.

ROS_ENV_FILE="$PIXI_PROJECT_ROOT/scripts/personal_ros_env.sh"

if [ -f "$ROS_ENV_FILE" ]; then
    . "$ROS_ENV_FILE"
else
    # Must match crisp_py (see scripts/set_ros_env.sh there), otherwise the two do not find each other.
    export ROS_DOMAIN_ID=100
    export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
    # Keep the simulation off the network, where a real robot may use the same domain.
    export ROS_LOCALHOST_ONLY=0
fi
