; Auto-generated. Do not edit!


(cl:in-package robot_manager-srv)


;//! \htmlinclude JointCommand-request.msg.html

(cl:defclass <JointCommand-request> (roslisp-msg-protocol:ros-message)
  ((id
    :reader id
    :initarg :id
    :type cl:integer
    :initform 0)
   (angle
    :reader angle
    :initarg :angle
    :type cl:float
    :initform 0.0))
)

(cl:defclass JointCommand-request (<JointCommand-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <JointCommand-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'JointCommand-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name robot_manager-srv:<JointCommand-request> is deprecated: use robot_manager-srv:JointCommand-request instead.")))

(cl:ensure-generic-function 'id-val :lambda-list '(m))
(cl:defmethod id-val ((m <JointCommand-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader robot_manager-srv:id-val is deprecated.  Use robot_manager-srv:id instead.")
  (id m))

(cl:ensure-generic-function 'angle-val :lambda-list '(m))
(cl:defmethod angle-val ((m <JointCommand-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader robot_manager-srv:angle-val is deprecated.  Use robot_manager-srv:angle instead.")
  (angle m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <JointCommand-request>) ostream)
  "Serializes a message object of type '<JointCommand-request>"
  (cl:let* ((signed (cl:slot-value msg 'id)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 4294967296) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    )
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'angle))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <JointCommand-request>) istream)
  "Deserializes a message object of type '<JointCommand-request>"
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'id) (cl:if (cl:< unsigned 2147483648) unsigned (cl:- unsigned 4294967296))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'angle) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<JointCommand-request>)))
  "Returns string type for a service object of type '<JointCommand-request>"
  "robot_manager/JointCommandRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'JointCommand-request)))
  "Returns string type for a service object of type 'JointCommand-request"
  "robot_manager/JointCommandRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<JointCommand-request>)))
  "Returns md5sum for a message object of type '<JointCommand-request>"
  "12561f1521a323b71d41e55eb5f7e81c")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'JointCommand-request)))
  "Returns md5sum for a message object of type 'JointCommand-request"
  "12561f1521a323b71d41e55eb5f7e81c")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<JointCommand-request>)))
  "Returns full string definition for message of type '<JointCommand-request>"
  (cl:format cl:nil "int32 id~%float64 angle~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'JointCommand-request)))
  "Returns full string definition for message of type 'JointCommand-request"
  (cl:format cl:nil "int32 id~%float64 angle~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <JointCommand-request>))
  (cl:+ 0
     4
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <JointCommand-request>))
  "Converts a ROS message object to a list"
  (cl:list 'JointCommand-request
    (cl:cons ':id (id msg))
    (cl:cons ':angle (angle msg))
))
;//! \htmlinclude JointCommand-response.msg.html

(cl:defclass <JointCommand-response> (roslisp-msg-protocol:ros-message)
  ((result
    :reader result
    :initarg :result
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass JointCommand-response (<JointCommand-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <JointCommand-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'JointCommand-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name robot_manager-srv:<JointCommand-response> is deprecated: use robot_manager-srv:JointCommand-response instead.")))

(cl:ensure-generic-function 'result-val :lambda-list '(m))
(cl:defmethod result-val ((m <JointCommand-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader robot_manager-srv:result-val is deprecated.  Use robot_manager-srv:result instead.")
  (result m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <JointCommand-response>) ostream)
  "Serializes a message object of type '<JointCommand-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'result) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <JointCommand-response>) istream)
  "Deserializes a message object of type '<JointCommand-response>"
    (cl:setf (cl:slot-value msg 'result) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<JointCommand-response>)))
  "Returns string type for a service object of type '<JointCommand-response>"
  "robot_manager/JointCommandResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'JointCommand-response)))
  "Returns string type for a service object of type 'JointCommand-response"
  "robot_manager/JointCommandResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<JointCommand-response>)))
  "Returns md5sum for a message object of type '<JointCommand-response>"
  "12561f1521a323b71d41e55eb5f7e81c")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'JointCommand-response)))
  "Returns md5sum for a message object of type 'JointCommand-response"
  "12561f1521a323b71d41e55eb5f7e81c")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<JointCommand-response>)))
  "Returns full string definition for message of type '<JointCommand-response>"
  (cl:format cl:nil "bool result~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'JointCommand-response)))
  "Returns full string definition for message of type 'JointCommand-response"
  (cl:format cl:nil "bool result~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <JointCommand-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <JointCommand-response>))
  "Converts a ROS message object to a list"
  (cl:list 'JointCommand-response
    (cl:cons ':result (result msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'JointCommand)))
  'JointCommand-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'JointCommand)))
  'JointCommand-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'JointCommand)))
  "Returns string type for a service object of type '<JointCommand>"
  "robot_manager/JointCommand")