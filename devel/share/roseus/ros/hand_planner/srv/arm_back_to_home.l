;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::arm_back_to_home)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'arm_back_to_home (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::ARM_BACK_TO_HOME")
  (make-package "HAND_PLANNER::ARM_BACK_TO_HOME"))
(unless (find-package "HAND_PLANNER::ARM_BACK_TO_HOMEREQUEST")
  (make-package "HAND_PLANNER::ARM_BACK_TO_HOMEREQUEST"))
(unless (find-package "HAND_PLANNER::ARM_BACK_TO_HOMERESPONSE")
  (make-package "HAND_PLANNER::ARM_BACK_TO_HOMERESPONSE"))

(in-package "ROS")





(defclass hand_planner::arm_back_to_homeRequest
  :super ros::object
  :slots ())

(defmethod hand_planner::arm_back_to_homeRequest
  (:init
   (&key
    )
   (send-super :init)
   self)
  (:serialization-length
   ()
   (+
    0
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;;
   self)
  )

(defclass hand_planner::arm_back_to_homeResponse
  :super ros::object
  :slots (_success ))

(defmethod hand_planner::arm_back_to_homeResponse
  (:init
   (&key
    ((:success __success) nil)
    )
   (send-super :init)
   (setq _success __success)
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass hand_planner::arm_back_to_home
  :super ros::object
  :slots ())

(setf (get hand_planner::arm_back_to_home :md5sum-) "358e233cde0c8a8bcfea4ce193f8fc15")
(setf (get hand_planner::arm_back_to_home :datatype-) "hand_planner/arm_back_to_home")
(setf (get hand_planner::arm_back_to_home :request) hand_planner::arm_back_to_homeRequest)
(setf (get hand_planner::arm_back_to_home :response) hand_planner::arm_back_to_homeResponse)

(defmethod hand_planner::arm_back_to_homeRequest
  (:response () (instance hand_planner::arm_back_to_homeResponse :init)))

(setf (get hand_planner::arm_back_to_homeRequest :md5sum-) "358e233cde0c8a8bcfea4ce193f8fc15")
(setf (get hand_planner::arm_back_to_homeRequest :datatype-) "hand_planner/arm_back_to_homeRequest")
(setf (get hand_planner::arm_back_to_homeRequest :definition-)
      "---
bool success

")

(setf (get hand_planner::arm_back_to_homeResponse :md5sum-) "358e233cde0c8a8bcfea4ce193f8fc15")
(setf (get hand_planner::arm_back_to_homeResponse :datatype-) "hand_planner/arm_back_to_homeResponse")
(setf (get hand_planner::arm_back_to_homeResponse :definition-)
      "---
bool success

")



(provide :hand_planner/arm_back_to_home "358e233cde0c8a8bcfea4ce193f8fc15")


