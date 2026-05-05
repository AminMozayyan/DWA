; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude WriteString-request.msg.html

(cl:defclass <WriteString-request> (roslisp-msg-protocol:ros-message)
  ((data
    :reader data
    :initarg :data
    :type cl:string
    :initform ""))
)

(cl:defclass WriteString-request (<WriteString-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <WriteString-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'WriteString-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<WriteString-request> is deprecated: use hand_planner-srv:WriteString-request instead.")))

(cl:ensure-generic-function 'data-val :lambda-list '(m))
(cl:defmethod data-val ((m <WriteString-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:data-val is deprecated.  Use hand_planner-srv:data instead.")
  (data m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <WriteString-request>) ostream)
  "Serializes a message object of type '<WriteString-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'data))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'data))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <WriteString-request>) istream)
  "Deserializes a message object of type '<WriteString-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'data) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'data) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<WriteString-request>)))
  "Returns string type for a service object of type '<WriteString-request>"
  "hand_planner/WriteStringRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'WriteString-request)))
  "Returns string type for a service object of type 'WriteString-request"
  "hand_planner/WriteStringRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<WriteString-request>)))
  "Returns md5sum for a message object of type '<WriteString-request>"
  "e7ac98ca304b04e45988c61adb6bc4ce")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'WriteString-request)))
  "Returns md5sum for a message object of type 'WriteString-request"
  "e7ac98ca304b04e45988c61adb6bc4ce")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<WriteString-request>)))
  "Returns full string definition for message of type '<WriteString-request>"
  (cl:format cl:nil "string data~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'WriteString-request)))
  "Returns full string definition for message of type 'WriteString-request"
  (cl:format cl:nil "string data~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <WriteString-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'data))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <WriteString-request>))
  "Converts a ROS message object to a list"
  (cl:list 'WriteString-request
    (cl:cons ':data (data msg))
))
;//! \htmlinclude WriteString-response.msg.html

(cl:defclass <WriteString-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass WriteString-response (<WriteString-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <WriteString-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'WriteString-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<WriteString-response> is deprecated: use hand_planner-srv:WriteString-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <WriteString-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:success-val is deprecated.  Use hand_planner-srv:success instead.")
  (success m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <WriteString-response>) ostream)
  "Serializes a message object of type '<WriteString-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <WriteString-response>) istream)
  "Deserializes a message object of type '<WriteString-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<WriteString-response>)))
  "Returns string type for a service object of type '<WriteString-response>"
  "hand_planner/WriteStringResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'WriteString-response)))
  "Returns string type for a service object of type 'WriteString-response"
  "hand_planner/WriteStringResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<WriteString-response>)))
  "Returns md5sum for a message object of type '<WriteString-response>"
  "e7ac98ca304b04e45988c61adb6bc4ce")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'WriteString-response)))
  "Returns md5sum for a message object of type 'WriteString-response"
  "e7ac98ca304b04e45988c61adb6bc4ce")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<WriteString-response>)))
  "Returns full string definition for message of type '<WriteString-response>"
  (cl:format cl:nil "bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'WriteString-response)))
  "Returns full string definition for message of type 'WriteString-response"
  (cl:format cl:nil "bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <WriteString-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <WriteString-response>))
  "Converts a ROS message object to a list"
  (cl:list 'WriteString-response
    (cl:cons ':success (success msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'WriteString)))
  'WriteString-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'WriteString)))
  'WriteString-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'WriteString)))
  "Returns string type for a service object of type '<WriteString>"
  "hand_planner/WriteString")