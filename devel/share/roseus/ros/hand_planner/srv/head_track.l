;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::head_track)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'head_track (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::HEAD_TRACK")
  (make-package "HAND_PLANNER::HEAD_TRACK"))
(unless (find-package "HAND_PLANNER::HEAD_TRACKREQUEST")
  (make-package "HAND_PLANNER::HEAD_TRACKREQUEST"))
(unless (find-package "HAND_PLANNER::HEAD_TRACKRESPONSE")
  (make-package "HAND_PLANNER::HEAD_TRACKRESPONSE"))

(in-package "ROS")





(defclass hand_planner::head_trackRequest
  :super ros::object
  :slots (_duration_seconds ))

(defmethod hand_planner::head_trackRequest
  (:init
   (&key
    ((:duration_seconds __duration_seconds) 0.0)
    )
   (send-super :init)
   (setq _duration_seconds (float __duration_seconds))
   self)
  (:duration_seconds
   (&optional __duration_seconds)
   (if __duration_seconds (setq _duration_seconds __duration_seconds)) _duration_seconds)
  (:serialization-length
   ()
   (+
    ;; float64 _duration_seconds
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64 _duration_seconds
       (sys::poke _duration_seconds (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64 _duration_seconds
     (setq _duration_seconds (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(defclass hand_planner::head_trackResponse
  :super ros::object
  :slots (_success ))

(defmethod hand_planner::head_trackResponse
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

(defclass hand_planner::head_track
  :super ros::object
  :slots ())

(setf (get hand_planner::head_track :md5sum-) "731ff06c42f90c84fb6b7569644fba82")
(setf (get hand_planner::head_track :datatype-) "hand_planner/head_track")
(setf (get hand_planner::head_track :request) hand_planner::head_trackRequest)
(setf (get hand_planner::head_track :response) hand_planner::head_trackResponse)

(defmethod hand_planner::head_trackRequest
  (:response () (instance hand_planner::head_trackResponse :init)))

(setf (get hand_planner::head_trackRequest :md5sum-) "731ff06c42f90c84fb6b7569644fba82")
(setf (get hand_planner::head_trackRequest :datatype-) "hand_planner/head_trackRequest")
(setf (get hand_planner::head_trackRequest :definition-)
      "float64 duration_seconds
---
bool success 
")

(setf (get hand_planner::head_trackResponse :md5sum-) "731ff06c42f90c84fb6b7569644fba82")
(setf (get hand_planner::head_trackResponse :datatype-) "hand_planner/head_trackResponse")
(setf (get hand_planner::head_trackResponse :definition-)
      "float64 duration_seconds
---
bool success 
")



(provide :hand_planner/head_track "731ff06c42f90c84fb6b7569644fba82")


