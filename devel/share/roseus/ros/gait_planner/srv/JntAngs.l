;; Auto-generated. Do not edit!


(when (boundp 'gait_planner::JntAngs)
  (if (not (find-package "GAIT_PLANNER"))
    (make-package "GAIT_PLANNER"))
  (shadow 'JntAngs (find-package "GAIT_PLANNER")))
(unless (find-package "GAIT_PLANNER::JNTANGS")
  (make-package "GAIT_PLANNER::JNTANGS"))
(unless (find-package "GAIT_PLANNER::JNTANGSREQUEST")
  (make-package "GAIT_PLANNER::JNTANGSREQUEST"))
(unless (find-package "GAIT_PLANNER::JNTANGSRESPONSE")
  (make-package "GAIT_PLANNER::JNTANGSRESPONSE"))

(in-package "ROS")





(defclass gait_planner::JntAngsRequest
  :super ros::object
  :slots (_iter _left_ft _right_ft _config _jnt_vel _accelerometer _gyro _right_bump _left_bump ))

(defmethod gait_planner::JntAngsRequest
  (:init
   (&key
    ((:iter __iter) 0)
    ((:left_ft __left_ft) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:right_ft __right_ft) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:config __config) (make-array 12 :initial-element 0.0 :element-type :float))
    ((:jnt_vel __jnt_vel) (make-array 12 :initial-element 0.0 :element-type :float))
    ((:accelerometer __accelerometer) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:gyro __gyro) (make-array 3 :initial-element 0.0 :element-type :float))
    ((:right_bump __right_bump) (make-array 4 :initial-element 0 :element-type :integer))
    ((:left_bump __left_bump) (make-array 4 :initial-element 0 :element-type :integer))
    )
   (send-super :init)
   (setq _iter (round __iter))
   (setq _left_ft __left_ft)
   (setq _right_ft __right_ft)
   (setq _config __config)
   (setq _jnt_vel __jnt_vel)
   (setq _accelerometer __accelerometer)
   (setq _gyro __gyro)
   (setq _right_bump __right_bump)
   (setq _left_bump __left_bump)
   self)
  (:iter
   (&optional __iter)
   (if __iter (setq _iter __iter)) _iter)
  (:left_ft
   (&optional __left_ft)
   (if __left_ft (setq _left_ft __left_ft)) _left_ft)
  (:right_ft
   (&optional __right_ft)
   (if __right_ft (setq _right_ft __right_ft)) _right_ft)
  (:config
   (&optional __config)
   (if __config (setq _config __config)) _config)
  (:jnt_vel
   (&optional __jnt_vel)
   (if __jnt_vel (setq _jnt_vel __jnt_vel)) _jnt_vel)
  (:accelerometer
   (&optional __accelerometer)
   (if __accelerometer (setq _accelerometer __accelerometer)) _accelerometer)
  (:gyro
   (&optional __gyro)
   (if __gyro (setq _gyro __gyro)) _gyro)
  (:right_bump
   (&optional __right_bump)
   (if __right_bump (setq _right_bump __right_bump)) _right_bump)
  (:left_bump
   (&optional __left_bump)
   (if __left_bump (setq _left_bump __left_bump)) _left_bump)
  (:serialization-length
   ()
   (+
    ;; int32 _iter
    4
    ;; float64[3] _left_ft
    (* 8    3)
    ;; float64[3] _right_ft
    (* 8    3)
    ;; float64[12] _config
    (* 8    12)
    ;; float64[12] _jnt_vel
    (* 8    12)
    ;; float64[3] _accelerometer
    (* 8    3)
    ;; float64[3] _gyro
    (* 8    3)
    ;; int32[4] _right_bump
    (* 4    4)
    ;; int32[4] _left_bump
    (* 4    4)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int32 _iter
       (write-long _iter s)
     ;; float64[3] _left_ft
     (dotimes (i 3)
       (sys::poke (elt _left_ft i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _right_ft
     (dotimes (i 3)
       (sys::poke (elt _right_ft i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[12] _config
     (dotimes (i 12)
       (sys::poke (elt _config i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[12] _jnt_vel
     (dotimes (i 12)
       (sys::poke (elt _jnt_vel i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _accelerometer
     (dotimes (i 3)
       (sys::poke (elt _accelerometer i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[3] _gyro
     (dotimes (i 3)
       (sys::poke (elt _gyro i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; int32[4] _right_bump
     (dotimes (i 4)
       (write-long (elt _right_bump i) s)
       )
     ;; int32[4] _left_bump
     (dotimes (i 4)
       (write-long (elt _left_bump i) s)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int32 _iter
     (setq _iter (sys::peek buf ptr- :integer)) (incf ptr- 4)
   ;; float64[3] _left_ft
   (dotimes (i (length _left_ft))
     (setf (elt _left_ft i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _right_ft
   (dotimes (i (length _right_ft))
     (setf (elt _right_ft i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[12] _config
   (dotimes (i (length _config))
     (setf (elt _config i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[12] _jnt_vel
   (dotimes (i (length _jnt_vel))
     (setf (elt _jnt_vel i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _accelerometer
   (dotimes (i (length _accelerometer))
     (setf (elt _accelerometer i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; float64[3] _gyro
   (dotimes (i (length _gyro))
     (setf (elt _gyro i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     )
   ;; int32[4] _right_bump
   (dotimes (i (length _right_bump))
     (setf (elt _right_bump i) (sys::peek buf ptr- :integer)) (incf ptr- 4)
     )
   ;; int32[4] _left_bump
   (dotimes (i (length _left_bump))
     (setf (elt _left_bump i) (sys::peek buf ptr- :integer)) (incf ptr- 4)
     )
   ;;
   self)
  )

(defclass gait_planner::JntAngsResponse
  :super ros::object
  :slots (_jnt_angs _status ))

(defmethod gait_planner::JntAngsResponse
  (:init
   (&key
    ((:jnt_angs __jnt_angs) (make-array 12 :initial-element 0.0 :element-type :float))
    ((:status __status) 0)
    )
   (send-super :init)
   (setq _jnt_angs __jnt_angs)
   (setq _status (round __status))
   self)
  (:jnt_angs
   (&optional __jnt_angs)
   (if __jnt_angs (setq _jnt_angs __jnt_angs)) _jnt_angs)
  (:status
   (&optional __status)
   (if __status (setq _status __status)) _status)
  (:serialization-length
   ()
   (+
    ;; float32[12] _jnt_angs
    (* 4    12)
    ;; int8 _status
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; float32[12] _jnt_angs
     (dotimes (i 12)
       (sys::poke (elt _jnt_angs i) (send s :buffer) (send s :count) :float) (incf (stream-count s) 4)
       )
     ;; int8 _status
       (write-byte _status s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; float32[12] _jnt_angs
   (dotimes (i (length _jnt_angs))
     (setf (elt _jnt_angs i) (sys::peek buf ptr- :float)) (incf ptr- 4)
     )
   ;; int8 _status
     (setq _status (sys::peek buf ptr- :char)) (incf ptr- 1)
     (if (> _status 127) (setq _status (- _status 256)))
   ;;
   self)
  )

(defclass gait_planner::JntAngs
  :super ros::object
  :slots ())

(setf (get gait_planner::JntAngs :md5sum-) "fbb7ac35d65990f4d0320b27a7bdc3d8")
(setf (get gait_planner::JntAngs :datatype-) "gait_planner/JntAngs")
(setf (get gait_planner::JntAngs :request) gait_planner::JntAngsRequest)
(setf (get gait_planner::JntAngs :response) gait_planner::JntAngsResponse)

(defmethod gait_planner::JntAngsRequest
  (:response () (instance gait_planner::JntAngsResponse :init)))

(setf (get gait_planner::JntAngsRequest :md5sum-) "fbb7ac35d65990f4d0320b27a7bdc3d8")
(setf (get gait_planner::JntAngsRequest :datatype-) "gait_planner/JntAngsRequest")
(setf (get gait_planner::JntAngsRequest :definition-)
      "int32 iter
float64[3] left_ft
float64[3] right_ft
float64[12] config
float64[12] jnt_vel
float64[3] accelerometer
float64[3] gyro
int32[4] right_bump
int32[4] left_bump
---
float32[12] jnt_angs
int8 status
")

(setf (get gait_planner::JntAngsResponse :md5sum-) "fbb7ac35d65990f4d0320b27a7bdc3d8")
(setf (get gait_planner::JntAngsResponse :datatype-) "gait_planner/JntAngsResponse")
(setf (get gait_planner::JntAngsResponse :definition-)
      "int32 iter
float64[3] left_ft
float64[3] right_ft
float64[12] config
float64[12] jnt_vel
float64[3] accelerometer
float64[3] gyro
int32[4] right_bump
int32[4] left_bump
---
float32[12] jnt_angs
int8 status
")



(provide :gait_planner/JntAngs "fbb7ac35d65990f4d0320b27a7bdc3d8")


