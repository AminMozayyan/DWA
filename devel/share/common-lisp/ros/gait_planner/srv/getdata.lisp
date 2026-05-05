; Auto-generated. Do not edit!


(cl:in-package gait_planner-srv)


;//! \htmlinclude getdata-request.msg.html

(cl:defclass <getdata-request> (roslisp-msg-protocol:ros-message)
  ((time
    :reader time
    :initarg :time
    :type cl:float
    :initform 0.0))
)

(cl:defclass getdata-request (<getdata-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <getdata-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'getdata-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name gait_planner-srv:<getdata-request> is deprecated: use gait_planner-srv:getdata-request instead.")))

(cl:ensure-generic-function 'time-val :lambda-list '(m))
(cl:defmethod time-val ((m <getdata-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:time-val is deprecated.  Use gait_planner-srv:time instead.")
  (time m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <getdata-request>) ostream)
  "Serializes a message object of type '<getdata-request>"
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'time))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <getdata-request>) istream)
  "Deserializes a message object of type '<getdata-request>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'time) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<getdata-request>)))
  "Returns string type for a service object of type '<getdata-request>"
  "gait_planner/getdataRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'getdata-request)))
  "Returns string type for a service object of type 'getdata-request"
  "gait_planner/getdataRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<getdata-request>)))
  "Returns md5sum for a message object of type '<getdata-request>"
  "be5310e7aa4c90cdee120add91648cee")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'getdata-request)))
  "Returns md5sum for a message object of type 'getdata-request"
  "be5310e7aa4c90cdee120add91648cee")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<getdata-request>)))
  "Returns full string definition for message of type '<getdata-request>"
  (cl:format cl:nil "float64 time~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'getdata-request)))
  "Returns full string definition for message of type 'getdata-request"
  (cl:format cl:nil "float64 time~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <getdata-request>))
  (cl:+ 0
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <getdata-request>))
  "Converts a ROS message object to a list"
  (cl:list 'getdata-request
    (cl:cons ':time (time msg))
))
;//! \htmlinclude getdata-response.msg.html

(cl:defclass <getdata-response> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass getdata-response (<getdata-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <getdata-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'getdata-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name gait_planner-srv:<getdata-response> is deprecated: use gait_planner-srv:getdata-response instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <getdata-response>) ostream)
  "Serializes a message object of type '<getdata-response>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <getdata-response>) istream)
  "Deserializes a message object of type '<getdata-response>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<getdata-response>)))
  "Returns string type for a service object of type '<getdata-response>"
  "gait_planner/getdataResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'getdata-response)))
  "Returns string type for a service object of type 'getdata-response"
  "gait_planner/getdataResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<getdata-response>)))
  "Returns md5sum for a message object of type '<getdata-response>"
  "be5310e7aa4c90cdee120add91648cee")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'getdata-response)))
  "Returns md5sum for a message object of type 'getdata-response"
  "be5310e7aa4c90cdee120add91648cee")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<getdata-response>)))
  "Returns full string definition for message of type '<getdata-response>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'getdata-response)))
  "Returns full string definition for message of type 'getdata-response"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <getdata-response>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <getdata-response>))
  "Converts a ROS message object to a list"
  (cl:list 'getdata-response
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'getdata)))
  'getdata-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'getdata)))
  'getdata-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'getdata)))
  "Returns string type for a service object of type '<getdata>"
  "gait_planner/getdata")