;; Auto-generated. Do not edit!


(when (boundp 'hand_planner::FingerScenario)
  (if (not (find-package "HAND_PLANNER"))
    (make-package "HAND_PLANNER"))
  (shadow 'FingerScenario (find-package "HAND_PLANNER")))
(unless (find-package "HAND_PLANNER::FINGERSCENARIO")
  (make-package "HAND_PLANNER::FINGERSCENARIO"))
(unless (find-package "HAND_PLANNER::FINGERSCENARIOREQUEST")
  (make-package "HAND_PLANNER::FINGERSCENARIOREQUEST"))
(unless (find-package "HAND_PLANNER::FINGERSCENARIORESPONSE")
  (make-package "HAND_PLANNER::FINGERSCENARIORESPONSE"))

(in-package "ROS")





(defclass hand_planner::FingerScenarioRequest
  :super ros::object
  :slots (_scenario_name _hand_selection ))

(defmethod hand_planner::FingerScenarioRequest
  (:init
   (&key
    ((:scenario_name __scenario_name) "")
    ((:hand_selection __hand_selection) "")
    )
   (send-super :init)
   (setq _scenario_name (string __scenario_name))
   (setq _hand_selection (string __hand_selection))
   self)
  (:scenario_name
   (&optional __scenario_name)
   (if __scenario_name (setq _scenario_name __scenario_name)) _scenario_name)
  (:hand_selection
   (&optional __hand_selection)
   (if __hand_selection (setq _hand_selection __hand_selection)) _hand_selection)
  (:serialization-length
   ()
   (+
    ;; string _scenario_name
    4 (length _scenario_name)
    ;; string _hand_selection
    4 (length _hand_selection)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _scenario_name
       (write-long (length _scenario_name) s) (princ _scenario_name s)
     ;; string _hand_selection
       (write-long (length _hand_selection) s) (princ _hand_selection s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _scenario_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _scenario_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;; string _hand_selection
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _hand_selection (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass hand_planner::FingerScenarioResponse
  :super ros::object
  :slots (_success _message ))

(defmethod hand_planner::FingerScenarioResponse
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

(defclass hand_planner::FingerScenario
  :super ros::object
  :slots ())

(setf (get hand_planner::FingerScenario :md5sum-) "4b6e9db72604731e0d48def7f31684bb")
(setf (get hand_planner::FingerScenario :datatype-) "hand_planner/FingerScenario")
(setf (get hand_planner::FingerScenario :request) hand_planner::FingerScenarioRequest)
(setf (get hand_planner::FingerScenario :response) hand_planner::FingerScenarioResponse)

(defmethod hand_planner::FingerScenarioRequest
  (:response () (instance hand_planner::FingerScenarioResponse :init)))

(setf (get hand_planner::FingerScenarioRequest :md5sum-) "4b6e9db72604731e0d48def7f31684bb")
(setf (get hand_planner::FingerScenarioRequest :datatype-) "hand_planner/FingerScenarioRequest")
(setf (get hand_planner::FingerScenarioRequest :definition-)
      "# Request
string scenario_name
string hand_selection  # \"right\", \"left\" (default=\"right\")
---
# Response
bool success
string message

")

(setf (get hand_planner::FingerScenarioResponse :md5sum-) "4b6e9db72604731e0d48def7f31684bb")
(setf (get hand_planner::FingerScenarioResponse :datatype-) "hand_planner/FingerScenarioResponse")
(setf (get hand_planner::FingerScenarioResponse :definition-)
      "# Request
string scenario_name
string hand_selection  # \"right\", \"left\" (default=\"right\")
---
# Response
bool success
string message

")



(provide :hand_planner/FingerScenario "4b6e9db72604731e0d48def7f31684bb")


