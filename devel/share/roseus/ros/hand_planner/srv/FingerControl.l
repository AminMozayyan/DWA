;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::FingerControl)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'FingerControl (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::FINGERCONTROL")
  (make-package "HAND_PLANNER::FINGERCONTROL"))
(unless (find-package "HAND_PLANNER::FINGERCONTROLREQUEST")
  (make-package "HAND_PLANNER::FINGERCONTROLREQUEST"))
(unless (find-package "HAND_PLANNER::FINGERCONTROLRESPONSE")
  (make-package "HAND_PLANNER::FINGERCONTROLRESPONSE"))

(in-package "ROS")





(defclass hand_planner::FingerControlRequest
  :super ros::object
  :slots (_target_positions _control_data _hand_selection ))

(defmethod hand_planner::FingerControlRequest
  (:init
   (&key
    ((:target_positions __target_positions) (make-array 0 :initial-element 0 :element-type :integer))
    ((:control_data __control_data) 0)
    ((:hand_selection __hand_selection) "")
    )
   (send-super :init)
   (setq _target_positions __target_positions)
   (setq _control_data (round __control_data))
   (setq _hand_selection (string __hand_selection))
   self)
  (:target_positions
   (&optional __target_positions)
   (if __target_positions (setq _target_positions __target_positions)) _target_positions)
  (:control_data
   (&optional __control_data)
   (if __control_data (setq _control_data __control_data)) _control_data)
  (:hand_selection
   (&optional __hand_selection)
   (if __hand_selection (setq _hand_selection __hand_selection)) _hand_selection)
  (:serialization-length
   ()
   (+
    ;; int64[] _target_positions
    (* 8    (length _target_positions)) 4
    ;; int64 _control_data
    8
    ;; string _hand_selection
    4 (length _hand_selection)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; int64[] _target_positions
     (write-long (length _target_positions) s)
     (dotimes (i (length _target_positions))
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke (elt _target_positions i) (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class (elt _target_positions i)) (= (length ((elt _target_positions i) . bv)) 2)) ;; bignum
              (write-long (ash (elt ((elt _target_positions i) . bv) 0) 0) s)
              (write-long (ash (elt ((elt _target_positions i) . bv) 1) -1) s))
             ((and (class (elt _target_positions i)) (= (length ((elt _target_positions i) . bv)) 1)) ;; big1
              (write-long (elt ((elt _target_positions i) . bv) 0) s)
              (write-long (if (>= (elt _target_positions i) 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long (elt _target_positions i) s)(write-long (if (>= (elt _target_positions i) 0) 0 #xffffffff) s)))
       )
     ;; int64 _control_data
#+(or :alpha :irix6 :x86_64)
       (progn (sys::poke _control_data (send s :buffer) (send s :count) :long) (incf (stream-count s) 8))
#-(or :alpha :irix6 :x86_64)
       (cond ((and (class _control_data) (= (length (_control_data . bv)) 2)) ;; bignum
              (write-long (ash (elt (_control_data . bv) 0) 0) s)
              (write-long (ash (elt (_control_data . bv) 1) -1) s))
             ((and (class _control_data) (= (length (_control_data . bv)) 1)) ;; big1
              (write-long (elt (_control_data . bv) 0) s)
              (write-long (if (>= _control_data 0) 0 #xffffffff) s))
             (t                                         ;; integer
              (write-long _control_data s)(write-long (if (>= _control_data 0) 0 #xffffffff) s)))
     ;; string _hand_selection
       (write-long (length _hand_selection) s) (princ _hand_selection s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; int64[] _target_positions
   (let (n)
     (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4)
     (setq _target_positions (instantiate integer-vector n))
     (dotimes (i n)
#+(or :alpha :irix6 :x86_64)
      (setf (elt _target_positions i) (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf (elt _target_positions i) (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
     ))
   ;; int64 _control_data
#+(or :alpha :irix6 :x86_64)
      (setf _control_data (prog1 (sys::peek buf ptr- :long) (incf ptr- 8)))
#-(or :alpha :irix6 :x86_64)
      (setf _control_data (let ((b0 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4)))
                  (b1 (prog1 (sys::peek buf ptr- :integer) (incf ptr- 4))))
              (cond ((= b1 -1) b0)
                     ((and (= b1  0)
                           (<= lisp::most-negative-fixnum b0 lisp::most-positive-fixnum))
                      b0)
                    ((= b1  0) (make-instance bignum :size 1 :bv (integer-vector b0)))
                    (t (make-instance bignum :size 2 :bv (integer-vector b0 (ash b1 1)))))))
   ;; string _hand_selection
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _hand_selection (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass hand_planner::FingerControlResponse
  :super ros::object
  :slots (_success _message ))

(defmethod hand_planner::FingerControlResponse
  (:init
   (&key
    ((:success __success) nil)
    ((:message __message) "")
    )
   (send-super :init)
   (setq _success __success)
   (setq _message (string __message))
   self)
  (:success
   (&optional (__success :null))
   (if (not (eq __success :null)) (setq _success __success)) _success)
  (:message
   (&optional __message)
   (if __message (setq _message __message)) _message)
  (:serialization-length
   ()
   (+
    ;; bool _success
    1
    ;; string _message
    4 (length _message)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; bool _success
       (if _success (write-byte -1 s) (write-byte 0 s))
     ;; string _message
       (write-long (length _message) s) (princ _message s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; bool _success
     (setq _success (not (= 0 (sys::peek buf ptr- :char)))) (incf ptr- 1)
   ;; string _message
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _message (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass hand_planner::FingerControl
  :super ros::object
  :slots ())

(setf (get hand_planner::FingerControl :md5sum-) "e1dcdbbf773a549981224166bddb98f1")
(setf (get hand_planner::FingerControl :datatype-) "hand_planner/FingerControl")
(setf (get hand_planner::FingerControl :request) hand_planner::FingerControlRequest)
(setf (get hand_planner::FingerControl :response) hand_planner::FingerControlResponse)

(defmethod hand_planner::FingerControlRequest
  (:response () (instance hand_planner::FingerControlResponse :init)))

(setf (get hand_planner::FingerControlRequest :md5sum-) "e1dcdbbf773a549981224166bddb98f1")
(setf (get hand_planner::FingerControlRequest :datatype-) "hand_planner/FingerControlRequest")
(setf (get hand_planner::FingerControlRequest :definition-)
      "# Request
int64[] target_positions
int64 control_data
string hand_selection  # \"right\", \"left\" (default=\"right\")
---
# Response
bool success
string message

")

(setf (get hand_planner::FingerControlResponse :md5sum-) "e1dcdbbf773a549981224166bddb98f1")
(setf (get hand_planner::FingerControlResponse :datatype-) "hand_planner/FingerControlResponse")
(setf (get hand_planner::FingerControlResponse :definition-)
      "# Request
int64[] target_positions
int64 control_data
string hand_selection  # \"right\", \"left\" (default=\"right\")
---
# Response
bool success
string message

")



(provide :hand_planner/FingerControl "e1dcdbbf773a549981224166bddb98f1")


