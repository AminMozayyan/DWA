;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::DetectionInfoArray)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'DetectionInfoArray (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::DETECTIONINFOARRAY")
  (make-package "HAND_PLANNER::DETECTIONINFOARRAY"))

(in-package "ROS")
;;//! \htmlinclude DetectionInfoArray.msg.html


(defclass hand_planner::DetectionInfoArray
  :super ros::object
  :slots (_detections ))

(defmethod hand_planner::DetectionInfoArray
  (:init
   (&key
    ((:detections __detections) ())
    )
   (send-super :init)
   (setq _detections __detections)
   self)
  (:detections
   (&rest __detections)
   (if (keywordp (car __detections))
       (send* _detections __detections)
     (progn
       (if __detections (setq _detections (car __detections)))
       _detections)))
  (:serialization-length
   ()
   (+
    ;; hand_planner/DetectionInfo[] _detections
    (apply #'+ (send-all _detections :serialization-length)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; hand_planner/DetectionInfo[] _detections
     (write-long (length _detections) s)
     (dolist (elem _detections)
       (send elem :serialize s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; hand_planner/DetectionInfo[] _detections
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _detections (let (r) (dotimes (i n) (push (instance hand_planner::DetectionInfo :init) r)) r))
     (dolist (elem- _detections)
     (send elem- :deserialize buf ptr-) (incf ptr- (send elem- :serialization-length))
     ))
   ;;
   self)
  )

(setf (get hand_planner::DetectionInfoArray :md5sum-) "194f877c386c137c071a873a543ae6e0")
(setf (get hand_planner::DetectionInfoArray :datatype-) "hand_planner/DetectionInfoArray")
(setf (get hand_planner::DetectionInfoArray :definition-)
      "DetectionInfo[] detections

================================================================================
MSG: hand_planner/DetectionInfo
float32 distance
int32 class_id
int32 x
int32 y
int32 height
int32 width

")



(provide :hand_planner/DetectionInfoArray "194f877c386c137c071a873a543ae6e0")


