;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::MoveHandGeneral)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'MoveHandGeneral (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::MOVEHANDGENERAL")
  (make-package "HAND_PLANNER::MOVEHANDGENERAL"))
(unless (find-package "HAND_PLANNER::MOVEHANDGENERALREQUEST")
  (make-package "HAND_PLANNER::MOVEHANDGENERALREQUEST"))
(unless (find-package "HAND_PLANNER::MOVEHANDGENERALRESPONSE")
  (make-package "HAND_PLANNER::MOVEHANDGENERALRESPONSE"))

(in-package "ROS")





(defclass hand_planner::MoveHandGeneralRequest
  :super ros::object
  :slots (_commands _go_home_on_finish ))

(defmethod hand_planner::MoveHandGeneralRequest
  (:init
   (&key
    ((:commands __commands) (let (r) (dotimes (i 0) (push "" r)) r))
    ((:go_home_on_finish __go_home_on_finish) nil)
    )
   (send-super :init)
   (setq _commands __commands)
   (setq _go_home_on_finish __go_home_on_finish)
   self)
  (:commands
   (&optional __commands)
   (if __commands (setq _commands __commands)) _commands)
  (:go_home_on_finish
   (&optional (__go_home_on_finish :null))
   (if (not (eq __go_home_on_finish :null)) (setq _go_home_on_finish __go_home_on_finish)) _go_home_on_finish)
  (:serialization-length
   ()
   (+
    ;; string[] _commands
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _commands)) 4
    ;; bool _go_home_on_finish
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string[] _commands
     (write-long (length _commands) s)
     (dolist (elem _commands)
       (write-long (length elem) s) (princ elem s)
       )
     ;; bool _go_home_on_finish
       (if _go_home_on_finish (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string[] _commands
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _commands (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _commands i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;; bool _go_home_on_finish
     (setq _go_home_on_finish (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass hand_planner::MoveHandGeneralResponse
  :super ros::object
  :slots (_ok _message ))

(defmethod hand_planner::MoveHandGeneralResponse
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

(defclass hand_planner::MoveHandGeneral
  :super ros::object
  :slots ())

(setf (get hand_planner::MoveHandGeneral :md5sum-) "5efe8e9e95d751ef2ba6631de1547ec7")
(setf (get hand_planner::MoveHandGeneral :datatype-) "hand_planner/MoveHandGeneral")
(setf (get hand_planner::MoveHandGeneral :request) hand_planner::MoveHandGeneralRequest)
(setf (get hand_planner::MoveHandGeneral :response) hand_planner::MoveHandGeneralResponse)

(defmethod hand_planner::MoveHandGeneralRequest
  (:response () (instance hand_planner::MoveHandGeneralResponse :init)))

(setf (get hand_planner::MoveHandGeneralRequest :md5sum-) "5efe8e9e95d751ef2ba6631de1547ec7")
(setf (get hand_planner::MoveHandGeneralRequest :datatype-) "hand_planner/MoveHandGeneralRequest")
(setf (get hand_planner::MoveHandGeneralRequest :definition-)
      "string[] commands
bool go_home_on_finish
---
bool ok
string message

")

(setf (get hand_planner::MoveHandGeneralResponse :md5sum-) "5efe8e9e95d751ef2ba6631de1547ec7")
(setf (get hand_planner::MoveHandGeneralResponse :datatype-) "hand_planner/MoveHandGeneralResponse")
(setf (get hand_planner::MoveHandGeneralResponse :definition-)
      "string[] commands
bool go_home_on_finish
---
bool ok
string message

")



(provide :hand_planner/MoveHandGeneral "5efe8e9e95d751ef2ba6631de1547ec7")


