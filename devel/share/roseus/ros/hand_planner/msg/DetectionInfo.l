;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::DetectionInfo)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'DetectionInfo (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::DETECTIONINFO")
  (make-package "HAND_PLANNER::DETECTIONINFO"))

(in-package "ROS")
;;//! \htmlinclude DetectionInfo.msg.html


(defclass hand_planner::DetectionInfo
  :super ros::object
  :slots (_distance _class_id _x _y _height _width ))

(defmethod hand_planner::DetectionInfo
  (:init
   (&key
    ((:distance __distance) 0.0)
    ((:class_id __class_id) 0)
    ((:x __x) 0)
    ((:y __y) 0)
    ((:height __height) 0)
    ((:width __width) 0)
    )
   (send-super :init)
   (setq _distance (float __distance))
   (setq _class_id (round __class_id))
   (setq _x (round __x))
   (setq _y (round __y))
   (setq _height (round __height))
   (setq _width (round __width))
   self)
  (:distance
   (&optional __distance)
   (if __distance (setq _distance __distance)) _distance)
  (:class_id
   (&optional __class_id)
   (if __class_id (setq _class_id __class_id)) _class_id)
  (:x
   (&optional __x)
   (if __x (setq _x __x)) _x)
  (:y
   (&optional __y)
   (if __y (setq _y __y)) _y)
  (:height
   (&optional __height)
   (if __height (setq _height __height)) _height)
  (:width
   (&optional __width)
   (if __width (setq _width __width)) _width)
  (:serialization-length
   ()
   (+
    ;; float32 _distance
    4
    ;; int32 _class_id
    4
    ;; int32 _x
    4
    ;; int32 _y
    4
    ;; int32 _height
    4
    ;; int32 _width
    4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32 _distance
       (sys::poke _distance (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
     ;; int32 _class_id
       (write-long _class_id s)
     ;; int32 _x
       (write-long _x s)
     ;; int32 _y
       (write-long _y s)
     ;; int32 _height
       (write-long _height s)
     ;; int32 _width
       (write-long _width s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32 _distance
     (setq _distance (sys::peek buf ptr- :float)) (incf ptr- 4)
   ;; int32 _class_id
     (setq _class_id (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _x
     (setq _x (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _y
     (setq _y (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _height
     (setq _height (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; int32 _width
     (setq _width (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;;
   self)
  )

(setf (get hand_planner::DetectionInfo :md5sum-) "1600d8ac66a2fe6cb84c7a0a6b80a8a7")
(setf (get hand_planner::DetectionInfo :datatype-) "hand_planner/DetectionInfo")
(setf (get hand_planner::DetectionInfo :definition-)
      "float32 distance
int32 class_id
int32 x
int32 y
int32 height
int32 width

")



(provide :hand_planner/DetectionInfo "1600d8ac66a2fe6cb84c7a0a6b80a8a7")


