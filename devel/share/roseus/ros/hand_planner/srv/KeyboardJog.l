;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::KeyboardJog)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'KeyboardJog (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::KEYBOARDJOG")
  (make-package "HAND_PLANNER::KEYBOARDJOG"))
(unless (find-package "HAND_PLANNER::KEYBOARDJOGREQUEST")
  (make-package "HAND_PLANNER::KEYBOARDJOGREQUEST"))
(unless (find-package "HAND_PLANNER::KEYBOARDJOGRESPONSE")
  (make-package "HAND_PLANNER::KEYBOARDJOGRESPONSE"))

(in-package "ROS")





(defclass hand_planner::KeyboardJogRequest
  :super ros::object
  :slots ())

(defmethod hand_planner::KeyboardJogRequest
  (:init
   (&key
    )
   (send-super :init)
   self)
  (:serialization-length
   ()
   (+
    0
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;;
   self)
  )

(defclass hand_planner::KeyboardJogResponse
  :super ros::object
  :slots (_ok _message ))

(defmethod hand_planner::KeyboardJogResponse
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

(defclass hand_planner::KeyboardJog
  :super ros::object
  :slots ())

(setf (get hand_planner::KeyboardJog :md5sum-) "f6fcb3b1ed8c7743c7fb7d5bcca28513")
(setf (get hand_planner::KeyboardJog :datatype-) "hand_planner/KeyboardJog")
(setf (get hand_planner::KeyboardJog :request) hand_planner::KeyboardJogRequest)
(setf (get hand_planner::KeyboardJog :response) hand_planner::KeyboardJogResponse)

(defmethod hand_planner::KeyboardJogRequest
  (:response () (instance hand_planner::KeyboardJogResponse :init)))

(setf (get hand_planner::KeyboardJogRequest :md5sum-) "f6fcb3b1ed8c7743c7fb7d5bcca28513")
(setf (get hand_planner::KeyboardJogRequest :datatype-) "hand_planner/KeyboardJogRequest")
(setf (get hand_planner::KeyboardJogRequest :definition-)
      "---
bool ok
string message

")

(setf (get hand_planner::KeyboardJogResponse :md5sum-) "f6fcb3b1ed8c7743c7fb7d5bcca28513")
(setf (get hand_planner::KeyboardJogResponse :datatype-) "hand_planner/KeyboardJogResponse")
(setf (get hand_planner::KeyboardJogResponse :definition-)
      "---
bool ok
string message

")



(provide :hand_planner/KeyboardJog "f6fcb3b1ed8c7743c7fb7d5bcca28513")


