; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude move_hand_single-request.msg.html

(cl:defclass <move_hand_single-request> (roslisp-msg-protocol:ros-message)
  ((mode
    :reader mode
    :initarg :mode
    :type cl:string
    :initform "")
   (ee_ini_pos
    :reader ee_ini_pos
    :initarg :ee_ini_pos
    :type cl:string
    :initform "")
   (scenario
    :reader scenario
    :initarg :scenario
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element ""))
   (scen_count
    :reader scen_count
    :initarg :scen_count
    :type cl:integer
    :initform 0)
   (t_total
    :reader t_total
    :initarg :t_total
    :type cl:integer
    :initform 0))
)

(cl:defclass move_hand_single-request (<move_hand_single-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <move_hand_single-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'move_hand_single-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<move_hand_single-request> is deprecated: use hand_planner-srv:move_hand_single-request instead.")))

(cl:ensure-generic-function 'mode-val :lambda-list '(m))
(cl:defmethod mode-val ((m <move_hand_single-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:mode-val is deprecated.  Use hand_planner-srv:mode instead.")
  (mode m))

(cl:ensure-generic-function 'ee_ini_pos-val :lambda-list '(m))
(cl:defmethod ee_ini_pos-val ((m <move_hand_single-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:ee_ini_pos-val is deprecated.  Use hand_planner-srv:ee_ini_pos instead.")
  (ee_ini_pos m))

(cl:ensure-generic-function 'scenario-val :lambda-list '(m))
(cl:defmethod scenario-val ((m <move_hand_single-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:scenario-val is deprecated.  Use hand_planner-srv:scenario instead.")
  (scenario m))

(cl:ensure-generic-function 'scen_count-val :lambda-list '(m))
(cl:defmethod scen_count-val ((m <move_hand_single-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:scen_count-val is deprecated.  Use hand_planner-srv:scen_count instead.")
  (scen_count m))

(cl:ensure-generic-function 't_total-val :lambda-list '(m))
(cl:defmethod t_total-val ((m <move_hand_single-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:t_total-val is deprecated.  Use hand_planner-srv:t_total instead.")
  (t_total m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <move_hand_single-request>) ostream)
  "Serializes a message object of type '<move_hand_single-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'mode))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'mode))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'ee_ini_pos))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'ee_ini_pos))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'scenario))))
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
   (cl:slot-value msg 'scenario))
  (cl:let* ((signed (cl:slot-value msg 'scen_count)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 18446744073709551616) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) unsigned) ostream)
    )
  (cl:let* ((signed (cl:slot-value msg 't_total)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 18446744073709551616) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) unsigned) ostream)
    )
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <move_hand_single-request>) istream)
  "Deserializes a message object of type '<move_hand_single-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'mode) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'mode) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'ee_ini_pos) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'ee_ini_pos) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'scenario) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'scenario)))
    (cl:dotimes (i __ros_arr_len)
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:aref vals i) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:aref vals i) __ros_str_idx) (cl:code-char (cl:read-byte istream))))))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'scen_count) (cl:if (cl:< unsigned 9223372036854775808) unsigned (cl:- unsigned 18446744073709551616))))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) unsigned) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 't_total) (cl:if (cl:< unsigned 9223372036854775808) unsigned (cl:- unsigned 18446744073709551616))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<move_hand_single-request>)))
  "Returns string type for a service object of type '<move_hand_single-request>"
  "hand_planner/move_hand_singleRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'move_hand_single-request)))
  "Returns string type for a service object of type 'move_hand_single-request"
  "hand_planner/move_hand_singleRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<move_hand_single-request>)))
  "Returns md5sum for a message object of type '<move_hand_single-request>"
  "524c816a193ef0f9ecbab8a00330f1c6")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'move_hand_single-request)))
  "Returns md5sum for a message object of type 'move_hand_single-request"
  "524c816a193ef0f9ecbab8a00330f1c6")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<move_hand_single-request>)))
  "Returns full string definition for message of type '<move_hand_single-request>"
  (cl:format cl:nil "string mode~%string ee_ini_pos~%string[] scenario~%int64 scen_count~%int64 t_total~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'move_hand_single-request)))
  "Returns full string definition for message of type 'move_hand_single-request"
  (cl:format cl:nil "string mode~%string ee_ini_pos~%string[] scenario~%int64 scen_count~%int64 t_total~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <move_hand_single-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'mode))
     4 (cl:length (cl:slot-value msg 'ee_ini_pos))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'scenario) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
     8
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <move_hand_single-request>))
  "Converts a ROS message object to a list"
  (cl:list 'move_hand_single-request
    (cl:cons ':mode (mode msg))
    (cl:cons ':ee_ini_pos (ee_ini_pos msg))
    (cl:cons ':scenario (scenario msg))
    (cl:cons ':scen_count (scen_count msg))
    (cl:cons ':t_total (t_total msg))
))
;//! \htmlinclude move_hand_single-response.msg.html

(cl:defclass <move_hand_single-response> (roslisp-msg-protocol:ros-message)
  ((ee_fnl_pos
    :reader ee_fnl_pos
    :initarg :ee_fnl_pos
    :type cl:string
    :initform ""))
)

(cl:defclass move_hand_single-response (<move_hand_single-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <move_hand_single-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'move_hand_single-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<move_hand_single-response> is deprecated: use hand_planner-srv:move_hand_single-response instead.")))

(cl:ensure-generic-function 'ee_fnl_pos-val :lambda-list '(m))
(cl:defmethod ee_fnl_pos-val ((m <move_hand_single-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:ee_fnl_pos-val is deprecated.  Use hand_planner-srv:ee_fnl_pos instead.")
  (ee_fnl_pos m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <move_hand_single-response>) ostream)
  "Serializes a message object of type '<move_hand_single-response>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'ee_fnl_pos))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'ee_fnl_pos))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <move_hand_single-response>) istream)
  "Deserializes a message object of type '<move_hand_single-response>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'ee_fnl_pos) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'ee_fnl_pos) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<move_hand_single-response>)))
  "Returns string type for a service object of type '<move_hand_single-response>"
  "hand_planner/move_hand_singleResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'move_hand_single-response)))
  "Returns string type for a service object of type 'move_hand_single-response"
  "hand_planner/move_hand_singleResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<move_hand_single-response>)))
  "Returns md5sum for a message object of type '<move_hand_single-response>"
  "524c816a193ef0f9ecbab8a00330f1c6")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'move_hand_single-response)))
  "Returns md5sum for a message object of type 'move_hand_single-response"
  "524c816a193ef0f9ecbab8a00330f1c6")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<move_hand_single-response>)))
  "Returns full string definition for message of type '<move_hand_single-response>"
  (cl:format cl:nil "string ee_fnl_pos~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'move_hand_single-response)))
  "Returns full string definition for message of type 'move_hand_single-response"
  (cl:format cl:nil "string ee_fnl_pos~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <move_hand_single-response>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'ee_fnl_pos))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <move_hand_single-response>))
  "Converts a ROS message object to a list"
  (cl:list 'move_hand_single-response
    (cl:cons ':ee_fnl_pos (ee_fnl_pos msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'move_hand_single)))
  'move_hand_single-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'move_hand_single)))
  'move_hand_single-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'move_hand_single)))
  "Returns string type for a service object of type '<move_hand_single>"
  "hand_planner/move_hand_single")