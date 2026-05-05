;; Auto-generated. Do not edit!


(when (boundp 'robot_manager::ExecuteScenario)
  (if (not (find-package "ROBOT_MANAGER"))
    (make-package "ROBOT_MANAGER"))
  (shadow 'ExecuteScenario (find-package "ROBOT_MANAGER")))
(unless (find-package "ROBOT_MANAGER::EXECUTESCENARIO")
  (make-package "ROBOT_MANAGER::EXECUTESCENARIO"))
(unless (find-package "ROBOT_MANAGER::EXECUTESCENARIOREQUEST")
  (make-package "ROBOT_MANAGER::EXECUTESCENARIOREQUEST"))
(unless (find-package "ROBOT_MANAGER::EXECUTESCENARIORESPONSE")
  (make-package "ROBOT_MANAGER::EXECUTESCENARIORESPONSE"))

(in-package "ROS")





(defclass robot_manager::ExecuteScenarioRequest
  :super ros::object
  :slots (_scenario_name ))

(defmethod robot_manager::ExecuteScenarioRequest
  (:init
   (&key
    ((:scenario_name __scenario_name) "")
    )
   (send-super :init)
   (setq _scenario_name (string __scenario_name))
   self)
  (:scenario_name
   (&optional __scenario_name)
   (if __scenario_name (setq _scenario_name __scenario_name)) _scenario_name)
  (:serialization-length
   ()
   (+
    ;; string _scenario_name
    4 (length _scenario_name)
    ))
  (:serialize
   (&optional strm)
   (let ((s (if strm strm
              (make-string-output-stream (send self :serialization-length)))))
     ;; string _scenario_name
       (write-long (length _scenario_name) s) (princ _scenario_name s)
     ;;
     (if (null strm) (get-output-stream-string s))))
  (:deserialize
   (buf &optional (ptr- 0))
   ;; string _scenario_name
     (let (n) (setq n (sys::peek buf ptr- :integer)) (incf ptr- 4) (setq _scenario_name (subseq buf ptr- (+ ptr- n))) (incf ptr- n))
   ;;
   self)
  )

(defclass robot_manager::ExecuteScenarioResponse
  :super ros::object
  :slots (_success _message ))

(defmethod robot_manager::ExecuteScenarioResponse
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

(defclass robot_manager::ExecuteScenario
  :super ros::object
  :slots ())

(setf (get robot_manager::ExecuteScenario :md5sum-) "49ad6dccb4141ce43faa2dea41abed12")
(setf (get robot_manager::ExecuteScenario :datatype-) "robot_manager/ExecuteScenario")
(setf (get robot_manager::ExecuteScenario :request) robot_manager::ExecuteScenarioRequest)
(setf (get robot_manager::ExecuteScenario :response) robot_manager::ExecuteScenarioResponse)

(defmethod robot_manager::ExecuteScenarioRequest
  (:response () (instance robot_manager::ExecuteScenarioResponse :init)))

(setf (get robot_manager::ExecuteScenarioRequest :md5sum-) "49ad6dccb4141ce43faa2dea41abed12")
(setf (get robot_manager::ExecuteScenarioRequest :datatype-) "robot_manager/ExecuteScenarioRequest")
(setf (get robot_manager::ExecuteScenarioRequest :definition-)
      "# Request
string scenario_name
---
# Response
bool success
string message
")

(setf (get robot_manager::ExecuteScenarioResponse :md5sum-) "49ad6dccb4141ce43faa2dea41abed12")
(setf (get robot_manager::ExecuteScenarioResponse :datatype-) "robot_manager/ExecuteScenarioResponse")
(setf (get robot_manager::ExecuteScenarioResponse :definition-)
      "# Request
string scenario_name
---
# Response
bool success
string message
")



(provide :robot_manager/ExecuteScenario "49ad6dccb4141ce43faa2dea41abed12")


