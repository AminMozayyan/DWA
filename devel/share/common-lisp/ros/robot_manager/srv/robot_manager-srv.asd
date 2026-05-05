
(cl:in-package :asdf)

(defsystem "robot_manager-srv"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "ExecuteScenario" :depends-on ("_package_ExecuteScenario"))
    (:file "_package_ExecuteScenario" :depends-on ("_package"))
    (:file "JointCommand" :depends-on ("_package_JointCommand"))
    (:file "_package_JointCommand" :depends-on ("_package"))
  ))