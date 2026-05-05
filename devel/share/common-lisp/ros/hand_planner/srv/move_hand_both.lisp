; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude move_hand_both-request.msg.html

(cl:defclass <move_hand_both-request> (roslisp-msg-protocol:ros-message)
  ((ee_ini_posR
    :reader ee_ini_posR
    :initarg :ee_ini_posR
    :type cl:string
    :initform "")
   (scenarioR
    :reader scenarioR
    :initarg :scenarioR
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element ""))
   (scenR_count
    :reader scenR_count
    :initarg :scenR_count
    :type cl:integer
    :initform 0)
   (ee_ini_posL
    :reader ee_ini_posL
    :initarg :ee_ini_posL
    :type cl:string
    :initform "")
   (scenarioL
    :reader scenarioL
    :initarg :scenarioL
    :type (cl:vector cl:string)
   :initform (cl:make-array 0 :element-type 'cl:string :initial-element ""))
   (scenL_count
    :reader scenL_count
    :initarg :scenL_count
    :type cl:integer
    :initform 0)
   (t_total
    :reader t_total
    :initarg :t_total
    :type cl:integer
    :initform 0))
)

(cl:defclass move_hand_both-request (<move_hand_both-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <move_hand_both-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'move_hand_both-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<move_hand_both-request> is deprecated: use hand_planner-srv:move_hand_both-request instead.")))

(cl:ensure-generic-function 'ee_ini_posR-val :lambda-list '(m))
(cl:defmethod ee_ini_posR-val ((m <move_hand_both-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:ee_ini_posR-val is deprecated.  Use hand_planner-srv:ee_ini_posR instead.")
  (ee_ini_posR m))

(cl:ensure-generic-function 'scenarioR-val :lambda-list '(m))
(cl:defmethod scenarioR-val ((m <move_hand_both-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:scenarioR-val is deprecated.  Use hand_planner-srv:scenarioR instead.")
  (scenarioR m))

(cl:ensure-generic-function 'scenR_count-val :lambda-list '(m))
(cl:defmethod scenR_count-val ((m <move_hand_both-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:scenR_count-val is deprecated.  Use hand_planner-srv:scenR_count instead.")
  (scenR_count m))

(cl:ensure-generic-function 'ee_ini_posL-val :lambda-list '(m))
(cl:defmethod ee_ini_posL-val ((m <move_hand_both-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:ee_ini_posL-val is deprecated.  Use hand_planner-srv:ee_ini_posL instead.")
  (ee_ini_posL m))

(cl:ensure-generic-function 'scenarioL-val :lambda-list '(m))
(cl:defmethod scenarioL-val ((m <move_hand_both-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:scenarioL-val is deprecated.  Use hand_planner-srv:scenarioL instead.")
  (scenarioL m))

(cl:ensure-generic-function 'scenL_count-val :lambda-list '(m))
(cl:defmethod scenL_count-val ((m <move_hand_both-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:scenL_count-val is deprecated.  Use hand_planner-srv:scenL_count instead.")
  (scenL_count m))

(cl:ensure-generic-function 't_total-val :lambda-list '(m))
(cl:defmethod t_total-val ((m <move_hand_both-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:t_total-val is deprecated.  Use hand_planner-srv:t_total instead.")
  (t_total m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <move_hand_both-request>) ostream)
  "Serializes a message object of type '<move_hand_both-request>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'ee_ini_posR))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'ee_ini_posR))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'scenarioR))))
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
   (cl:slot-value msg 'scenarioR))
  (cl:let* ((signed (cl:slot-value msg 'scenR_count)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 18446744073709551616) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) unsigned) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) unsigned) ostream)
    )
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'ee_ini_posL))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'ee_ini_posL))
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'scenarioL))))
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
   (cl:slot-value msg 'scenarioL))
  (cl:let* ((signed (cl:slot-value msg 'scenL_count)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 18446744073709551616) signed)))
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
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <move_hand_both-request>) istream)
  "Deserializes a message object of type '<move_hand_both-request>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'ee_ini_posR) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'ee_ini_posR) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'scenarioR) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'scenarioR)))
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
      (cl:setf (cl:slot-value msg 'scenR_count) (cl:if (cl:< unsigned 9223372036854775808) unsigned (cl:- unsigned 18446744073709551616))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'ee_ini_posL) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'ee_ini_posL) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'scenarioL) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'scenarioL)))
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
      (cl:setf (cl:slot-value msg 'scenL_count) (cl:if (cl:< unsigned 9223372036854775808) unsigned (cl:- unsigned 18446744073709551616))))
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<move_hand_both-request>)))
  "Returns string type for a service object of type '<move_hand_both-request>"
  "hand_planner/move_hand_bothRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'move_hand_both-request)))
  "Returns string type for a service object of type 'move_hand_both-request"
  "hand_planner/move_hand_bothRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<move_hand_both-request>)))
  "Returns md5sum for a message object of type '<move_hand_both-request>"
  "a7103daa9366d6b8b4bc257f4a3764ae")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'move_hand_both-request)))
  "Returns md5sum for a message object of type 'move_hand_both-request"
  "a7103daa9366d6b8b4bc257f4a3764ae")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<move_hand_both-request>)))
  "Returns full string definition for message of type '<move_hand_both-request>"
  (cl:format cl:nil "string ee_ini_posR~%string[] scenarioR~%int64 scenR_count~%string ee_ini_posL~%string[] scenarioL~%int64 scenL_count~%int64 t_total~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'move_hand_both-request)))
  "Returns full string definition for message of type 'move_hand_both-request"
  (cl:format cl:nil "string ee_ini_posR~%string[] scenarioR~%int64 scenR_count~%string ee_ini_posL~%string[] scenarioL~%int64 scenL_count~%int64 t_total~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <move_hand_both-request>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'ee_ini_posR))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'scenarioR) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
     8
     4 (cl:length (cl:slot-value msg 'ee_ini_posL))
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'scenarioL) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ 4 (cl:length ele))))
     8
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <move_hand_both-request>))
  "Converts a ROS message object to a list"
  (cl:list 'move_hand_both-request
    (cl:cons ':ee_ini_posR (ee_ini_posR msg))
    (cl:cons ':scenarioR (scenarioR msg))
    (cl:cons ':scenR_count (scenR_count msg))
    (cl:cons ':ee_ini_posL (ee_ini_posL msg))
    (cl:cons ':scenarioL (scenarioL msg))
    (cl:cons ':scenL_count (scenL_count msg))
    (cl:cons ':t_total (t_total msg))
))
;//! \htmlinclude move_hand_both-response.msg.html

(cl:defclass <move_hand_both-response> (roslisp-msg-protocol:ros-message)
  ((ee_fnl_posR
    :reader ee_fnl_posR
    :initarg :ee_fnl_posR
    :type cl:string
    :initform "")
   (ee_fnl_posL
    :reader ee_fnl_posL
    :initarg :ee_fnl_posL
    :type cl:string
    :initform ""))
)

(cl:defclass move_hand_both-response (<move_hand_both-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <move_hand_both-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'move_hand_both-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<move_hand_both-response> is deprecated: use hand_planner-srv:move_hand_both-response instead.")))

(cl:ensure-generic-function 'ee_fnl_posR-val :lambda-list '(m))
(cl:defmethod ee_fnl_posR-val ((m <move_hand_both-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:ee_fnl_posR-val is deprecated.  Use hand_planner-srv:ee_fnl_posR instead.")
  (ee_fnl_posR m))

(cl:ensure-generic-function 'ee_fnl_posL-val :lambda-list '(m))
(cl:defmethod ee_fnl_posL-val ((m <move_hand_both-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:ee_fnl_posL-val is deprecated.  Use hand_planner-srv:ee_fnl_posL instead.")
  (ee_fnl_posL m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <move_hand_both-response>) ostream)
  "Serializes a message object of type '<move_hand_both-response>"
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'ee_fnl_posR))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'ee_fnl_posR))
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'ee_fnl_posL))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'ee_fnl_posL))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <move_hand_both-response>) istream)
  "Deserializes a message object of type '<move_hand_both-response>"
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'ee_fnl_posR) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'ee_fnl_posR) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
    (cl:let ((__ros_str_len 0))
      (cl:setf (cl:ldb (cl:byte 8 0) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) __ros_str_len) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'ee_fnl_posL) (cl:make-string __ros_str_len))
      (cl:dotimes (__ros_str_idx __ros_str_len msg)
        (cl:setf (cl:char (cl:slot-value msg 'ee_fnl_posL) __ros_str_idx) (cl:code-char (cl:read-byte istream)))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<move_hand_both-response>)))
  "Returns string type for a service object of type '<move_hand_both-response>"
  "hand_planner/move_hand_bothResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'move_hand_both-response)))
  "Returns string type for a service object of type 'move_hand_both-response"
  "hand_planner/move_hand_bothResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<move_hand_both-response>)))
  "Returns md5sum for a message object of type '<move_hand_both-response>"
  "a7103daa9366d6b8b4bc257f4a3764ae")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'move_hand_both-response)))
  "Returns md5sum for a message object of type 'move_hand_both-response"
  "a7103daa9366d6b8b4bc257f4a3764ae")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<move_hand_both-response>)))
  "Returns full string definition for message of type '<move_hand_both-response>"
  (cl:format cl:nil "string ee_fnl_posR~%string ee_fnl_posL~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'move_hand_both-response)))
  "Returns full string definition for message of type 'move_hand_both-response"
  (cl:format cl:nil "string ee_fnl_posR~%string ee_fnl_posL~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <move_hand_both-response>))
  (cl:+ 0
     4 (cl:length (cl:slot-value msg 'ee_fnl_posR))
     4 (cl:length (cl:slot-value msg 'ee_fnl_posL))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <move_hand_both-response>))
  "Converts a ROS message object to a list"
  (cl:list 'move_hand_both-response
    (cl:cons ':ee_fnl_posR (ee_fnl_posR msg))
    (cl:cons ':ee_fnl_posL (ee_fnl_posL msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'move_hand_both)))
  'move_hand_both-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'move_hand_both)))
  'move_hand_both-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'move_hand_both)))
  "Returns string type for a service object of type '<move_hand_both>"
  "hand_planner/move_hand_both")