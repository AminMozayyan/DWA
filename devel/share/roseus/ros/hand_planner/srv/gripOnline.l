;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::gripOnline)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'gripOnline (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::GRIPONLINE")
  (make-package "HAND_PLANNER::GRIPONLINE"))
(unless (find-package "HAND_PLANNER::GRIPONLINEREQUEST")
  (make-package "HAND_PLANNER::GRIPONLINEREQUEST"))
(unless (find-package "HAND_PLANNER::GRIPONLINERESPONSE")
  (make-package "HAND_PLANNER::GRIPONLINERESPONSE"))

(in-package "ROS")





(defclass hand_planner::gripOnlineRequest
  :super ros::object
  :slots (_start ))

(defmethod hand_planner::gripOnlineRequest
  (:init
   (&key
    ((:start __start) "")
    )
   (send-super :init)
   (setq _start (string __start))
   self)
  (:start
   (&optional __start)
   (if __start (setq _start __start)) _start)
  (:serialization-length
   ()
   (+
    ;; string _start
    4 (length _start)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _start
       (write-long (length _start) s) (princ _start s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _start
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _start (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass hand_planner::gripOnlineResponse
  :super ros::object
  :slots (_finish ))

(defmethod hand_planner::gripOnlineResponse
  (:init
   (&key
    ((:finish __finish) "")
    )
   (send-super :init)
   (setq _finish (string __finish))
   self)
  (:finish
   (&optional __finish)
   (if __finish (setq _finish __finish)) _finish)
  (:serialization-length
   ()
   (+
    ;; string _finish
    4 (length _finish)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _finish
       (write-long (length _finish) s) (princ _finish s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _finish
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _finish (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass hand_planner::gripOnline
  :super ros::object
  :slots ())

(setf (get hand_planner::gripOnline :md5sum-) "fa28e77b8a1dcde11cf9b68339ca8216")
(setf (get hand_planner::gripOnline :datatype-) "hand_planner/gripOnline")
(setf (get hand_planner::gripOnline :request) hand_planner::gripOnlineRequest)
(setf (get hand_planner::gripOnline :response) hand_planner::gripOnlineResponse)

(defmethod hand_planner::gripOnlineRequest
  (:response () (instance hand_planner::gripOnlineResponse :init)))

(setf (get hand_planner::gripOnlineRequest :md5sum-) "fa28e77b8a1dcde11cf9b68339ca8216")
(setf (get hand_planner::gripOnlineRequest :datatype-) "hand_planner/gripOnlineRequest")
(setf (get hand_planner::gripOnlineRequest :definition-)
      "string start
---
string finish

")

(setf (get hand_planner::gripOnlineResponse :md5sum-) "fa28e77b8a1dcde11cf9b68339ca8216")
(setf (get hand_planner::gripOnlineResponse :datatype-) "hand_planner/gripOnlineResponse")
(setf (get hand_planner::gripOnlineResponse :definition-)
      "string start
---
string finish

")



(provide :hand_planner/gripOnline "fa28e77b8a1dcde11cf9b68339ca8216")


