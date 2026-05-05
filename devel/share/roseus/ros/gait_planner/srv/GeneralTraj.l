;; Auto-generated. Do not edit!


(when (boundp 'gait_planner::GeneralTraj)
  (if (not (find-package "GAIT_PLANNER"))
    (make-package "GAIT_PLANNER"))
  (shadow 'GeneralTraj (find-package "GAIT_PLANNER")))
(unless (find-package "GAIT_PLANNER::GENERALTRAJ")
  (make-package "GAIT_PLANNER::GENERALTRAJ"))
(unless (find-package "GAIT_PLANNER::GENERALTRAJREQUEST")
  (make-package "GAIT_PLANNER::GENERALTRAJREQUEST"))
(unless (find-package "GAIT_PLANNER::GENERALTRAJRESPONSE")
  (make-package "GAIT_PLANNER::GENERALTRAJRESPONSE"))

(in-package "ROS")





(defclass gait_planner::GeneralTrajRequest
  :super ros::object
  :slots (_init_com_pos _init_com_orient _final_com_pos _final_com_orient _init_lankle_pos _init_lankle_orient _final_lankle_pos _final_lankle_orient _init_rankle_pos _init_rankle_orient _final_rankle_pos _final_rankle_orient _time _dt ))

(defmethod gait_planner::GeneralTrajRequest
  (:init
   (&key
    ((:init_com_pos __init_com_pos) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:init_com_orient __init_com_orient) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:final_com_pos __final_com_pos) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:final_com_orient __final_com_orient) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:init_lankle_pos __init_lankle_pos) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:init_lankle_orient __init_lankle_orient) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:final_lankle_pos __final_lankle_pos) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:final_lankle_orient __final_lankle_orient) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:init_rankle_pos __init_rankle_pos) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:init_rankle_orient __init_rankle_orient) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:final_rankle_pos __final_rankle_pos) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:final_rankle_orient __final_rankle_orient) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:time __time) 0.0)
    ((:dt __dt) 0.0)
    )
   (send-super :init)
   (setq _init_com_pos __init_com_pos)
   (setq _init_com_orient __init_com_orient)
   (setq _final_com_pos __final_com_pos)
   (setq _final_com_orient __final_com_orient)
   (setq _init_lankle_pos __init_lankle_pos)
   (setq _init_lankle_orient __init_lankle_orient)
   (setq _final_lankle_pos __final_lankle_pos)
   (setq _final_lankle_orient __final_lankle_orient)
   (setq _init_rankle_pos __init_rankle_pos)
   (setq _init_rankle_orient __init_rankle_orient)
   (setq _final_rankle_pos __final_rankle_pos)
   (setq _final_rankle_orient __final_rankle_orient)
   (setq _time (float __time))
   (setq _dt (float __dt))
   self)
  (:init_com_pos
   (&optional __init_com_pos)
   (if __init_com_pos (setq _init_com_pos __init_com_pos)) _init_com_pos)
  (:init_com_orient
   (&optional __init_com_orient)
   (if __init_com_orient (setq _init_com_orient __init_com_orient)) _init_com_orient)
  (:final_com_pos
   (&optional __final_com_pos)
   (if __final_com_pos (setq _final_com_pos __final_com_pos)) _final_com_pos)
  (:final_com_orient
   (&optional __final_com_orient)
   (if __final_com_orient (setq _final_com_orient __final_com_orient)) _final_com_orient)
  (:init_lankle_pos
   (&optional __init_lankle_pos)
   (if __init_lankle_pos (setq _init_lankle_pos __init_lankle_pos)) _init_lankle_pos)
  (:init_lankle_orient
   (&optional __init_lankle_orient)
   (if __init_lankle_orient (setq _init_lankle_orient __init_lankle_orient)) _init_lankle_orient)
  (:final_lankle_pos
   (&optional __final_lankle_pos)
   (if __final_lankle_pos (setq _final_lankle_pos __final_lankle_pos)) _final_lankle_pos)
  (:final_lankle_orient
   (&optional __final_lankle_orient)
   (if __final_lankle_orient (setq _final_lankle_orient __final_lankle_orient)) _final_lankle_orient)
  (:init_rankle_pos
   (&optional __init_rankle_pos)
   (if __init_rankle_pos (setq _init_rankle_pos __init_rankle_pos)) _init_rankle_pos)
  (:init_rankle_orient
   (&optional __init_rankle_orient)
   (if __init_rankle_orient (setq _init_rankle_orient __init_rankle_orient)) _init_rankle_orient)
  (:final_rankle_pos
   (&optional __final_rankle_pos)
   (if __final_rankle_pos (setq _final_rankle_pos __final_rankle_pos)) _final_rankle_pos)
  (:final_rankle_orient
   (&optional __final_rankle_orient)
   (if __final_rankle_orient (setq _final_rankle_orient __final_rankle_orient)) _final_rankle_orient)
  (:time
   (&optional __time)
   (if __time (setq _time __time)) _time)
  (:dt
   (&optional __dt)
   (if __dt (setq _dt __dt)) _dt)
  (:serialization-length
   ()
   (+
    ;; float64[3] _init_com_pos
    (* 8    3)
    ;; float64[3] _init_com_orient
    (* 8    3)
    ;; float64[3] _final_com_pos
    (* 8    3)
    ;; float64[3] _final_com_orient
    (* 8    3)
    ;; float64[3] _init_lankle_pos
    (* 8    3)
    ;; float64[3] _init_lankle_orient
    (* 8    3)
    ;; float64[3] _final_lankle_pos
    (* 8    3)
    ;; float64[3] _final_lankle_orient
    (* 8    3)
    ;; float64[3] _init_rankle_pos
    (* 8    3)
    ;; float64[3] _init_rankle_orient
    (* 8    3)
    ;; float64[3] _final_rankle_pos
    (* 8    3)
    ;; float64[3] _final_rankle_orient
    (* 8    3)
    ;; float64 _time
    8
    ;; float64 _dt
    8
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float64[3] _init_com_pos
     (dotimes (i 3)
       (sys::poke (elt _init_com_pos i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _init_com_orient
     (dotimes (i 3)
       (sys::poke (elt _init_com_orient i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _final_com_pos
     (dotimes (i 3)
       (sys::poke (elt _final_com_pos i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _final_com_orient
     (dotimes (i 3)
       (sys::poke (elt _final_com_orient i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _init_lankle_pos
     (dotimes (i 3)
       (sys::poke (elt _init_lankle_pos i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _init_lankle_orient
     (dotimes (i 3)
       (sys::poke (elt _init_lankle_orient i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _final_lankle_pos
     (dotimes (i 3)
       (sys::poke (elt _final_lankle_pos i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _final_lankle_orient
     (dotimes (i 3)
       (sys::poke (elt _final_lankle_orient i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _init_rankle_pos
     (dotimes (i 3)
       (sys::poke (elt _init_rankle_pos i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _init_rankle_orient
     (dotimes (i 3)
       (sys::poke (elt _init_rankle_orient i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _final_rankle_pos
     (dotimes (i 3)
       (sys::poke (elt _final_rankle_pos i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _final_rankle_orient
     (dotimes (i 3)
       (sys::poke (elt _final_rankle_orient i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64 _time
       (sys::poke _time (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;; float64 _dt
       (sys::poke _dt (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float64[3] _init_com_pos
   (dotimes (i (length _init_com_pos))
     (setf (elt _init_com_pos i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _init_com_orient
   (dotimes (i (length _init_com_orient))
     (setf (elt _init_com_orient i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _final_com_pos
   (dotimes (i (length _final_com_pos))
     (setf (elt _final_com_pos i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _final_com_orient
   (dotimes (i (length _final_com_orient))
     (setf (elt _final_com_orient i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _init_lankle_pos
   (dotimes (i (length _init_lankle_pos))
     (setf (elt _init_lankle_pos i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _init_lankle_orient
   (dotimes (i (length _init_lankle_orient))
     (setf (elt _init_lankle_orient i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _final_lankle_pos
   (dotimes (i (length _final_lankle_pos))
     (setf (elt _final_lankle_pos i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _final_lankle_orient
   (dotimes (i (length _final_lankle_orient))
     (setf (elt _final_lankle_orient i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _init_rankle_pos
   (dotimes (i (length _init_rankle_pos))
     (setf (elt _init_rankle_pos i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _init_rankle_orient
   (dotimes (i (length _init_rankle_orient))
     (setf (elt _init_rankle_orient i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _final_rankle_pos
   (dotimes (i (length _final_rankle_pos))
     (setf (elt _final_rankle_pos i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _final_rankle_orient
   (dotimes (i (length _final_rankle_orient))
     (setf (elt _final_rankle_orient i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64 _time
     (setq _time (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;; float64 _dt
     (setq _dt (sys::peek buf ptr- :double)) (incf ptr- 8)
   ;;
   self)
  )

(defclass gait_planner::GeneralTrajResponse
  :super ros::object
  :slots (_duration ))

(defmethod gait_planner::GeneralTrajResponse
  (:init
   (&key
    ((:duration __duration) 0)
    )
   (send-super :init)
   (setq _duration (round __duration))
   self)
  (:duration
   (&optional __duration)
   (if __duration (setq _duration __duration)) _duration)
  (:serialization-length
   ()
   (+
    ;; int32 _duration
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _duration
       (write-long _duration s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _duration
     (setq _duration (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(defclass gait_planner::GeneralTraj
  :super ros::object
  :slots ())

(setf (get gait_planner::GeneralTraj :md5sum-) "84e3b77f8a65d39028e5c8695de83e13")
(setf (get gait_planner::GeneralTraj :datatype-) "gait_planner/GeneralTraj")
(setf (get gait_planner::GeneralTraj :request) gait_planner::GeneralTrajRequest)
(setf (get gait_planner::GeneralTraj :response) gait_planner::GeneralTrajResponse)

(defmethod gait_planner::GeneralTrajRequest
  (:response () (instance gait_planner::GeneralTrajResponse :init)))

(setf (get gait_planner::GeneralTrajRequest :md5sum-) "84e3b77f8a65d39028e5c8695de83e13")
(setf (get gait_planner::GeneralTrajRequest :datatype-) "gait_planner/GeneralTrajRequest")
(setf (get gait_planner::GeneralTrajRequest :definition-)
      "float64[3] init_com_pos
float64[3] init_com_orient
float64[3] final_com_pos
float64[3] final_com_orient
float64[3] init_lankle_pos
float64[3] init_lankle_orient
float64[3] final_lankle_pos
float64[3] final_lankle_orient
float64[3] init_rankle_pos
float64[3] init_rankle_orient
float64[3] final_rankle_pos
float64[3] final_rankle_orient
float64 time
float64 dt
---
int32 duration
")

(setf (get gait_planner::GeneralTrajResponse :md5sum-) "84e3b77f8a65d39028e5c8695de83e13")
(setf (get gait_planner::GeneralTrajResponse :datatype-) "gait_planner/GeneralTrajResponse")
(setf (get gait_planner::GeneralTrajResponse :definition-)
      "float64[3] init_com_pos
float64[3] init_com_orient
float64[3] final_com_pos
float64[3] final_com_orient
float64[3] init_lankle_pos
float64[3] init_lankle_orient
float64[3] final_lankle_pos
float64[3] final_lankle_orient
float64[3] init_rankle_pos
float64[3] init_rankle_orient
float64[3] final_rankle_pos
float64[3] final_rankle_orient
float64 time
float64 dt
---
int32 duration
")



(provide :gait_planner/GeneralTraj "84e3b77f8a65d39028e5c8695de83e13")


