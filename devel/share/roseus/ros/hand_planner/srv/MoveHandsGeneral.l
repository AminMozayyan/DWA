;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::MoveHandsGeneral)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'MoveHandsGeneral (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::MOVEHANDSGENERAL")
  (make-package "HAND_PLANNER::MOVEHANDSGENERAL"))
(unless (find-package "HAND_PLANNER::MOVEHANDSGENERALREQUEST")
  (make-package "HAND_PLANNER::MOVEHANDSGENERALREQUEST"))
(unless (find-package "HAND_PLANNER::MOVEHANDSGENERALRESPONSE")
  (make-package "HAND_PLANNER::MOVEHANDSGENERALRESPONSE"))

(in-package "ROS")





(defclass hand_planner::MoveHandsGeneralRequest
  :super ros::object
  :slots (_right_commands _left_commands _right_enable _left_enable _go_home_on_finish ))

(defmethod hand_planner::MoveHandsGeneralRequest
  (:init
   (&key
    ((:right_commands __right_commands) (let (r) (dotimes (i 0) (push "" r)) r))
    ((:left_commands __left_commands) (let (r) (dotimes (i 0) (push "" r)) r))
    ((:right_enable __right_enable) nil)
    ((:left_enable __left_enable) nil)
    ((:go_home_on_finish __go_home_on_finish) nil)
    )
   (send-super :init)
   (setq _right_commands __right_commands)
   (setq _left_commands __left_commands)
   (setq _right_enable __right_enable)
   (setq _left_enable __left_enable)
   (setq _go_home_on_finish __go_home_on_finish)
   self)
  (:right_commands
   (&optional __right_commands)
   (if __right_commands (setq _right_commands __right_commands)) _right_commands)
  (:left_commands
   (&optional __left_commands)
   (if __left_commands (setq _left_commands __left_commands)) _left_commands)
  (:right_enable
   (&optional (__right_enable :null))
   (if (not (eq __right_enable :null)) (setq _right_enable __right_enable)) _right_enable)
  (:left_enable
   (&optional (__left_enable :null))
   (if (not (eq __left_enable :null)) (setq _left_enable __left_enable)) _left_enable)
  (:go_home_on_finish
   (&optional (__go_home_on_finish :null))
   (if (not (eq __go_home_on_finish :null)) (setq _go_home_on_finish __go_home_on_finish)) _go_home_on_finish)
  (:serialization-length
   ()
   (+
    ;; string[] _right_commands
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _right_commands)) 4
    ;; string[] _left_commands
    (apply #'+ (mapcar #'(lambda (x) (+ 4 (length x))) _left_commands)) 4
    ;; bool _right_enable
    1
    ;; bool _left_enable
    1
    ;; bool _go_home_on_finish
    1
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string[] _right_commands
     (write-long (length _right_commands) s)
     (dolist (elem _right_commands)
       (write-long (length elem) s) (princ elem s)
       )
     ;; string[] _left_commands
     (write-long (length _left_commands) s)
     (dolist (elem _left_commands)
       (write-long (length elem) s) (princ elem s)
       )
     ;; bool _right_enable
       (if _right_enable (write-byte -1 s) (write-byte 0 s))
     ;; bool _left_enable
       (if _left_enable (write-byte -1 s) (write-byte 0 s))
     ;; bool _go_home_on_finish
       (if _go_home_on_finish (write-byte -1 s) (write-byte 0 s))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string[] _right_commands
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _right_commands (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _right_commands i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;; string[] _left_commands
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _left_commands (make-list n))
     (dotimes (i n)
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setf (elt _left_commands i) (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
     ))
   ;; bool _right_enable
     (setq _right_enable (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _left_enable
     (setq _left_enable (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; bool _go_home_on_finish
     (setq _go_home_on_finish (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;;
   self)
  )

(defclass hand_planner::MoveHandsGeneralResponse
  :super ros::object
  :slots (_ok _message ))

(defmethod hand_planner::MoveHandsGeneralResponse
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

(defclass hand_planner::MoveHandsGeneral
  :super ros::object
  :slots ())

(setf (get hand_planner::MoveHandsGeneral :md5sum-) "4652987d1602f7e8b2361f0227cf3a75")
(setf (get hand_planner::MoveHandsGeneral :datatype-) "hand_planner/MoveHandsGeneral")
(setf (get hand_planner::MoveHandsGeneral :request) hand_planner::MoveHandsGeneralRequest)
(setf (get hand_planner::MoveHandsGeneral :response) hand_planner::MoveHandsGeneralResponse)

(defmethod hand_planner::MoveHandsGeneralRequest
  (:response () (instance hand_planner::MoveHandsGeneralResponse :init)))

(setf (get hand_planner::MoveHandsGeneralRequest :md5sum-) "4652987d1602f7e8b2361f0227cf3a75")
(setf (get hand_planner::MoveHandsGeneralRequest :datatype-) "hand_planner/MoveHandsGeneralRequest")
(setf (get hand_planner::MoveHandsGeneralRequest :definition-)
      "string[] right_commands
string[] left_commands
bool right_enable
bool left_enable
bool go_home_on_finish
---
bool ok
string message

")

(setf (get hand_planner::MoveHandsGeneralResponse :md5sum-) "4652987d1602f7e8b2361f0227cf3a75")
(setf (get hand_planner::MoveHandsGeneralResponse :datatype-) "hand_planner/MoveHandsGeneralResponse")
(setf (get hand_planner::MoveHandsGeneralResponse :definition-)
      "string[] right_commands
string[] left_commands
bool right_enable
bool left_enable
bool go_home_on_finish
---
bool ok
string message

")



(provide :hand_planner/MoveHandsGeneral "4652987d1602f7e8b2361f0227cf3a75")


