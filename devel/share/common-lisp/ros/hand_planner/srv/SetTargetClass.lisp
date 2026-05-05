; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude SetTargetClass-request.msg.html

(cl:defclass <SetTargetClass-request> (roslisp-msg-protocol:ros-message)
  ((class_name
    :reader class_name
    :initarg :class_name
    :type cl:string
    :initform ""))
)

(cl:defclass SetTargetClass-request (<SetTargetClass-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetTargetClass-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetTargetClass-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<SetTargetClass-request> is deprecated: use hand_planner-srv:SetTargetClass-request instead.")))

(cl:ensure-generic-function 'class_name-val :lambda-list '(m))
(cl:defmethod class_name-val ((m <SetTargetClass-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:class_name-val is deprecated.  Use hand_planner-srv:class_name instead.")
  (class_name m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetTargetClass-request>) ostream)
  "Serializes a message object of type '<SetTargetClass-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'class_name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'class_name))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetTargetClass-request>) istream)
  "Deserializes a message object of type '<SetTargetClass-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'class_name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'class_name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetTargetClass-request>)))
  "Returns string type for a service object of type '<SetTargetClass-request>"
  "hand_planner/SetTargetClassRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetTargetClass-request)))
  "Returns string type for a service object of type 'SetTargetClass-request"
  "hand_planner/SetTargetClassRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetTargetClass-request>)))
  "Returns md5sum for a message object of type '<SetTargetClass-request>"
  "cc4fa6f2b96f4ff2cece1d82b3aa4e87")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetTargetClass-request)))
  "Returns md5sum for a message object of type 'SetTargetClass-request"
  "cc4fa6f2b96f4ff2cece1d82b3aa4e87")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetTargetClass-request>)))
  "Returns full string definition for message of type '<SetTargetClass-request>"
  (cl:format cl:nil "string class_name~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetTargetClass-request)))
  "Returns full string definition for message of type 'SetTargetClass-request"
  (cl:format cl:nil "string class_name~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetTargetClass-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'class_name))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetTargetClass-request>))
  "Converts a ROS message object to a list"
  (cl:list 'SetTargetClass-request
    (cl:cons ':class_name (class_name msg))
))
;//! \htmlinclude SetTargetClass-response.msg.html

(cl:defclass <SetTargetClass-response> (roslisp-msg-protocol:ros-message)
  ((class_id
    :reader class_id
    :initarg :class_id
    :type cl:integer
    :initform 0))
)

(cl:defclass SetTargetClass-response (<SetTargetClass-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <SetTargetClass-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'SetTargetClass-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<SetTargetClass-response> is deprecated: use hand_planner-srv:SetTargetClass-response instead.")))

(cl:ensure-generic-function 'class_id-val :lambda-list '(m))
(cl:defmethod class_id-val ((m <SetTargetClass-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:class_id-val is deprecated.  Use hand_planner-srv:class_id instead.")
  (class_id m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <SetTargetClass-response>) ostream)
  "Serializes a message object of type '<SetTargetClass-response>"
  (cl:let* ((signed (cl:slot-value msg 'class_id)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <SetTargetClass-response>) istream)
  "Deserializes a message object of type '<SetTargetClass-response>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'class_id) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<SetTargetClass-response>)))
  "Returns string type for a service object of type '<SetTargetClass-response>"
  "hand_planner/SetTargetClassResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetTargetClass-response)))
  "Returns string type for a service object of type 'SetTargetClass-response"
  "hand_planner/SetTargetClassResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<SetTargetClass-response>)))
  "Returns md5sum for a message object of type '<SetTargetClass-response>"
  "cc4fa6f2b96f4ff2cece1d82b3aa4e87")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'SetTargetClass-response)))
  "Returns md5sum for a message object of type 'SetTargetClass-response"
  "cc4fa6f2b96f4ff2cece1d82b3aa4e87")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<SetTargetClass-response>)))
  "Returns full string definition for message of type '<SetTargetClass-response>"
  (cl:format cl:nil "int32 class_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'SetTargetClass-response)))
  "Returns full string definition for message of type 'SetTargetClass-response"
  (cl:format cl:nil "int32 class_id~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <SetTargetClass-response>))
  (cl:+ 0
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <SetTargetClass-response>))
  "Converts a ROS message object to a list"
  (cl:list 'SetTargetClass-response
    (cl:cons ':class_id (class_id msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'SetTargetClass)))
  'SetTargetClass-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'SetTargetClass)))
  'SetTargetClass-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'SetTargetClass)))
  "Returns string type for a service object of type '<SetTargetClass>"
  "hand_planner/SetTargetClass")