;; Auto-generated. Do not edit!


(when (boundp 'gait_planner::KeyboardWalkSeq)
  (if (not (find-package "GAIT_PLANNER"))
    (make-package "GAIT_PLANNER"))
  (shadow 'KeyboardWalkSeq (find-package "GAIT_PLANNER")))
(unless (find-package "GAIT_PLANNER::KEYBOARDWALKSEQ")
  (make-package "GAIT_PLANNER::KEYBOARDWALKSEQ"))
(unless (find-package "GAIT_PLANNER::KEYBOARDWALKSEQREQUEST")
  (make-package "GAIT_PLANNER::KEYBOARDWALKSEQREQUEST"))
(unless (find-package "GAIT_PLANNER::KEYBOARDWALKSEQRESPONSE")
  (make-package "GAIT_PLANNER::KEYBOARDWALKSEQRESPONSE"))

(in-package "ROS")





(defclass gait_planner::KeyboardWalkSeqRequest
  :super ros::object
  :slots (_seq ))

(defmethod gait_planner::KeyboardWalkSeqRequest
  (:init
   (&key
    ((:seq __seq) "")
    )
   (send-super :init)
   (setq _seq (string __seq))
   self)
  (:seq
   (&optional __seq)
   (if __seq (setq _seq __seq)) _seq)
  (:serialization-length
   ()
   (+
    ;; string _seq
    4 (length _seq)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _seq
       (write-long (length _seq) s) (princ _seq s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _seq
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _seq (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass gait_planner::KeyboardWalkSeqResponse
  :super ros::object
  :slots (_success _message ))

(defmethod gait_planner::KeyboardWalkSeqResponse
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

(defclass gait_planner::KeyboardWalkSeq
  :super ros::object
  :slots ())

(setf (get gait_planner::KeyboardWalkSeq :md5sum-) "f8abe471c4117ccb5c6d971897dabe3d")
(setf (get gait_planner::KeyboardWalkSeq :datatype-) "gait_planner/KeyboardWalkSeq")
(setf (get gait_planner::KeyboardWalkSeq :request) gait_planner::KeyboardWalkSeqRequest)
(setf (get gait_planner::KeyboardWalkSeq :response) gait_planner::KeyboardWalkSeqResponse)

(defmethod gait_planner::KeyboardWalkSeqRequest
  (:response () (instance gait_planner::KeyboardWalkSeqResponse :init)))

(setf (get gait_planner::KeyboardWalkSeqRequest :md5sum-) "f8abe471c4117ccb5c6d971897dabe3d")
(setf (get gait_planner::KeyboardWalkSeqRequest :datatype-) "gait_planner/KeyboardWalkSeqRequest")
(setf (get gait_planner::KeyboardWalkSeqRequest :definition-)
      "string seq
---
bool success
string message

")

(setf (get gait_planner::KeyboardWalkSeqResponse :md5sum-) "f8abe471c4117ccb5c6d971897dabe3d")
(setf (get gait_planner::KeyboardWalkSeqResponse :datatype-) "gait_planner/KeyboardWalkSeqResponse")
(setf (get gait_planner::KeyboardWalkSeqResponse :definition-)
      "string seq
---
bool success
string message

")



(provide :gait_planner/KeyboardWalkSeq "f8abe471c4117ccb5c6d971897dabe3d")


