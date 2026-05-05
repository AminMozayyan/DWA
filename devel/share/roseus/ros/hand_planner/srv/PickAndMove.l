;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::PickAndMove)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'PickAndMove (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::PICKANDMOVE")
  (make-package "HAND_PLANNER::PICKANDMOVE"))
(unless (find-package "HAND_PLANNER::PICKANDMOVEREQUEST")
  (make-package "HAND_PLANNER::PICKANDMOVEREQUEST"))
(unless (find-package "HAND_PLANNER::PICKANDMOVERESPONSE")
  (make-package "HAND_PLANNER::PICKANDMOVERESPONSE"))

(in-package "ROS")





(defclass hand_planner::PickAndMoveRequest
  :super ros::object
  :slots (_axes _deltas _durations ))

(defmethod hand_planner::PickAndMoveRequest
  (:init
   (&key
    ((:axes __axes) (let (r) (dotimes (i 0) (push "" r)) r))
    ((:deltas __deltas) (make-array 0 :initial-element 0.0 :element-type :float))
    ((:durations __durations) (make-array 0 :initial-element 0.0 :element-type :float))
    )
   (send-super :init)
   (setq _axes __axes)
   (setq _deltas __deltas)
   (setq _durations __durations)
   self)
  (:axes
   (&optional __axes)
   (if __axes (setq _axes __axes)) _axes)
  (:deltas
   (&optional __deltas)
   (if __deltas (setq _deltas __deltas)) _deltas)
  (:durations
   (&optional __durations)
   (if __durations (setq _durations __durations)) _durations)
  (:serialization-length
   ()
   (+
    ;; string[] _axes
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _axes)) 4
    ;; float64[] _deltas
    (* 8    (length _deltas)) 4
    ;; float64[] _durations
    (* 8    (length _durations)) 4
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string[] _axes
     (write-long (length _axes) s)
     (dolist (elem _axes)
       (write-long (length elem) s) (princ elem s)
       )
     ;; float64[] _deltas
     (write-long (length _deltas) s)
     (dotimes (i (length _deltas))
       (sys::poke (elt _deltas i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;; float64[] _durations
     (write-long (length _durations) s)
     (dotimes (i (length _durations))
       (sys::poke (elt _durations i) (send s :buffer) (send s :count) :double) (incf (stream-count s) 8)
       )
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string[] _axes
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _axes (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _axes i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;; float64[] _deltas
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _deltas (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _deltas i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;; float64[] _durations
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _durations (instantiate float-vector n))
     (dotimes (i n)
     (setf (elt _durations i) (sys::peek buf ptr- :double)) (incf ptr- 8)
     ))
   ;;
   self)
  )

(defclass hand_planner::PickAndMoveResponse
  :super ros::object
  :slots (_ok _message ))

(defmethod hand_planner::PickAndMoveResponse
  (:init
   (&key
    ((:ok __ok) nil)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _ok __ok)
   (setq _message (string __message))
   self)
  (:ok
   (&optional (__ok :null))
   (if (not (eq __ok :null)) (setq _ok __ok)) _ok)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; bool _ok
    1
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _ok
       (if _ok (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _ok
     (setq _ok (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass hand_planner::PickAndMove
  :super ros::object
  :slots ())

(setf (get hand_planner::PickAndMove :md5sum-) "386ef933f16161274d036a580af3ec84")
(setf (get hand_planner::PickAndMove :datatype-) "hand_planner/PickAndMove")
(setf (get hand_planner::PickAndMove :request) hand_planner::PickAndMoveRequest)
(setf (get hand_planner::PickAndMove :response) hand_planner::PickAndMoveResponse)

(defmethod hand_planner::PickAndMoveRequest
  (:response () (instance hand_planner::PickAndMoveResponse :init)))

(setf (get hand_planner::PickAndMoveRequest :md5sum-) "386ef933f16161274d036a580af3ec84")
(setf (get hand_planner::PickAndMoveRequest :datatype-) "hand_planner/PickAndMoveRequest")
(setf (get hand_planner::PickAndMoveRequest :definition-)
      "string[] axes
float64[] deltas
float64[] durations
---
bool ok
string message

")

(setf (get hand_planner::PickAndMoveResponse :md5sum-) "386ef933f16161274d036a580af3ec84")
(setf (get hand_planner::PickAndMoveResponse :datatype-) "hand_planner/PickAndMoveResponse")
(setf (get hand_planner::PickAndMoveResponse :definition-)
      "string[] axes
float64[] deltas
float64[] durations
---
bool ok
string message

")



(provide :hand_planner/PickAndMove "386ef933f16161274d036a580af3ec84")


