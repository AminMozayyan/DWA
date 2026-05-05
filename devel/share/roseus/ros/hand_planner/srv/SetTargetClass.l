;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::SetTargetClass)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'SetTargetClass (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::SETTARGETCLASS")
  (make-package "HAND_PLANNER::SETTARGETCLASS"))
(unless (find-package "HAND_PLANNER::SETTARGETCLASSREQUEST")
  (make-package "HAND_PLANNER::SETTARGETCLASSREQUEST"))
(unless (find-package "HAND_PLANNER::SETTARGETCLASSRESPONSE")
  (make-package "HAND_PLANNER::SETTARGETCLASSRESPONSE"))

(in-package "ROS")





(defclass hand_planner::SetTargetClassRequest
  :super ros::object
  :slots (_class_name ))

(defmethod hand_planner::SetTargetClassRequest
  (:init
   (&key
    ((:class_name __class_name) "")
    )
   (send-super :init)
   (setq _class_name (string __class_name))
   self)
  (:class_name
   (&optional __class_name)
   (if __class_name (setq _class_name __class_name)) _class_name)
  (:serialization-length
   ()
   (+
    ;; string _class_name
    4 (length _class_name)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _class_name
       (write-long (length _class_name) s) (princ _class_name s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _class_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _class_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass hand_planner::SetTargetClassResponse
  :super ros::object
  :slots (_class_id ))

(defmethod hand_planner::SetTargetClassResponse
  (:init
   (&key
    ((:class_id __class_id) 0)
    )
   (send-super :init)
   (setq _class_id (round __class_id))
   self)
  (:class_id
   (&optional __class_id)
   (if __class_id (setq _class_id __class_id)) _class_id)
  (:serialization-length
   ()
   (+
    ;; int32 _class_id
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _class_id
       (write-long _class_id s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _class_id
     (setq _class_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass hand_planner::SetTargetClass
  :super ros::object
  :slots ())

(setf (get hand_planner::SetTargetClass :md5sum-) "cc4fa6f2b96f4ff2cece1d82b3aa4e87")
(setf (get hand_planner::SetTargetClass :datatype-) "hand_planner/SetTargetClass")
(setf (get hand_planner::SetTargetClass :request) hand_planner::SetTargetClassRequest)
(setf (get hand_planner::SetTargetClass :response) hand_planner::SetTargetClassResponse)

(defmethod hand_planner::SetTargetClassRequest
  (:response () (instance hand_planner::SetTargetClassResponse :init)))

(setf (get hand_planner::SetTargetClassRequest :md5sum-) "cc4fa6f2b96f4ff2cece1d82b3aa4e87")
(setf (get hand_planner::SetTargetClassRequest :datatype-) "hand_planner/SetTargetClassRequest")
(setf (get hand_planner::SetTargetClassRequest :definition-)
      "string class_name
---
int32 class_id
")

(setf (get hand_planner::SetTargetClassResponse :md5sum-) "cc4fa6f2b96f4ff2cece1d82b3aa4e87")
(setf (get hand_planner::SetTargetClassResponse :datatype-) "hand_planner/SetTargetClassResponse")
(setf (get hand_planner::SetTargetClassResponse :definition-)
      "string class_name
---
int32 class_id
")



(provide :hand_planner/SetTargetClass "cc4fa6f2b96f4ff2cece1d82b3aa4e87")


