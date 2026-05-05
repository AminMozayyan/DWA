; Auto-generated. Do not edit!


(cl:in-package robot_manager-srv)


;//! \htmlinclude ExecuteScenario-request.msg.html

(cl:defclass <ExecuteScenario-request> (roslisp-msg-protocol:ros-message)
  ((scenario_name
    :reader scenario_name
    :initarg :scenario_name
    :type cl:string
    :initform ""))
)

(cl:defclass ExecuteScenario-request (<ExecuteScenario-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ExecuteScenario-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ExecuteScenario-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name robot_manager-srv:<ExecuteScenario-request> is deprecated: use robot_manager-srv:ExecuteScenario-request instead.")))

(cl:ensure-generic-function 'scenario_name-val :lambda-list '(m))
(cl:defmethod scenario_name-val ((m <ExecuteScenario-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader robot_manager-srv:scenario_name-val is deprecated.  Use robot_manager-srv:scenario_name instead.")
  (scenario_name m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ExecuteScenario-request>) ostream)
  "Serializes a message object of type '<ExecuteScenario-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'scenario_name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'scenario_name))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ExecuteScenario-request>) istream)
  "Deserializes a message object of type '<ExecuteScenario-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'scenario_name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'scenario_name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ExecuteScenario-request>)))
  "Returns string type for a service object of type '<ExecuteScenario-request>"
  "robot_manager/ExecuteScenarioRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ExecuteScenario-request)))
  "Returns string type for a service object of type 'ExecuteScenario-request"
  "robot_manager/ExecuteScenarioRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ExecuteScenario-request>)))
  "Returns md5sum for a message object of type '<ExecuteScenario-request>"
  "49ad6dccb4141ce43faa2dea41abed12")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ExecuteScenario-request)))
  "Returns md5sum for a message object of type 'ExecuteScenario-request"
  "49ad6dccb4141ce43faa2dea41abed12")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ExecuteScenario-request>)))
  "Returns full string definition for message of type '<ExecuteScenario-request>"
  (cl:format cl:nil "# Request~%string scenario_name~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ExecuteScenario-request)))
  "Returns full string definition for message of type 'ExecuteScenario-request"
  (cl:format cl:nil "# Request~%string scenario_name~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ExecuteScenario-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'scenario_name))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ExecuteScenario-request>))
  "Converts a ROS message object to a list"
  (cl:list 'ExecuteScenario-request
    (cl:cons ':scenario_name (scenario_name msg))
))
;//! \htmlinclude ExecuteScenario-response.msg.html

(cl:defclass <ExecuteScenario-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform ""))
)

(cl:defclass ExecuteScenario-response (<ExecuteScenario-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <ExecuteScenario-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'ExecuteScenario-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name robot_manager-srv:<ExecuteScenario-response> is deprecated: use robot_manager-srv:ExecuteScenario-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <ExecuteScenario-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader robot_manager-srv:success-val is deprecated.  Use robot_manager-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <ExecuteScenario-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader robot_manager-srv:message-val is deprecated.  Use robot_manager-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <ExecuteScenario-response>) ostream)
  "Serializes a message object of type '<ExecuteScenario-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <ExecuteScenario-response>) istream)
  "Deserializes a message object of type '<ExecuteScenario-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<ExecuteScenario-response>)))
  "Returns string type for a service object of type '<ExecuteScenario-response>"
  "robot_manager/ExecuteScenarioResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ExecuteScenario-response)))
  "Returns string type for a service object of type 'ExecuteScenario-response"
  "robot_manager/ExecuteScenarioResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<ExecuteScenario-response>)))
  "Returns md5sum for a message object of type '<ExecuteScenario-response>"
  "49ad6dccb4141ce43faa2dea41abed12")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'ExecuteScenario-response)))
  "Returns md5sum for a message object of type 'ExecuteScenario-response"
  "49ad6dccb4141ce43faa2dea41abed12")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<ExecuteScenario-response>)))
  "Returns full string definition for message of type '<ExecuteScenario-response>"
  (cl:format cl:nil "# Response~%bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'ExecuteScenario-response)))
  "Returns full string definition for message of type 'ExecuteScenario-response"
  (cl:format cl:nil "# Response~%bool success~%string message~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <ExecuteScenario-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <ExecuteScenario-response>))
  "Converts a ROS message object to a list"
  (cl:list 'ExecuteScenario-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'ExecuteScenario)))
  'ExecuteScenario-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'ExecuteScenario)))
  'ExecuteScenario-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'ExecuteScenario)))
  "Returns string type for a service object of type '<ExecuteScenario>"
  "robot_manager/ExecuteScenario")