;; Auto-generated. Do not edit!


(when (boundp 'gait_planner::getdata)
  (if (not (find-package "GAIT_PLANNER"))
    (make-package "GAIT_PLANNER"))
  (shadow 'getdata (find-package "GAIT_PLANNER")))
(unless (find-package "GAIT_PLANNER::GETDATA")
  (make-package "GAIT_PLANNER::GETDATA"))
(unless (find-package "GAIT_PLANNER::GETDATAREQUEST")
  (make-package "GAIT_PLANNER::GETDATAREQUEST"))
(unless (find-package "GAIT_PLANNER::GETDATARESPONSE")
  (make-package "GAIT_PLANNER::GETDATARESPONSE"))

(in-package "ROS")





(defclass gait_planner::getdataRequest
  :super ros::object
  :slots (_time ))

(defmethod gait_planner::getdataRequest
  (:init
   (&key
    ((:time __time) 0.0)
    )
   (send-super :init)
   (setq _time (float __time))
   self)
  (:time
   (&optional __time)
   (if __time (setq _time __time)) _time)
  (:serialization-length
   ()
   (+
    ;; float64 _time
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _time
       (sys::poke _time (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _time
     (setq _time (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(defclass gait_planner::getdataResponse
  :super ros::object
  :slots ())

(defmethod gait_planner::getdataResponse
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

(defclass gait_planner::getdata
  :super ros::object
  :slots ())

(setf (get gait_planner::getdata :md5sum-) "be5310e7aa4c90cdee120add91648cee")
(setf (get gait_planner::getdata :datatype-) "gait_planner/getdata")
(setf (get gait_planner::getdata :request) gait_planner::getdataRequest)
(setf (get gait_planner::getdata :response) gait_planner::getdataResponse)

(defmethod gait_planner::getdataRequest
  (:response () (instance gait_planner::getdataResponse :init)))

(setf (get gait_planner::getdataRequest :md5sum-) "be5310e7aa4c90cdee120add91648cee")
(setf (get gait_planner::getdataRequest :datatype-) "gait_planner/getdataRequest")
(setf (get gait_planner::getdataRequest :definition-)
      "float64 time
---
")

(setf (get gait_planner::getdataResponse :md5sum-) "be5310e7aa4c90cdee120add91648cee")
(setf (get gait_planner::getdataResponse :datatype-) "gait_planner/getdataResponse")
(setf (get gait_planner::getdataResponse :definition-)
      "float64 time
---
")



(provide :gait_planner/getdata "be5310e7aa4c90cdee120add91648cee")


