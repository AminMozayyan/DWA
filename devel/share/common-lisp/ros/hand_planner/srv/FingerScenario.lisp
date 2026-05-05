; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude FingerScenario-request.msg.html

(cl:defclass <FingerScenario-request> (roslisp-msg-protocol:ros-message)
  ((scenario_name
    :reader scenario_name
    :initarg :scenario_name
    :type cl:string
    :initform "")
   (hand_selection
    :reader hand_selection
    :initarg :hand_selection
    :type cl:string
    :initform ""))
)

(cl:defclass FingerScenario-request (<FingerScenario-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <FingerScenario-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'FingerScenario-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<FingerScenario-request> is deprecated: use hand_planner-srv:FingerScenario-request instead.")))

(cl:ensure-generic-function 'scenario_name-val :lambda-list '(m))
(cl:defmethod scenario_name-val ((m <FingerScenario-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:scenario_name-val is deprecated.  Use hand_planner-srv:scenario_name instead.")
  (scenario_name m))

(cl:ensure-generic-function 'hand_selection-val :lambda-list '(m))
(cl:defmethod hand_selection-val ((m <FingerScenario-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:hand_selection-val is deprecated.  Use hand_planner-srv:hand_selection instead.")
  (hand_selection m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <FingerScenario-request>) ostream)
  "Serializes a message object of type '<FingerScenario-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'scenario_name))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'scenario_name))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'hand_selection))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'hand_selection))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <FingerScenario-request>) istream)
  "Deserializes a message object of type '<FingerScenario-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'scenario_name) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'scenario_name) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<FingerScenario-request>)))
  "Returns string type for a service object of type '<FingerScenario-request>"
  "hand_planner/FingerScenarioRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FingerScenario-request)))
  "Returns string type for a service object of type 'FingerScenario-request"
  "hand_planner/FingerScenarioRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<FingerScenario-request>)))
  "Returns md5sum for a message object of type '<FingerScenario-request>"
  "4b6e9db72604731e0d48def7f31684bb")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'FingerScenario-request)))
  "Returns md5sum for a message object of type 'FingerScenario-request"
  "4b6e9db72604731e0d48def7f31684bb")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<FingerScenario-request>)))
  "Returns full string definition for message of type '<FingerScenario-request>"
  (cl:format cl:nil "# Request~%string scenario_name~%string hand_selection  # \"right\", \"left\" (default=\"right\")~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'FingerScenario-request)))
  "Returns full string definition for message of type 'FingerScenario-request"
  (cl:format cl:nil "# Request~%string scenario_name~%string hand_selection  # \"right\", \"left\" (default=\"right\")~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <FingerScenario-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'scenario_name))
     4 (cl:length (cl:slot-value msg 'hand_selection))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <FingerScenario-request>))
  "Converts a ROS message object to a list"
  (cl:list 'FingerScenario-request
    (cl:cons ':scenario_name (scenario_name msg))
    (cl:cons ':hand_selection (hand_selection msg))
))
;//! \htmlinclude FingerScenario-response.msg.html

(cl:defclass <FingerScenario-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass FingerScenario-response (<FingerScenario-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <FingerScenario-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'FingerScenario-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<FingerScenario-response> is deprecated: use hand_planner-srv:FingerScenario-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <FingerScenario-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:success-val is deprecated.  Use hand_planner-srv:success instead.")
  (success m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <FingerScenario-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:message-val is deprecated.  Use hand_planner-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <FingerScenario-response>) ostream)
  "Serializes a message object of type '<FingerScenario-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <FingerScenario-response>) istream)
  "Deserializes a message object of type '<FingerScenario-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<FingerScenario-response>)))
  "Returns string type for a service object of type '<FingerScenario-response>"
  "hand_planner/FingerScenarioResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FingerScenario-response)))
  "Returns string type for a service object of type 'FingerScenario-response"
  "hand_planner/FingerScenarioResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<FingerScenario-response>)))
  "Returns md5sum for a message object of type '<FingerScenario-response>"
  "4b6e9db72604731e0d48def7f31684bb")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'FingerScenario-response)))
  "Returns md5sum for a message object of type 'FingerScenario-response"
  "4b6e9db72604731e0d48def7f31684bb")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<FingerScenario-response>)))
  "Returns full string definition for message of type '<FingerScenario-response>"
  (cl:format cl:nil "# Response~%bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'FingerScenario-response)))
  "Returns full string definition for message of type 'FingerScenario-response"
  (cl:format cl:nil "# Response~%bool success~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <FingerScenario-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <FingerScenario-response>))
  "Converts a ROS message object to a list"
  (cl:list 'FingerScenario-response
    (cl:cons ':success (success msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'FingerScenario)))
  'FingerScenario-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'FingerScenario)))
  'FingerScenario-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'FingerScenario)))
  "Returns string type for a service object of type '<FingerScenario>"
  "hand_planner/FingerScenario")