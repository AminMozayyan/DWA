;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::headkeyboardjog)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'headkeyboardjog (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::HEADKEYBOARDJOG")
  (make-package "HAND_PLANNER::HEADKEYBOARDJOG"))
(unless (find-package "HAND_PLANNER::HEADKEYBOARDJOGREQUEST")
  (make-package "HAND_PLANNER::HEADKEYBOARDJOGREQUEST"))
(unless (find-package "HAND_PLANNER::HEADKEYBOARDJOGRESPONSE")
  (make-package "HAND_PLANNER::HEADKEYBOARDJOGRESPONSE"))

(in-package "ROS")





(defclass hand_planner::headkeyboardjogRequest
  :super ros::object
  :slots ())

(defmethod hand_planner::headkeyboardjogRequest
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

(defclass hand_planner::headkeyboardjogResponse
  :super ros::object
  :slots (_success _message ))

(defmethod hand_planner::headkeyboardjogResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass hand_planner::headkeyboardjog
  :super ros::object
  :slots ())

(setf (get hand_planner::headkeyboardjog :md5sum-) "937c9679a518e3a18d831e57125ea522")
(setf (get hand_planner::headkeyboardjog :datatype-) "hand_planner/headkeyboardjog")
(setf (get hand_planner::headkeyboardjog :request) hand_planner::headkeyboardjogRequest)
(setf (get hand_planner::headkeyboardjog :response) hand_planner::headkeyboardjogResponse)

(defmethod hand_planner::headkeyboardjogRequest
  (:response () (instance hand_planner::headkeyboardjogResponse :init)))

(setf (get hand_planner::headkeyboardjogRequest :md5sum-) "937c9679a518e3a18d831e57125ea522")
(setf (get hand_planner::headkeyboardjogRequest :datatype-) "hand_planner/headkeyboardjogRequest")
(setf (get hand_planner::headkeyboardjogRequest :definition-)
      "---
bool success
string message

")

(setf (get hand_planner::headkeyboardjogResponse :md5sum-) "937c9679a518e3a18d831e57125ea522")
(setf (get hand_planner::headkeyboardjogResponse :datatype-) "hand_planner/headkeyboardjogResponse")
(setf (get hand_planner::headkeyboardjogResponse :definition-)
      "---
bool success
string message

")



(provide :hand_planner/headkeyboardjog "937c9679a518e3a18d831e57125ea522")


