; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude MoveHandsGeneral-request.msg.html

(cl:defclass <MoveHandsGeneral-request> (roslisp-msg-protocol:ros-message)
  ((right_commands
    :reader right_commands
    :initarg :right_commands
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element ""))
   (left_commands
    :reader left_commands
    :initarg :left_commands
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element ""))
   (right_enable
    :reader right_enable
    :initarg :right_enable
    :type cl:boolean
    :initform cl:nil)
   (left_enable
    :reader left_enable
    :initarg :left_enable
    :type cl:boolean
    :initform cl:nil)
   (go_home_on_finish
    :reader go_home_on_finish
    :initarg :go_home_on_finish
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass MoveHandsGeneral-request (<MoveHandsGeneral-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MoveHandsGeneral-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MoveHandsGeneral-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<MoveHandsGeneral-request> is deprecated: use hand_planner-srv:MoveHandsGeneral-request instead.")))

(cl:ensure-generic-function 'right_commands-val :lambda-list '(m))
(cl:defmethod right_commands-val ((m <MoveHandsGeneral-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:right_commands-val is deprecated.  Use hand_planner-srv:right_commands instead.")
  (right_commands m))

(cl:ensure-generic-function 'left_commands-val :lambda-list '(m))
(cl:defmethod left_commands-val ((m <MoveHandsGeneral-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:left_commands-val is deprecated.  Use hand_planner-srv:left_commands instead.")
  (left_commands m))

(cl:ensure-generic-function 'right_enable-val :lambda-list '(m))
(cl:defmethod right_enable-val ((m <MoveHandsGeneral-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:right_enable-val is deprecated.  Use hand_planner-srv:right_enable instead.")
  (right_enable m))

(cl:ensure-generic-function 'left_enable-val :lambda-list '(m))
(cl:defmethod left_enable-val ((m <MoveHandsGeneral-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:left_enable-val is deprecated.  Use hand_planner-srv:left_enable instead.")
  (left_enable m))

(cl:ensure-generic-function 'go_home_on_finish-val :lambda-list '(m))
(cl:defmethod go_home_on_finish-val ((m <MoveHandsGeneral-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:go_home_on_finish-val is deprecated.  Use hand_planner-srv:go_home_on_finish instead.")
  (go_home_on_finish m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MoveHandsGeneral-request>) ostream)
  "Serializes a message object of type '<MoveHandsGeneral-request>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'right_commands))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((__ros_str_len (cl:length ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) ele))
   (cl:slot-value msg 'right_commands))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'left_commands))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (cl:let ((__ros_str_len (cl:length ele)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) ele))
   (cl:slot-value msg 'left_commands))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'right_enable) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'left_enable) 1 0)) ostream)
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'go_home_on_finish) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MoveHandsGeneral-request>) istream)
  "Deserializes a message object of type '<MoveHandsGeneral-request>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'right_commands) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'right_commands)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:aref vals i) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:aref vals i) __ros_str_idx) (cl:code-char (cl:read-byte istream))))))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'left_commands) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'left_commands)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:aref vals i) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:aref vals i) __ros_str_idx) (cl:code-char (cl:read-byte istream))))))))
    (cl:setf (cl:slot-value msg 'right_enable) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'left_enable) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:setf (cl:slot-value msg 'go_home_on_finish) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MoveHandsGeneral-request>)))
  "Returns string type for a service object of type '<MoveHandsGeneral-request>"
  "hand_planner/MoveHandsGeneralRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveHandsGeneral-request)))
  "Returns string type for a service object of type 'MoveHandsGeneral-request"
  "hand_planner/MoveHandsGeneralRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MoveHandsGeneral-request>)))
  "Returns md5sum for a message object of type '<MoveHandsGeneral-request>"
  "4652987d1602f7e8b2361f0227cf3a75")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MoveHandsGeneral-request)))
  "Returns md5sum for a message object of type 'MoveHandsGeneral-request"
  "4652987d1602f7e8b2361f0227cf3a75")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MoveHandsGeneral-request>)))
  "Returns full string definition for message of type '<MoveHandsGeneral-request>"
  (cl:format cl:nil "string[] right_commands~%string[] left_commands~%bool right_enable~%bool left_enable~%bool go_home_on_finish~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MoveHandsGeneral-request)))
  "Returns full string definition for message of type 'MoveHandsGeneral-request"
  (cl:format cl:nil "string[] right_commands~%string[] left_commands~%bool right_enable~%bool left_enable~%bool go_home_on_finish~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MoveHandsGeneral-request>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'right_commands) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'left_commands) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
     1
     1
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MoveHandsGeneral-request>))
  "Converts a ROS message object to a list"
  (cl:list 'MoveHandsGeneral-request
    (cl:cons ':right_commands (right_commands msg))
    (cl:cons ':left_commands (left_commands msg))
    (cl:cons ':right_enable (right_enable msg))
    (cl:cons ':left_enable (left_enable msg))
    (cl:cons ':go_home_on_finish (go_home_on_finish msg))
))
;//! \htmlinclude MoveHandsGeneral-response.msg.html

(cl:defclass <MoveHandsGeneral-response> (roslisp-msg-protocol:ros-message)
  ((ok
    :reader ok
    :initarg :ok
    :type cl:boolean
    :initform cl:nil)
   (message
    :reader message
    :initarg :message
    :type cl:string
    :initform ""))
)

(cl:defclass MoveHandsGeneral-response (<MoveHandsGeneral-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <MoveHandsGeneral-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'MoveHandsGeneral-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<MoveHandsGeneral-response> is deprecated: use hand_planner-srv:MoveHandsGeneral-response instead.")))

(cl:ensure-generic-function 'ok-val :lambda-list '(m))
(cl:defmethod ok-val ((m <MoveHandsGeneral-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:ok-val is deprecated.  Use hand_planner-srv:ok instead.")
  (ok m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <MoveHandsGeneral-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:message-val is deprecated.  Use hand_planner-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <MoveHandsGeneral-response>) ostream)
  "Serializes a message object of type '<MoveHandsGeneral-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'ok) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <MoveHandsGeneral-response>) istream)
  "Deserializes a message object of type '<MoveHandsGeneral-response>"
    (cl:setf (cl:slot-value msg 'ok) (cl:not (cl:zerop (cl:read-byte istream))))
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<MoveHandsGeneral-response>)))
  "Returns string type for a service object of type '<MoveHandsGeneral-response>"
  "hand_planner/MoveHandsGeneralResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveHandsGeneral-response)))
  "Returns string type for a service object of type 'MoveHandsGeneral-response"
  "hand_planner/MoveHandsGeneralResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<MoveHandsGeneral-response>)))
  "Returns md5sum for a message object of type '<MoveHandsGeneral-response>"
  "4652987d1602f7e8b2361f0227cf3a75")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'MoveHandsGeneral-response)))
  "Returns md5sum for a message object of type 'MoveHandsGeneral-response"
  "4652987d1602f7e8b2361f0227cf3a75")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<MoveHandsGeneral-response>)))
  "Returns full string definition for message of type '<MoveHandsGeneral-response>"
  (cl:format cl:nil "bool ok~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'MoveHandsGeneral-response)))
  "Returns full string definition for message of type 'MoveHandsGeneral-response"
  (cl:format cl:nil "bool ok~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <MoveHandsGeneral-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <MoveHandsGeneral-response>))
  "Converts a ROS message object to a list"
  (cl:list 'MoveHandsGeneral-response
    (cl:cons ':ok (ok msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'MoveHandsGeneral)))
  'MoveHandsGeneral-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'MoveHandsGeneral)))
  'MoveHandsGeneral-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'MoveHandsGeneral)))
  "Returns string type for a service object of type '<MoveHandsGeneral>"
  "hand_planner/MoveHandsGeneral")