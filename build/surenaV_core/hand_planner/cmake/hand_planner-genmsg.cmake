# generated from genmsg/cmake/pkg-genmsg.cmake.em

message(STATUS "hand_planner: 2 messages, 14 services")

set(MSG_I_FLAGS "-Ihand_planner:/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg;-Istd_msgs:/opt/ros/noetic/share/std_msgs/cmake/../msg;-Igeometry_msgs:/opt/ros/noetic/share/geometry_msgs/cmake/../msg")

# Find all generators
find_package(gencpp REQUIRED)
find_package(geneus REQUIRED)
find_package(genlisp REQUIRED)
find_package(gennodejs REQUIRED)
find_package(genpy REQUIRED)

add_custom_target(hand_planner_generate_messages ALL)

# verify that message/service dependencies have not changed since configure



get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg" "hand_planner/DetectionInfo"
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv" ""
)

get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv" NAME_WE)
add_custom_target(_hand_planner_generate_messages_check_deps_${_filename}
  COMMAND ${CATKIN_ENV} ${PYTHON_EXECUTABLE} ${GENMSG_CHECK_DEPS_SCRIPT} "hand_planner" "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv" ""
)

#
#  langs = gencpp;geneus;genlisp;gennodejs;genpy
#

### Section generating for lang: gencpp
### Generating Messages
_generate_msg_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_msg_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg"
  "${MSG_I_FLAGS}"
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg"
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)

### Generating Services
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)
_generate_srv_cpp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
)

### Generating Module File
_generate_module_cpp(hand_planner
  ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
  "${ALL_GEN_OUTPUT_FILES_cpp}"
)

add_custom_target(hand_planner_generate_messages_cpp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_cpp}
)
add_dependencies(hand_planner_generate_messages hand_planner_generate_messages_cpp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_cpp _hand_planner_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(hand_planner_gencpp)
add_dependencies(hand_planner_gencpp hand_planner_generate_messages_cpp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS hand_planner_generate_messages_cpp)

### Section generating for lang: geneus
### Generating Messages
_generate_msg_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_msg_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg"
  "${MSG_I_FLAGS}"
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg"
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)

### Generating Services
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)
_generate_srv_eus(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
)

### Generating Module File
_generate_module_eus(hand_planner
  ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
  "${ALL_GEN_OUTPUT_FILES_eus}"
)

add_custom_target(hand_planner_generate_messages_eus
  DEPENDS ${ALL_GEN_OUTPUT_FILES_eus}
)
add_dependencies(hand_planner_generate_messages hand_planner_generate_messages_eus)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_eus _hand_planner_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(hand_planner_geneus)
add_dependencies(hand_planner_geneus hand_planner_generate_messages_eus)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS hand_planner_generate_messages_eus)

### Section generating for lang: genlisp
### Generating Messages
_generate_msg_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_msg_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg"
  "${MSG_I_FLAGS}"
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg"
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)

### Generating Services
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)
_generate_srv_lisp(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
)

### Generating Module File
_generate_module_lisp(hand_planner
  ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
  "${ALL_GEN_OUTPUT_FILES_lisp}"
)

add_custom_target(hand_planner_generate_messages_lisp
  DEPENDS ${ALL_GEN_OUTPUT_FILES_lisp}
)
add_dependencies(hand_planner_generate_messages hand_planner_generate_messages_lisp)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_lisp _hand_planner_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(hand_planner_genlisp)
add_dependencies(hand_planner_genlisp hand_planner_generate_messages_lisp)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS hand_planner_generate_messages_lisp)

### Section generating for lang: gennodejs
### Generating Messages
_generate_msg_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_msg_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg"
  "${MSG_I_FLAGS}"
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg"
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)

### Generating Services
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)
_generate_srv_nodejs(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
)

### Generating Module File
_generate_module_nodejs(hand_planner
  ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
  "${ALL_GEN_OUTPUT_FILES_nodejs}"
)

add_custom_target(hand_planner_generate_messages_nodejs
  DEPENDS ${ALL_GEN_OUTPUT_FILES_nodejs}
)
add_dependencies(hand_planner_generate_messages hand_planner_generate_messages_nodejs)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_nodejs _hand_planner_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(hand_planner_gennodejs)
add_dependencies(hand_planner_gennodejs hand_planner_generate_messages_nodejs)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS hand_planner_generate_messages_nodejs)

### Section generating for lang: genpy
### Generating Messages
_generate_msg_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_msg_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg"
  "${MSG_I_FLAGS}"
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg"
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)

### Generating Services
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)
_generate_srv_py(hand_planner
  "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv"
  "${MSG_I_FLAGS}"
  ""
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
)

### Generating Module File
_generate_module_py(hand_planner
  ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
  "${ALL_GEN_OUTPUT_FILES_py}"
)

add_custom_target(hand_planner_generate_messages_py
  DEPENDS ${ALL_GEN_OUTPUT_FILES_py}
)
add_dependencies(hand_planner_generate_messages hand_planner_generate_messages_py)

# add dependencies to all check dependencies targets
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})
get_filename_component(_filename "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv" NAME_WE)
add_dependencies(hand_planner_generate_messages_py _hand_planner_generate_messages_check_deps_${_filename})

# target for backward compatibility
add_custom_target(hand_planner_genpy)
add_dependencies(hand_planner_genpy hand_planner_generate_messages_py)

# register target for catkin_package(EXPORTED_TARGETS)
list(APPEND ${PROJECT_NAME}_EXPORTED_TARGETS hand_planner_generate_messages_py)



if(gencpp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gencpp_INSTALL_DIR}/hand_planner
    DESTINATION ${gencpp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_cpp)
  add_dependencies(hand_planner_generate_messages_cpp std_msgs_generate_messages_cpp)
endif()
if(TARGET std_srvs_generate_messages_cpp)
  add_dependencies(hand_planner_generate_messages_cpp std_srvs_generate_messages_cpp)
endif()
if(TARGET geometry_msgs_generate_messages_cpp)
  add_dependencies(hand_planner_generate_messages_cpp geometry_msgs_generate_messages_cpp)
endif()

if(geneus_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${geneus_INSTALL_DIR}/hand_planner
    DESTINATION ${geneus_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_eus)
  add_dependencies(hand_planner_generate_messages_eus std_msgs_generate_messages_eus)
endif()
if(TARGET std_srvs_generate_messages_eus)
  add_dependencies(hand_planner_generate_messages_eus std_srvs_generate_messages_eus)
endif()
if(TARGET geometry_msgs_generate_messages_eus)
  add_dependencies(hand_planner_generate_messages_eus geometry_msgs_generate_messages_eus)
endif()

if(genlisp_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genlisp_INSTALL_DIR}/hand_planner
    DESTINATION ${genlisp_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_lisp)
  add_dependencies(hand_planner_generate_messages_lisp std_msgs_generate_messages_lisp)
endif()
if(TARGET std_srvs_generate_messages_lisp)
  add_dependencies(hand_planner_generate_messages_lisp std_srvs_generate_messages_lisp)
endif()
if(TARGET geometry_msgs_generate_messages_lisp)
  add_dependencies(hand_planner_generate_messages_lisp geometry_msgs_generate_messages_lisp)
endif()

if(gennodejs_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner)
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${gennodejs_INSTALL_DIR}/hand_planner
    DESTINATION ${gennodejs_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_nodejs)
  add_dependencies(hand_planner_generate_messages_nodejs std_msgs_generate_messages_nodejs)
endif()
if(TARGET std_srvs_generate_messages_nodejs)
  add_dependencies(hand_planner_generate_messages_nodejs std_srvs_generate_messages_nodejs)
endif()
if(TARGET geometry_msgs_generate_messages_nodejs)
  add_dependencies(hand_planner_generate_messages_nodejs geometry_msgs_generate_messages_nodejs)
endif()

if(genpy_INSTALL_DIR AND EXISTS ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner)
  install(CODE "execute_process(COMMAND \"/usr/bin/python3\" -m compileall \"${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner\")")
  # install generated code
  install(
    DIRECTORY ${CATKIN_DEVEL_PREFIX}/${genpy_INSTALL_DIR}/hand_planner
    DESTINATION ${genpy_INSTALL_DIR}
  )
endif()
if(TARGET std_msgs_generate_messages_py)
  add_dependencies(hand_planner_generate_messages_py std_msgs_generate_messages_py)
endif()
if(TARGET std_srvs_generate_messages_py)
  add_dependencies(hand_planner_generate_messages_py std_srvs_generate_messages_py)
endif()
if(TARGET geometry_msgs_generate_messages_py)
  add_dependencies(hand_planner_generate_messages_py geometry_msgs_generate_messages_py)
endif()
