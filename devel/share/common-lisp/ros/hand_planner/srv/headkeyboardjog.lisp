; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude headkeyboardjog-request.msg.html

(cl:defclass <headkeyboardjog-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass headkeyboardjog-request (<headkeyboardjog-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <headkeyboardjog-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'headkeyboardjog-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<headkeyboardjog-request> is deprecated: use hand_planner-srv:headkeyboardjog-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <headkeyboardjog-request>) ostream)
  "Serializes a message object of type '<headkeyboardjog-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <headkeyboardjog-request>) istream)
  "Deserializes a message object of type '<headkeyboardjog-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<headkeyboardjog-request>)))
  "Returns string type for a service object of type '<headkeyboardjog-request>"
  "hand_planner/headkeyboardjogRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'headkeyboardjog-request)))
  "Returns string type for a service object of type 'headkeyboardjog-request"
  "hand_planner/headkeyboardjogRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<headkeyboardjog-request>)))
  "Returns md5sum for a message object of type '<headkeyboardjog-request>"
  "937c9679a518e3a18d831e57125ea522")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'headkeyboardjog-request)))
  "Returns md5sum for a message object of type 'headkeyboardjog-request"
  "937c9679a518e3a18d831e57125ea522")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<headkeyboardjog-request>)))
  "Returns full string definition for message of type '<headkeyboardjog-request>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'headkeyboardjog-request)))
  "Returns full string definition for message of type 'headkeyboardjog-request"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <headkeyboardjog-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <headkeyboardjog-request>))
  "Converts a ROS message object to a list"
  (cl:list 'headkeyboardjog-request
))
;//! \htmlinclude headkeyboardjog-response.msg.html

(cl:defclass <headkeyboardjog-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass headkeyboardjog-response (<headkeyboardjog-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <headkeyboardjog-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'headkeyboardjog-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<headkeyboardjog-response> is deprecated: use hand_planner-srv:headkeyboardjog-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <headkeyboardjog-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:success-val is deprecated.  Use hand_planner-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <headkeyboardjog-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:message-val is deprecated.  Use hand_planner-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <headkeyboardjog-response>) ostream)
  "Serializes a message object of type '<headkeyboardjog-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <headkeyboardjog-response>) istream)
  "Deserializes a message object of type '<headkeyboardjog-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<headkeyboardjog-response>)))
  "Returns string type for a service object of type '<headkeyboardjog-response>"
  "hand_planner/headkeyboardjogResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'headkeyboardjog-response)))
  "Returns string type for a service object of type 'headkeyboardjog-response"
  "hand_planner/headkeyboardjogResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<headkeyboardjog-response>)))
  "Returns md5sum for a message object of type '<headkeyboardjog-response>"
  "937c9679a518e3a18d831e57125ea522")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'headkeyboardjog-response)))
  "Returns md5sum for a message object of type 'headkeyboardjog-response"
  "937c9679a518e3a18d831e57125ea522")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<headkeyboardjog-response>)))
  "Returns full string definition for message of type '<headkeyboardjog-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'headkeyboardjog-response)))
  "Returns full string definition for message of type 'headkeyboardjog-response"
  (cl:format cl:nil "bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <headkeyboardjog-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <headkeyboardjog-response>))
  "Converts a ROS message object to a list"
  (cl:list 'headkeyboardjog-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'headkeyboardjog)))
  'headkeyboardjog-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'headkeyboardjog)))
  'headkeyboardjog-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'headkeyboardjog)))
  "Returns string type for a service object of type '<headkeyboardjog>"
  "hand_planner/headkeyboardjog")