; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude gripOnline-request.msg.html

(cl:defclass <gripOnline-request> (roslisp-msg-protocol:ros-message)
  ((start
    :reader start
    :initarg :start
    :type cl:string
    :initform ""))
)

(cl:defclass gripOnline-request (<gripOnline-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <gripOnline-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'gripOnline-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<gripOnline-request> is deprecated: use hand_planner-srv:gripOnline-request instead.")))

(cl:ensure-generic-function 'start-val :lambda-list '(m))
(cl:defmethod start-val ((m <gripOnline-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:start-val is deprecated.  Use hand_planner-srv:start instead.")
  (start m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <gripOnline-request>) ostream)
  "Serializes a message object of type '<gripOnline-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'start))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'start))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <gripOnline-request>) istream)
  "Deserializes a message object of type '<gripOnline-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'start) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'start) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<gripOnline-request>)))
  "Returns string type for a service object of type '<gripOnline-request>"
  "hand_planner/gripOnlineRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'gripOnline-request)))
  "Returns string type for a service object of type 'gripOnline-request"
  "hand_planner/gripOnlineRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<gripOnline-request>)))
  "Returns md5sum for a message object of type '<gripOnline-request>"
  "fa28e77b8a1dcde11cf9b68339ca8216")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'gripOnline-request)))
  "Returns md5sum for a message object of type 'gripOnline-request"
  "fa28e77b8a1dcde11cf9b68339ca8216")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<gripOnline-request>)))
  "Returns full string definition for message of type '<gripOnline-request>"
  (cl:format cl:nil "string start~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'gripOnline-request)))
  "Returns full string definition for message of type 'gripOnline-request"
  (cl:format cl:nil "string start~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <gripOnline-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'start))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <gripOnline-request>))
  "Converts a ROS message object to a list"
  (cl:list 'gripOnline-request
    (cl:cons ':start (start msg))
))
;//! \htmlinclude gripOnline-response.msg.html

(cl:defclass <gripOnline-response> (roslisp-msg-protocol:ros-message)
  ((finish
    :reader finish
    :initarg :finish
    :type cl:string
    :initform ""))
)

(cl:defclass gripOnline-response (<gripOnline-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <gripOnline-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'gripOnline-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<gripOnline-response> is deprecated: use hand_planner-srv:gripOnline-response instead.")))

(cl:ensure-generic-function 'finish-val :lambda-list '(m))
(cl:defmethod finish-val ((m <gripOnline-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:finish-val is deprecated.  Use hand_planner-srv:finish instead.")
  (finish m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <gripOnline-response>) ostream)
  "Serializes a message object of type '<gripOnline-response>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'finish))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'finish))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <gripOnline-response>) istream)
  "Deserializes a message object of type '<gripOnline-response>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'finish) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'finish) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<gripOnline-response>)))
  "Returns string type for a service object of type '<gripOnline-response>"
  "hand_planner/gripOnlineResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'gripOnline-response)))
  "Returns string type for a service object of type 'gripOnline-response"
  "hand_planner/gripOnlineResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<gripOnline-response>)))
  "Returns md5sum for a message object of type '<gripOnline-response>"
  "fa28e77b8a1dcde11cf9b68339ca8216")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'gripOnline-response)))
  "Returns md5sum for a message object of type 'gripOnline-response"
  "fa28e77b8a1dcde11cf9b68339ca8216")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<gripOnline-response>)))
  "Returns full string definition for message of type '<gripOnline-response>"
  (cl:format cl:nil "string finish~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'gripOnline-response)))
  "Returns full string definition for message of type 'gripOnline-response"
  (cl:format cl:nil "string finish~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <gripOnline-response>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'finish))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <gripOnline-response>))
  "Converts a ROS message object to a list"
  (cl:list 'gripOnline-response
    (cl:cons ':finish (finish msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'gripOnline)))
  'gripOnline-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'gripOnline)))
  'gripOnline-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'gripOnline)))
  "Returns string type for a service object of type '<gripOnline>"
  "hand_planner/gripOnline")