;; Auto-generated. Do not edit!


(when (boundp 'robot_manager::JointCommand)
  (if (not (find-package "ROBOT_MANAGER"))
    (make-package "ROBOT_MANAGER"))
  (shadow 'JointCommand (find-package "ROBOT_MANAGER")))
(unless (find-package "ROBOT_MANAGER::JOINTCOMMAND")
  (make-package "ROBOT_MANAGER::JOINTCOMMAND"))
(unless (find-package "ROBOT_MANAGER::JOINTCOMMANDREQUEST")
  (make-package "ROBOT_MANAGER::JOINTCOMMANDREQUEST"))
(unless (find-package "ROBOT_MANAGER::JOINTCOMMANDRESPONSE")
  (make-package "ROBOT_MANAGER::JOINTCOMMANDRESPONSE"))

(in-package "ROS")





(defclass robot_manager::JointCommandRequest
  :super ros::object
  :slots (_id _angle ))

(defmethod robot_manager::JointCommandRequest
  (:init
   (&key
    ((:id __id) 0)
    ((:angle __angle) 0.0)
    )
   (send-super :init)
   (setq _id (round __id))
   (setq _angle (float __angle))
   self)
  (:id
   (&optional __id)
   (if __id (setq _id __id)) _id)
  (:angle
   (&optional __angle)
   (if __angle (setq _angle __angle)) _angle)
  (:serialization-length
   ()
   (+
    ;; int32 _id
    4
    ;; float64 _angle
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _id
       (write-long _id s)
     ;; float64 _angle
       (sys::poke _angle (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _id
     (setq _id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float64 _angle
     (setq _angle (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(defclass robot_manager::JointCommandResponse
  :super ros::object
  :slots (_result ))

(defmethod robot_manager::JointCommandResponse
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

(defclass robot_manager::JointCommand
  :super ros::object
  :slots ())

(setf (get robot_manager::JointCommand :md5sum-) "12561f1521a323b71d41e55eb5f7e81c")
(setf (get robot_manager::JointCommand :datatype-) "robot_manager/JointCommand")
(setf (get robot_manager::JointCommand :request) robot_manager::JointCommandRequest)
(setf (get robot_manager::JointCommand :response) robot_manager::JointCommandResponse)

(defmethod robot_manager::JointCommandRequest
  (:response () (instance robot_manager::JointCommandResponse :init)))

(setf (get robot_manager::JointCommandRequest :md5sum-) "12561f1521a323b71d41e55eb5f7e81c")
(setf (get robot_manager::JointCommandRequest :datatype-) "robot_manager/JointCommandRequest")
(setf (get robot_manager::JointCommandRequest :definition-)
      "int32 id
float64 angle
---
bool result

")

(setf (get robot_manager::JointCommandResponse :md5sum-) "12561f1521a323b71d41e55eb5f7e81c")
(setf (get robot_manager::JointCommandResponse :datatype-) "robot_manager/JointCommandResponse")
(setf (get robot_manager::JointCommandResponse :definition-)
      "int32 id
float64 angle
---
bool result

")



(provide :robot_manager/JointCommand "12561f1521a323b71d41e55eb5f7e81c")


