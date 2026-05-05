; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude FingerControl-request.msg.html

(cl:defclass <FingerControl-request> (roslisp-msg-protocol:ros-message)
  ((target_positions
    :reader target_positions
    :initarg :target_positions
    :type (cl:vector cl:integer)
   :initform (cl:make-array 0 :element-type 'cl:integer :initial-element 0))
   (control_data
    :reader control_data
    :initarg :control_data
    :type cl:integer
    :initform 0)
   (hand_selection
    :reader hand_selection
    :initarg :hand_selection
    :type cl:string
    :initform ""))
)

(cl:defclass FingerControl-request (<FingerControl-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <FingerControl-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'FingerControl-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<FingerControl-request> is deprecated: use hand_planner-srv:FingerControl-request instead.")))

(cl:ensure-generic-function 'target_positions-val :lambda-list '(m))
(cl:defmethod target_positions-val ((m <FingerControl-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:target_positions-val is deprecated.  Use hand_planner-srv:target_positions instead.")
  (target_positions m))

(cl:ensure-generic-function 'control_data-val :lambda-list '(m))
(cl:defmethod control_data-val ((m <FingerControl-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:control_data-val is deprecated.  Use hand_planner-srv:control_data instead.")
  (control_data m))

(cl:ensure-generic-function 'hand_selection-val :lambda-list '(m))
(cl:defmethod hand_selection-val ((m <FingerControl-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:hand_selection-val is deprecated.  Use hand_planner-srv:hand_selection instead.")
  (hand_selection m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <FingerControl-request>) ostream)
  "Serializes a message object of type '<FingerControl-request>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'target_positions))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let* ((signed ele) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 18446744073709551616) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) unsigned) ostream)
    ))
   (cl:slot-value msg 'target_positions))
  (cl:let* ((signed (cl:slot-value msg 'control_data)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 18446744073709551616) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'hand_selection))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'hand_selection))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <FingerControl-request>) istream)
  "Deserializes a message object of type '<FingerControl-request>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'target_positions) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'target_positions)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) unsigned) (cl:read-byte istream))
      (cl:setf (cl:aref vals i) (cl:if (cl:< unsigned 9223372036854775808) unsigned (cl:- unsigned 18446744073709551616)))))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'control_data) (cl:if (cl:< unsigned 9223372036854775808) unsigned (cl:- unsigned 18446744073709551616))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'hand_selection) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'hand_selection) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<FingerControl-request>)))
  "Returns string type for a service object of type '<FingerControl-request>"
  "hand_planner/FingerControlRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FingerControl-request)))
  "Returns string type for a service object of type 'FingerControl-request"
  "hand_planner/FingerControlRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<FingerControl-request>)))
  "Returns md5sum for a message object of type '<FingerControl-request>"
  "e1dcdbbf773a549981224166bddb98f1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'FingerControl-request)))
  "Returns md5sum for a message object of type 'FingerControl-request"
  "e1dcdbbf773a549981224166bddb98f1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<FingerControl-request>)))
  "Returns full string definition for message of type '<FingerControl-request>"
  (cl:format cl:nil "# Request~%int64[] target_positions~%int64 control_data~%string hand_selection  # \"right\", \"left\" (default=\"right\")~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'FingerControl-request)))
  "Returns full string definition for message of type 'FingerControl-request"
  (cl:format cl:nil "# Request~%int64[] target_positions~%int64 control_data~%string hand_selection  # \"right\", \"left\" (default=\"right\")~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <FingerControl-request>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'target_positions) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 8)))
     8
     4 (cl:length (cl:slot-value msg 'hand_selection))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <FingerControl-request>))
  "Converts a ROS message object to a list"
  (cl:list 'FingerControl-request
    (cl:cons ':target_positions (target_positions msg))
    (cl:cons ':control_data (control_data msg))
    (cl:cons ':hand_selection (hand_selection msg))
))
;//! \htmlinclude FingerControl-response.msg.html

(cl:defclass <FingerControl-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass FingerControl-response (<FingerControl-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <FingerControl-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'FingerControl-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<FingerControl-response> is deprecated: use hand_planner-srv:FingerControl-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <FingerControl-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:success-val is deprecated.  Use hand_planner-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <FingerControl-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:message-val is deprecated.  Use hand_planner-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <FingerControl-response>) ostream)
  "Serializes a message object of type '<FingerControl-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <FingerControl-response>) istream)
  "Deserializes a message object of type '<FingerControl-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<FingerControl-response>)))
  "Returns string type for a service object of type '<FingerControl-response>"
  "hand_planner/FingerControlResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FingerControl-response)))
  "Returns string type for a service object of type 'FingerControl-response"
  "hand_planner/FingerControlResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<FingerControl-response>)))
  "Returns md5sum for a message object of type '<FingerControl-response>"
  "e1dcdbbf773a549981224166bddb98f1")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'FingerControl-response)))
  "Returns md5sum for a message object of type 'FingerControl-response"
  "e1dcdbbf773a549981224166bddb98f1")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<FingerControl-response>)))
  "Returns full string definition for message of type '<FingerControl-response>"
  (cl:format cl:nil "# Response~%bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'FingerControl-response)))
  "Returns full string definition for message of type 'FingerControl-response"
  (cl:format cl:nil "# Response~%bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <FingerControl-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <FingerControl-response>))
  "Converts a ROS message object to a list"
  (cl:list 'FingerControl-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'FingerControl)))
  'FingerControl-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'FingerControl)))
  'FingerControl-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FingerControl)))
  "Returns string type for a service object of type '<FingerControl>"
  "hand_planner/FingerControl")