;; Auto-generated. Do not edit!


(when (boundp 'gait_planner::Trajectory)
  (if (not (find-package "GAIT_PLANNER"))
    (make-package "GAIT_PLANNER"))
  (shadow 'Trajectory (find-package "GAIT_PLANNER")))
(unless (find-package "GAIT_PLANNER::TRAJECTORY")
  (make-package "GAIT_PLANNER::TRAJECTORY"))
(unless (find-package "GAIT_PLANNER::TRAJECTORYREQUEST")
  (make-package "GAIT_PLANNER::TRAJECTORYREQUEST"))
(unless (find-package "GAIT_PLANNER::TRAJECTORYRESPONSE")
  (make-package "GAIT_PLANNER::TRAJECTORYRESPONSE"))

(in-package "ROS")





(defclass gait_planner::TrajectoryRequest
  :super ros::object
  :slots (_alpha _t_double_support _t_step _step_length _step_width _COM_height _step_count _ankle_height _dt _theta _step_height _com_offset _is_config _hand_swing_angle ))

(defmethod gait_planner::TrajectoryRequest
  (:init
   (&key
    ((:alpha __alpha) 0.0)
    ((:t_double_support __t_double_support) 0.0)
    ((:t_step __t_step) 0.0)
    ((:step_length __step_length) 0.0)
    ((:step_width __step_width) 0.0)
    ((:COM_height __COM_height) 0.0)
    ((:step_count __step_count) 0)
    ((:ankle_height __ankle_height) 0.0)
    ((:dt __dt) 0.0)
    ((:theta __theta) 0.0)
    ((:step_height __step_height) 0.0)
    ((:com_offset __com_offset) 0.0)
    ((:is_config __is_config) nil)
    ((:hand_swing_angle __hand_swing_angle) 0.0)
    )
   (send-super :init)
   (setq _alpha (float __alpha))
   (setq _t_double_support (float __t_double_support))
   (setq _t_step (float __t_step))
   (setq _step_length (float __step_length))
   (setq _step_width (float __step_width))
   (setq _COM_height (float __COM_height))
   (setq _step_count (round __step_count))
   (setq _ankle_height (float __ankle_height))
   (setq _dt (float __dt))
   (setq _theta (float __theta))
   (setq _step_height (float __step_height))
   (setq _com_offset (float __com_offset))
   (setq _is_config __is_config)
   (setq _hand_swing_angle (float __hand_swing_angle))
   self)
  (:alpha
   (&optional __alpha)
   (if __alpha (setq _alpha __alpha)) _alpha)
  (:t_double_support
   (&optional __t_double_support)
   (if __t_double_support (setq _t_double_support __t_double_support)) _t_double_support)
  (:t_step
   (&optional __t_step)
   (if __t_step (setq _t_step __t_step)) _t_step)
  (:step_length
   (&optional __step_length)
   (if __step_length (setq _step_length __step_length)) _step_length)
  (:step_width
   (&optional __step_width)
   (if __step_width (setq _step_width __step_width)) _step_width)
  (:COM_height
   (&optional __COM_height)
   (if __COM_height (setq _COM_height __COM_height)) _COM_height)
  (:step_count
   (&optional __step_count)
   (if __step_count (setq _step_count __step_count)) _step_count)
  (:ankle_height
   (&optional __ankle_height)
   (if __ankle_height (setq _ankle_height __ankle_height)) _ankle_height)
  (:dt
   (&optional __dt)
   (if __dt (setq _dt __dt)) _dt)
  (:theta
   (&optional __theta)
   (if __theta (setq _theta __theta)) _theta)
  (:step_height
   (&optional __step_height)
   (if __step_height (setq _step_height __step_height)) _step_height)
  (:com_offset
   (&optional __com_offset)
   (if __com_offset (setq _com_offset __com_offset)) _com_offset)
  (:is_config
   (&optional (__is_config :null))
   (if (not (eq __is_config :null)) (setq _is_config __is_config)) _is_config)
  (:hand_swing_angle
   (&optional __hand_swing_angle)
   (if __hand_swing_angle (setq _hand_swing_angle __hand_swing_angle)) _hand_swing_angle)
  (:serialization-length
   ()
   (+
    ;; float64 _alpha
    8
    ;; float64 _t_double_support
    8
    ;; float64 _t_step
    8
    ;; float64 _step_length
    8
    ;; float64 _step_width
    8
    ;; float64 _COM_height
    8
    ;; int8 _step_count
    1
    ;; float64 _ankle_height
    8
    ;; float64 _dt
    8
    ;; float64 _theta
    8
    ;; float64 _step_height
    8
    ;; float64 _com_offset
    8
    ;; bool _is_config
    1
    ;; float32 _hand_swing_angle
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _alpha
       (sys::poke _alpha (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _t_double_support
       (sys::poke _t_double_support (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _t_step
       (sys::poke _t_step (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _step_length
       (sys::poke _step_length (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _step_width
       (sys::poke _step_width (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _COM_height
       (sys::poke _COM_height (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; int8 _step_count
       (write-byte _step_count s)
     ;; float64 _ankle_height
       (sys::poke _ankle_height (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _dt
       (sys::poke _dt (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _theta
       (sys::poke _theta (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _step_height
       (sys::poke _step_height (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _com_offset
       (sys::poke _com_offset (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; bool _is_config
       (if _is_config (write-byte -1 s) (write-byte 0 s))
     ;; float32 _hand_swing_angle
       (sys::poke _hand_swing_angle (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _alpha
     (setq _alpha (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _t_double_support
     (setq _t_double_support (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _t_step
     (setq _t_step (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _step_length
     (setq _step_length (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _step_width
     (setq _step_width (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _COM_height
     (setq _COM_height (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; int8 _step_count
     (setq _step_count (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _step_count 127) (setq _step_count (- _step_count 256)))
   ;; float64 _ankle_height
     (setq _ankle_height (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _dt
     (setq _dt (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _theta
     (setq _theta (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _step_height
     (setq _step_height (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _com_offset
     (setq _com_offset (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; bool _is_config
     (setq _is_config (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; float32 _hand_swing_angle
     (setq _hand_swing_angle (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;;
   self)
  )

(defclass gait_planner::TrajectoryResponse
  :super ros::object
  :slots (_result ))

(defmethod gait_planner::TrajectoryResponse
  (:init
   (&key
    ((:result __result) nil)
    )
   (send-super :init)
   (setq _result __result)
   self)
  (:result
   (&optional (__result :null))
   (if (not (eq __result :null)) (setq _result __result)) _result)
  (:serialization-length
   ()
   (+
    ;; bool _result
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _result
       (if _result (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _result
     (setq _result (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass gait_planner::Trajectory
  :super ros::object
  :slots ())

(setf (get gait_planner::Trajectory :md5sum-) "71007361308189900727450cbc4dea4b")
(setf (get gait_planner::Trajectory :datatype-) "gait_planner/Trajectory")
(setf (get gait_planner::Trajectory :request) gait_planner::TrajectoryRequest)
(setf (get gait_planner::Trajectory :response) gait_planner::TrajectoryResponse)

(defmethod gait_planner::TrajectoryRequest
  (:response () (instance gait_planner::TrajectoryResponse :init)))

(setf (get gait_planner::TrajectoryRequest :md5sum-) "71007361308189900727450cbc4dea4b")
(setf (get gait_planner::TrajectoryRequest :datatype-) "gait_planner/TrajectoryRequest")
(setf (get gait_planner::TrajectoryRequest :definition-)
      "float64 alpha
float64 t_double_support
float64 t_step
float64 step_length
float64 step_width
float64 COM_height
int8 step_count
float64 ankle_height
float64 dt
float64 theta
float64 step_height
float64 com_offset
bool is_config
float32 hand_swing_angle   
---
bool result

")

(setf (get gait_planner::TrajectoryResponse :md5sum-) "71007361308189900727450cbc4dea4b")
(setf (get gait_planner::TrajectoryResponse :datatype-) "gait_planner/TrajectoryResponse")
(setf (get gait_planner::TrajectoryResponse :definition-)
      "float64 alpha
float64 t_double_support
float64 t_step
float64 step_length
float64 step_width
float64 COM_height
int8 step_count
float64 ankle_height
float64 dt
float64 theta
float64 step_height
float64 com_offset
bool is_config
float32 hand_swing_angle   
---
bool result

")



(provide :gait_planner/Trajectory "71007361308189900727450cbc4dea4b")


