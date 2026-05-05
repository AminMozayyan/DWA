; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude MoveHandGeneral-request.msg.html

(cl:defclass <MoveHandGeneral-request> (roslisp-msg-protocol:ros-message)
  ((commands
    :reader commands
    :initarg :commands
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element ""))
   (go_home_on_finish
    :reader go_home_on_finish
    :initarg :go_home_on_finish
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass MoveHandGeneral-request (<MoveHandGeneral-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MoveHandGeneral-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MoveHandGeneral-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<MoveHandGeneral-request> is deprecated: use hand_planner-srv:MoveHandGeneral-request instead.")))

(cl:ensure-generic-function 'commands-val :lambda-list '(m))
(cl:defmethod commands-val ((m <MoveHandGeneral-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:commands-val is deprecated.  Use hand_planner-srv:commands instead.")
  (commands m))

(cl:ensure-generic-function 'go_home_on_finish-val :lambda-list '(m))
(cl:defmethod go_home_on_finish-val ((m <MoveHandGeneral-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:go_home_on_finish-val is deprecated.  Use hand_planner-srv:go_home_on_finish instead.")
  (go_home_on_finish m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MoveHandGeneral-request>) ostream)
  "Serializes a message object of type '<MoveHandGeneral-request>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'commands))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((__ros_str_len (cl:length ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) ele))
   (cl:slot-value msg 'commands))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'go_home_on_finish) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MoveHandGeneral-request>) istream)
  "Deserializes a message object of type '<MoveHandGeneral-request>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'commands) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'commands)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:aref vals i) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:aref vals i) __ros_str_idx) (cl:code-char (cl:read-byte istream))))))))
    (cl:setf (cl:slot-value msg 'go_home_on_finish) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MoveHandGeneral-request>)))
  "Returns string type for a service object of type '<MoveHandGeneral-request>"
  "hand_planner/MoveHandGeneralRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveHandGeneral-request)))
  "Returns string type for a service object of type 'MoveHandGeneral-request"
  "hand_planner/MoveHandGeneralRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MoveHandGeneral-request>)))
  "Returns md5sum for a message object of type '<MoveHandGeneral-request>"
  "5efe8e9e95d751ef2ba6631de1547ec7")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MoveHandGeneral-request)))
  "Returns md5sum for a message object of type 'MoveHandGeneral-request"
  "5efe8e9e95d751ef2ba6631de1547ec7")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MoveHandGeneral-request>)))
  "Returns full string definition for message of type '<MoveHandGeneral-request>"
  (cl:format cl:nil "string[] commands~%bool go_home_on_finish~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MoveHandGeneral-request)))
  "Returns full string definition for message of type 'MoveHandGeneral-request"
  (cl:format cl:nil "string[] commands~%bool go_home_on_finish~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MoveHandGeneral-request>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'commands) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MoveHandGeneral-request>))
  "Converts a ROS message object to a list"
  (cl:list 'MoveHandGeneral-request
    (cl:cons ':commands (commands msg))
    (cl:cons ':go_home_on_finish (go_home_on_finish msg))
))
;//! \htmlinclude MoveHandGeneral-response.msg.html

(cl:defclass <MoveHandGeneral-response> (roslisp-msg-protocol:ros-message)
  ((ok
    :reader ok
    :initarg :ok
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform ""))
)

(cl:defclass MoveHandGeneral-response (<MoveHandGeneral-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MoveHandGeneral-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MoveHandGeneral-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<MoveHandGeneral-response> is deprecated: use hand_planner-srv:MoveHandGeneral-response instead.")))

(cl:ensure-generic-function 'ok-val :lambda-list '(m))
(cl:defmethod ok-val ((m <MoveHandGeneral-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:ok-val is deprecated.  Use hand_planner-srv:ok instead.")
  (ok m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <MoveHandGeneral-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:message-val is deprecated.  Use hand_planner-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MoveHandGeneral-response>) ostream)
  "Serializes a message object of type '<MoveHandGeneral-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'ok) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MoveHandGeneral-response>) istream)
  "Deserializes a message object of type '<MoveHandGeneral-response>"
    (cl:setf (cl:slot-value msg 'ok) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'message) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'message) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MoveHandGeneral-response>)))
  "Returns string type for a service object of type '<MoveHandGeneral-response>"
  "hand_planner/MoveHandGeneralResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveHandGeneral-response)))
  "Returns string type for a service object of type 'MoveHandGeneral-response"
  "hand_planner/MoveHandGeneralResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MoveHandGeneral-response>)))
  "Returns md5sum for a message object of type '<MoveHandGeneral-response>"
  "5efe8e9e95d751ef2ba6631de1547ec7")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MoveHandGeneral-response)))
  "Returns md5sum for a message object of type 'MoveHandGeneral-response"
  "5efe8e9e95d751ef2ba6631de1547ec7")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MoveHandGeneral-response>)))
  "Returns full string definition for message of type '<MoveHandGeneral-response>"
  (cl:format cl:nil "bool ok~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MoveHandGeneral-response)))
  "Returns full string definition for message of type 'MoveHandGeneral-response"
  (cl:format cl:nil "bool ok~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MoveHandGeneral-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MoveHandGeneral-response>))
  "Converts a ROS message object to a list"
  (cl:list 'MoveHandGeneral-response
    (cl:cons ':ok (ok msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'MoveHandGeneral)))
  'MoveHandGeneral-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'MoveHandGeneral)))
  'MoveHandGeneral-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveHandGeneral)))
  "Returns string type for a service object of type '<MoveHandGeneral>"
  "hand_planner/MoveHandGeneral")