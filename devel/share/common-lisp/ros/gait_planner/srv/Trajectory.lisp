; Auto-generated. Do not edit!


(cl:in-package gait_planner-srv)


;//! \htmlinclude Trajectory-request.msg.html

(cl:defclass <Trajectory-request> (roslisp-msg-protocol:ros-message)
  ((alpha
    :reader alpha
    :initarg :alpha
    :type cl:float
    :initform 0.0)
   (t_double_support
    :reader t_double_support
    :initarg :t_double_support
    :type cl:float
    :initform 0.0)
   (t_step
    :reader t_step
    :initarg :t_step
    :type cl:float
    :initform 0.0)
   (step_length
    :reader step_length
    :initarg :step_length
    :type cl:float
    :initform 0.0)
   (step_width
    :reader step_width
    :initarg :step_width
    :type cl:float
    :initform 0.0)
   (COM_height
    :reader COM_height
    :initarg :COM_height
    :type cl:float
    :initform 0.0)
   (step_count
    :reader step_count
    :initarg :step_count
    :type cl:fixnum
    :initform 0)
   (ankle_height
    :reader ankle_height
    :initarg :ankle_height
    :type cl:float
    :initform 0.0)
   (dt
    :reader dt
    :initarg :dt
    :type cl:float
    :initform 0.0)
   (theta
    :reader theta
    :initarg :theta
    :type cl:float
    :initform 0.0)
   (step_height
    :reader step_height
    :initarg :step_height
    :type cl:float
    :initform 0.0)
   (com_offset
    :reader com_offset
    :initarg :com_offset
    :type cl:float
    :initform 0.0)
   (is_config
    :reader is_config
    :initarg :is_config
    :type cl:boolean
    :initform cl:nil)
   (hand_swing_angle
    :reader hand_swing_angle
    :initarg :hand_swing_angle
    :type cl:float
    :initform 0.0))
)

(cl:defclass Trajectory-request (<Trajectory-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Trajectory-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Trajectory-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name gait_planner-srv:<Trajectory-request> is deprecated: use gait_planner-srv:Trajectory-request instead.")))

(cl:ensure-generic-function 'alpha-val :lambda-list '(m))
(cl:defmethod alpha-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:alpha-val is deprecated.  Use gait_planner-srv:alpha instead.")
  (alpha m))

(cl:ensure-generic-function 't_double_support-val :lambda-list '(m))
(cl:defmethod t_double_support-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:t_double_support-val is deprecated.  Use gait_planner-srv:t_double_support instead.")
  (t_double_support m))

(cl:ensure-generic-function 't_step-val :lambda-list '(m))
(cl:defmethod t_step-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:t_step-val is deprecated.  Use gait_planner-srv:t_step instead.")
  (t_step m))

(cl:ensure-generic-function 'step_length-val :lambda-list '(m))
(cl:defmethod step_length-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:step_length-val is deprecated.  Use gait_planner-srv:step_length instead.")
  (step_length m))

(cl:ensure-generic-function 'step_width-val :lambda-list '(m))
(cl:defmethod step_width-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:step_width-val is deprecated.  Use gait_planner-srv:step_width instead.")
  (step_width m))

(cl:ensure-generic-function 'COM_height-val :lambda-list '(m))
(cl:defmethod COM_height-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:COM_height-val is deprecated.  Use gait_planner-srv:COM_height instead.")
  (COM_height m))

(cl:ensure-generic-function 'step_count-val :lambda-list '(m))
(cl:defmethod step_count-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:step_count-val is deprecated.  Use gait_planner-srv:step_count instead.")
  (step_count m))

(cl:ensure-generic-function 'ankle_height-val :lambda-list '(m))
(cl:defmethod ankle_height-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:ankle_height-val is deprecated.  Use gait_planner-srv:ankle_height instead.")
  (ankle_height m))

(cl:ensure-generic-function 'dt-val :lambda-list '(m))
(cl:defmethod dt-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:dt-val is deprecated.  Use gait_planner-srv:dt instead.")
  (dt m))

(cl:ensure-generic-function 'theta-val :lambda-list '(m))
(cl:defmethod theta-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:theta-val is deprecated.  Use gait_planner-srv:theta instead.")
  (theta m))

(cl:ensure-generic-function 'step_height-val :lambda-list '(m))
(cl:defmethod step_height-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:step_height-val is deprecated.  Use gait_planner-srv:step_height instead.")
  (step_height m))

(cl:ensure-generic-function 'com_offset-val :lambda-list '(m))
(cl:defmethod com_offset-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:com_offset-val is deprecated.  Use gait_planner-srv:com_offset instead.")
  (com_offset m))

(cl:ensure-generic-function 'is_config-val :lambda-list '(m))
(cl:defmethod is_config-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:is_config-val is deprecated.  Use gait_planner-srv:is_config instead.")
  (is_config m))

(cl:ensure-generic-function 'hand_swing_angle-val :lambda-list '(m))
(cl:defmethod hand_swing_angle-val ((m <Trajectory-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:hand_swing_angle-val is deprecated.  Use gait_planner-srv:hand_swing_angle instead.")
  (hand_swing_angle m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Trajectory-request>) ostream)
  "Serializes a message object of type '<Trajectory-request>"
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'alpha))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 't_double_support))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 't_step))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'step_length))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'step_width))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'COM_height))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let* ((signed (cl:slot-value msg 'step_count)) (unsigned (cl:if (cl:< signed 0) (cl:+ signed 256) signed)))
    (cl:write-byte (cl:ldb (cl:byte 8 0) unsigned) ostream)
    )
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'ankle_height))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'dt))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'theta))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'step_height))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'com_offset))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'is_config) 1 0)) ostream)
  (cl:let ((bits (roslisp-utils:encode-single-float-bits (cl:slot-value msg 'hand_swing_angle))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Trajectory-request>) istream)
  "Deserializes a message object of type '<Trajectory-request>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'alpha) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 't_double_support) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 't_step) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'step_length) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'step_width) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'COM_height) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((unsigned 0))
      (cl:setf (cl:ldb (cl:byte 8 0) unsigned) (cl:read-byte istream))
      (cl:setf (cl:slot-value msg 'step_count) (cl:if (cl:< unsigned 128) unsigned (cl:- unsigned 256))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'ankle_height) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'dt) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'theta) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'step_height) (roslisp-utils:decode-double-float-bits bits)))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'com_offset) (roslisp-utils:decode-double-float-bits bits)))
    (cl:setf (cl:slot-value msg 'is_config) (cl:not (cl:zerop (cl:read-byte istream))))
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'hand_swing_angle) (roslisp-utils:decode-single-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Trajectory-request>)))
  "Returns string type for a service object of type '<Trajectory-request>"
  "gait_planner/TrajectoryRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Trajectory-request)))
  "Returns string type for a service object of type 'Trajectory-request"
  "gait_planner/TrajectoryRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Trajectory-request>)))
  "Returns md5sum for a message object of type '<Trajectory-request>"
  "71007361308189900727450cbc4dea4b")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Trajectory-request)))
  "Returns md5sum for a message object of type 'Trajectory-request"
  "71007361308189900727450cbc4dea4b")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Trajectory-request>)))
  "Returns full string definition for message of type '<Trajectory-request>"
  (cl:format cl:nil "float64 alpha~%float64 t_double_support~%float64 t_step~%float64 step_length~%float64 step_width~%float64 COM_height~%int8 step_count~%float64 ankle_height~%float64 dt~%float64 theta~%float64 step_height~%float64 com_offset~%bool is_config~%float32 hand_swing_angle   ~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Trajectory-request)))
  "Returns full string definition for message of type 'Trajectory-request"
  (cl:format cl:nil "float64 alpha~%float64 t_double_support~%float64 t_step~%float64 step_length~%float64 step_width~%float64 COM_height~%int8 step_count~%float64 ankle_height~%float64 dt~%float64 theta~%float64 step_height~%float64 com_offset~%bool is_config~%float32 hand_swing_angle   ~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Trajectory-request>))
  (cl:+ 0
     8
     8
     8
     8
     8
     8
     1
     8
     8
     8
     8
     8
     1
     4
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Trajectory-request>))
  "Converts a ROS message object to a list"
  (cl:list 'Trajectory-request
    (cl:cons ':alpha (alpha msg))
    (cl:cons ':t_double_support (t_double_support msg))
    (cl:cons ':t_step (t_step msg))
    (cl:cons ':step_length (step_length msg))
    (cl:cons ':step_width (step_width msg))
    (cl:cons ':COM_height (COM_height msg))
    (cl:cons ':step_count (step_count msg))
    (cl:cons ':ankle_height (ankle_height msg))
    (cl:cons ':dt (dt msg))
    (cl:cons ':theta (theta msg))
    (cl:cons ':step_height (step_height msg))
    (cl:cons ':com_offset (com_offset msg))
    (cl:cons ':is_config (is_config msg))
    (cl:cons ':hand_swing_angle (hand_swing_angle msg))
))
;//! \htmlinclude Trajectory-response.msg.html

(cl:defclass <Trajectory-response> (roslisp-msg-protocol:ros-message)
  ((result
    :reader result
    :initarg :result
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass Trajectory-response (<Trajectory-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <Trajectory-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'Trajectory-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name gait_planner-srv:<Trajectory-response> is deprecated: use gait_planner-srv:Trajectory-response instead.")))

(cl:ensure-generic-function 'result-val :lambda-list '(m))
(cl:defmethod result-val ((m <Trajectory-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader gait_planner-srv:result-val is deprecated.  Use gait_planner-srv:result instead.")
  (result m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <Trajectory-response>) ostream)
  "Serializes a message object of type '<Trajectory-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'result) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <Trajectory-response>) istream)
  "Deserializes a message object of type '<Trajectory-response>"
    (cl:setf (cl:slot-value msg 'result) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<Trajectory-response>)))
  "Returns string type for a service object of type '<Trajectory-response>"
  "gait_planner/TrajectoryResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Trajectory-response)))
  "Returns string type for a service object of type 'Trajectory-response"
  "gait_planner/TrajectoryResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<Trajectory-response>)))
  "Returns md5sum for a message object of type '<Trajectory-response>"
  "71007361308189900727450cbc4dea4b")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'Trajectory-response)))
  "Returns md5sum for a message object of type 'Trajectory-response"
  "71007361308189900727450cbc4dea4b")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<Trajectory-response>)))
  "Returns full string definition for message of type '<Trajectory-response>"
  (cl:format cl:nil "bool result~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'Trajectory-response)))
  "Returns full string definition for message of type 'Trajectory-response"
  (cl:format cl:nil "bool result~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <Trajectory-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <Trajectory-response>))
  "Converts a ROS message object to a list"
  (cl:list 'Trajectory-response
    (cl:cons ':result (result msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'Trajectory)))
  'Trajectory-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'Trajectory)))
  'Trajectory-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'Trajectory)))
  "Returns string type for a service object of type '<Trajectory>"
  "gait_planner/Trajectory")