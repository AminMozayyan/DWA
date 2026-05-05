
(cl:in-package :asdf)

(defsystem "hand_planner-msg"
  :depends-on (:roslisp-msg-protocol :roslisp-utils )
  :components ((:file "_package")
    (:file "DetectionInfo" :depends-on ("_package_DetectionInfo"))
    (:file "_package_DetectionInfo" :depends-on ("_package"))
    (:file "DetectionInfoArray" :depends-on ("_package_DetectionInfoArray"))
    (:file "_package_DetectionInfoArray" :depends-on ("_package"))
  ))