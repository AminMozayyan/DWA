;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::WriteString)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'WriteString (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::WRITESTRING")
  (make-package "HAND_PLANNER::WRITESTRING"))
(unless (find-package "HAND_PLANNER::WRITESTRINGREQUEST")
  (make-package "HAND_PLANNER::WRITESTRINGREQUEST"))
(unless (find-package "HAND_PLANNER::WRITESTRINGRESPONSE")
  (make-package "HAND_PLANNER::WRITESTRINGRESPONSE"))

(in-package "ROS")





(defclass hand_planner::WriteStringRequest
  :super ros::object
  :slots (_data ))

(defmethod hand_planner::WriteStringRequest
  (:init
   (&key
    ((:data __data) "")
    )
   (send-super :init)
   (setq _data (string __data))
   self)
  (:data
   (&optional __data)
   (if __data (setq _data __data)) _data)
  (:serialization-length
   ()
   (+
    ;; string _data
    4 (length _data)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _data
       (write-long (length _data) s) (princ _data s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _data
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _data (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass hand_planner::WriteStringResponse
  :super ros::object
  :slots (_success ))

(defmethod hand_planner::WriteStringResponse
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

(defclass hand_planner::WriteString
  :super ros::object
  :slots ())

(setf (get hand_planner::WriteString :md5sum-) "e7ac98ca304b04e45988c61adb6bc4ce")
(setf (get hand_planner::WriteString :datatype-) "hand_planner/WriteString")
(setf (get hand_planner::WriteString :request) hand_planner::WriteStringRequest)
(setf (get hand_planner::WriteString :response) hand_planner::WriteStringResponse)

(defmethod hand_planner::WriteStringRequest
  (:response () (instance hand_planner::WriteStringResponse :init)))

(setf (get hand_planner::WriteStringRequest :md5sum-) "e7ac98ca304b04e45988c61adb6bc4ce")
(setf (get hand_planner::WriteStringRequest :datatype-) "hand_planner/WriteStringRequest")
(setf (get hand_planner::WriteStringRequest :definition-)
      "string data
---
bool success

")

(setf (get hand_planner::WriteStringResponse :md5sum-) "e7ac98ca304b04e45988c61adb6bc4ce")
(setf (get hand_planner::WriteStringResponse :datatype-) "hand_planner/WriteStringResponse")
(setf (get hand_planner::WriteStringResponse :definition-)
      "string data
---
bool success

")



(provide :hand_planner/WriteString "e7ac98ca304b04e45988c61adb6bc4ce")


