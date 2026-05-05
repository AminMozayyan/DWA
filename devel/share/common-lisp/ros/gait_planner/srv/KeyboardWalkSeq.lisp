; Auto-generated. Do not edit!


(cl:in-package gait_planner-srv)


;//! \htmlinclude KeyboardWalkSeq-request.msg.html

(cl:defclass <KeyboardWalkSeq-request> (roslisp-msg-protocol:ros-message)
  ((seq
    :reader seq
    :initarg :seq
    :type cl:string
    :initform ""))
)

(cl:defclass KeyboardWalkSeq-request (<KeyboardWalkSeq-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <KeyboardWalkSeq-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'KeyboardWalkSeq-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name gait_planner-srv:<KeyboardWalkSeq-request> is deprecated: use gait_planner-srv:KeyboardWalkSeq-request instead.")))

(cl:ensure-generic-function 'seq-val :lambda-list '(m))
(cl:defmethod seq-val ((m <KeyboardWalkSeq-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:seq-val is deprecated.  Use gait_planner-srv:seq instead.")
  (seq m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <KeyboardWalkSeq-request>) ostream)
  "Serializes a message object of type '<KeyboardWalkSeq-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'seq))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'seq))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <KeyboardWalkSeq-request>) istream)
  "Deserializes a message object of type '<KeyboardWalkSeq-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'seq) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'seq) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<KeyboardWalkSeq-request>)))
  "Returns string type for a service object of type '<KeyboardWalkSeq-request>"
  "gait_planner/KeyboardWalkSeqRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'KeyboardWalkSeq-request)))
  "Returns string type for a service object of type 'KeyboardWalkSeq-request"
  "gait_planner/KeyboardWalkSeqRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<KeyboardWalkSeq-request>)))
  "Returns md5sum for a message object of type '<KeyboardWalkSeq-request>"
  "f8abe471c4117ccb5c6d971897dabe3d")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'KeyboardWalkSeq-request)))
  "Returns md5sum for a message object of type 'KeyboardWalkSeq-request"
  "f8abe471c4117ccb5c6d971897dabe3d")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<KeyboardWalkSeq-request>)))
  "Returns full string definition for message of type '<KeyboardWalkSeq-request>"
  (cl:format cl:nil "string seq~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'KeyboardWalkSeq-request)))
  "Returns full string definition for message of type 'KeyboardWalkSeq-request"
  (cl:format cl:nil "string seq~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <KeyboardWalkSeq-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'seq))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <KeyboardWalkSeq-request>))
  "Converts a ROS message object to a list"
  (cl:list 'KeyboardWalkSeq-request
    (cl:cons ':seq (seq msg))
))
;//! \htmlinclude KeyboardWalkSeq-response.msg.html

(cl:defclass <KeyboardWalkSeq-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass KeyboardWalkSeq-response (<KeyboardWalkSeq-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <KeyboardWalkSeq-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'KeyboardWalkSeq-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name gait_planner-srv:<KeyboardWalkSeq-response> is deprecated: use gait_planner-srv:KeyboardWalkSeq-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <KeyboardWalkSeq-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:success-val is deprecated.  Use gait_planner-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <KeyboardWalkSeq-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:message-val is deprecated.  Use gait_planner-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <KeyboardWalkSeq-response>) ostream)
  "Serializes a message object of type '<KeyboardWalkSeq-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <KeyboardWalkSeq-response>) istream)
  "Deserializes a message object of type '<KeyboardWalkSeq-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<KeyboardWalkSeq-response>)))
  "Returns string type for a service object of type '<KeyboardWalkSeq-response>"
  "gait_planner/KeyboardWalkSeqResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'KeyboardWalkSeq-response)))
  "Returns string type for a service object of type 'KeyboardWalkSeq-response"
  "gait_planner/KeyboardWalkSeqResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<KeyboardWalkSeq-response>)))
  "Returns md5sum for a message object of type '<KeyboardWalkSeq-response>"
  "f8abe471c4117ccb5c6d971897dabe3d")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'KeyboardWalkSeq-response)))
  "Returns md5sum for a message object of type 'KeyboardWalkSeq-response"
  "f8abe471c4117ccb5c6d971897dabe3d")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<KeyboardWalkSeq-response>)))
  "Returns full string definition for message of type '<KeyboardWalkSeq-response>"
  (cl:format cl:nil "bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'KeyboardWalkSeq-response)))
  "Returns full string definition for message of type 'KeyboardWalkSeq-response"
  (cl:format cl:nil "bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <KeyboardWalkSeq-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <KeyboardWalkSeq-response>))
  "Converts a ROS message object to a list"
  (cl:list 'KeyboardWalkSeq-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'KeyboardWalkSeq)))
  'KeyboardWalkSeq-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'KeyboardWalkSeq)))
  'KeyboardWalkSeq-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'KeyboardWalkSeq)))
  "Returns string type for a service object of type '<KeyboardWalkSeq>"
  "gait_planner/KeyboardWalkSeq")