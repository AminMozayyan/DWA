# Install script for directory: /home/mozayyan/dwa_ws/src/surenaV_core/hand_planner

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/home/mozayyan/dwa_ws/install")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/hand_planner/msg" TYPE FILE FILES
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfo.msg"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/msg/DetectionInfoArray.msg"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/hand_planner/srv" TYPE FILE FILES
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_single.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/move_hand_both.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/gripOnline.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/SetTargetClass.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/head_track.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/WriteString.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/PickAndMove.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/KeyboardJog.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/headkeyboardjog.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandGeneral.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/MoveHandsGeneral.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerControl.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/FingerScenario.srv"
    "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/srv/arm_back_to_home.srv"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/hand_planner/cmake" TYPE FILE FILES "/home/mozayyan/dwa_ws/build/surenaV_core/hand_planner/catkin_generated/installspace/hand_planner-msg-paths.cmake")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include" TYPE DIRECTORY FILES "/home/mozayyan/dwa_ws/devel/include/hand_planner")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/roseus/ros" TYPE DIRECTORY FILES "/home/mozayyan/dwa_ws/devel/share/roseus/ros/hand_planner")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/common-lisp/ros" TYPE DIRECTORY FILES "/home/mozayyan/dwa_ws/devel/share/common-lisp/ros/hand_planner")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/gennodejs/ros" TYPE DIRECTORY FILES "/home/mozayyan/dwa_ws/devel/share/gennodejs/ros/hand_planner")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  execute_process(COMMAND "/usr/bin/python3" -m compileall "/home/mozayyan/dwa_ws/devel/lib/python3/dist-packages/hand_planner")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/python3/dist-packages" TYPE DIRECTORY FILES "/home/mozayyan/dwa_ws/devel/lib/python3/dist-packages/hand_planner")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig" TYPE FILE FILES "/home/mozayyan/dwa_ws/build/surenaV_core/hand_planner/catkin_generated/installspace/hand_planner.pc")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/hand_planner/cmake" TYPE FILE FILES "/home/mozayyan/dwa_ws/build/surenaV_core/hand_planner/catkin_generated/installspace/hand_planner-msg-extras.cmake")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/hand_planner/cmake" TYPE FILE FILES
    "/home/mozayyan/dwa_ws/build/surenaV_core/hand_planner/catkin_generated/installspace/hand_plannerConfig.cmake"
    "/home/mozayyan/dwa_ws/build/surenaV_core/hand_planner/catkin_generated/installspace/hand_plannerConfig-version.cmake"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/hand_planner" TYPE FILE FILES "/home/mozayyan/dwa_ws/src/surenaV_core/hand_planner/package.xml")
endif()

