;; Auto-generated. Do not edit!


(when (boundp 'gait_planner::command)
  (if (not (find-package "GAIT_PLANNER"))
    (make-package "GAIT_PLANNER"))
  (shadow 'command (find-package "GAIT_PLANNER")))
(unless (find-package "GAIT_PLANNER::COMMAND")
  (make-package "GAIT_PLANNER::COMMAND"))
(unless (find-package "GAIT_PLANNER::COMMANDREQUEST")
  (make-package "GAIT_PLANNER::COMMANDREQUEST"))
(unless (find-package "GAIT_PLANNER::COMMANDRESPONSE")
  (make-package "GAIT_PLANNER::COMMANDRESPONSE"))

(in-package "ROS")





(defclass gait_planner::commandRequest
  :super ros::object
  :slots (_motor_id _angle ))

(defmethod gait_planner::commandRequest
  (:init
   (&key
    ((:motor_id __motor_id) 0)
    ((:angle __angle) 0.0)
    )
   (send-super :init)
   (setq _motor_id (round __motor_id))
   (setq _angle (float __angle))
   self)
  (:motor_id
   (&optional __motor_id)
   (if __motor_id (setq _motor_id __motor_id)) _motor_id)
  (:angle
   (&optional __angle)
   (if __angle (setq _angle __angle)) _angle)
  (:serialization-length
   ()
   (+
    ;; int8 _motor_id
    1
    ;; float64 _angle
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int8 _motor_id
       (write-byte _motor_id s)
     ;; float64 _angle
       (sys::poke _angle (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int8 _motor_id
     (setq _motor_id (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _motor_id 127) (setq _motor_id (- _motor_id 256)))
   ;; float64 _angle
     (setq _angle (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(defclass gait_planner::commandResponse
  :super ros::object
  :slots (_result ))

(defmethod gait_planner::commandResponse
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

(defclass gait_planner::command
  :super ros::object
  :slots ())

(setf (get gait_planner::command :md5sum-) "9673c60e01def21421d60907d42ed765")
(setf (get gait_planner::command :datatype-) "gait_planner/command")
(setf (get gait_planner::command :request) gait_planner::commandRequest)
(setf (get gait_planner::command :response) gait_planner::commandResponse)

(defmethod gait_planner::commandRequest
  (:response () (instance gait_planner::commandResponse :init)))

(setf (get gait_planner::commandRequest :md5sum-) "9673c60e01def21421d60907d42ed765")
(setf (get gait_planner::commandRequest :datatype-) "gait_planner/commandRequest")
(setf (get gait_planner::commandRequest :definition-)
      "int8 motor_id
float64 angle
---
bool result
")

(setf (get gait_planner::commandResponse :md5sum-) "9673c60e01def21421d60907d42ed765")
(setf (get gait_planner::commandResponse :datatype-) "gait_planner/commandResponse")
(setf (get gait_planner::commandResponse :definition-)
      "int8 motor_id
float64 angle
---
bool result
")



(provide :gait_planner/command "9673c60e01def21421d60907d42ed765")


