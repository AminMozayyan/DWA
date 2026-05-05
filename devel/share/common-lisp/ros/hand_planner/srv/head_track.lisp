; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude head_track-request.msg.html

(cl:defclass <head_track-request> (roslisp-msg-protocol:ros-message)
  ((duration_seconds
    :reader duration_seconds
    :initarg :duration_seconds
    :type cl:float
    :initform 0.0))
)

(cl:defclass head_track-request (<head_track-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <head_track-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'head_track-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<head_track-request> is deprecated: use hand_planner-srv:head_track-request instead.")))

(cl:ensure-generic-function 'duration_seconds-val :lambda-list '(m))
(cl:defmethod duration_seconds-val ((m <head_track-request>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:duration_seconds-val is deprecated.  Use hand_planner-srv:duration_seconds instead.")
  (duration_seconds m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <head_track-request>) ostream)
  "Serializes a message object of type '<head_track-request>"
  (cl:let ((bits (roslisp-utils:encode-double-float-bits (cl:slot-value msg 'duration_seconds))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 32) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 40) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 48) bits) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 56) bits) ostream))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <head_track-request>) istream)
  "Deserializes a message object of type '<head_track-request>"
    (cl:let ((bits 0))
      (cl:setf (cl:ldb (cl:byte 8 0) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 8) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 16) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 24) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 32) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 40) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 48) bits) (cl:read-byte istream))
      (cl:setf (cl:ldb (cl:byte 8 56) bits) (cl:read-byte istream))
    (cl:setf (cl:slot-value msg 'duration_seconds) (roslisp-utils:decode-double-float-bits bits)))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<head_track-request>)))
  "Returns string type for a service object of type '<head_track-request>"
  "hand_planner/head_trackRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'head_track-request)))
  "Returns string type for a service object of type 'head_track-request"
  "hand_planner/head_trackRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<head_track-request>)))
  "Returns md5sum for a message object of type '<head_track-request>"
  "731ff06c42f90c84fb6b7569644fba82")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'head_track-request)))
  "Returns md5sum for a message object of type 'head_track-request"
  "731ff06c42f90c84fb6b7569644fba82")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<head_track-request>)))
  "Returns full string definition for message of type '<head_track-request>"
  (cl:format cl:nil "float64 duration_seconds~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'head_track-request)))
  "Returns full string definition for message of type 'head_track-request"
  (cl:format cl:nil "float64 duration_seconds~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <head_track-request>))
  (cl:+ 0
     8
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <head_track-request>))
  "Converts a ROS message object to a list"
  (cl:list 'head_track-request
    (cl:cons ':duration_seconds (duration_seconds msg))
))
;//! \htmlinclude head_track-response.msg.html

(cl:defclass <head_track-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass head_track-response (<head_track-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <head_track-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'head_track-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<head_track-response> is deprecated: use hand_planner-srv:head_track-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <head_track-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:success-val is deprecated.  Use hand_planner-srv:success instead.")
  (success m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <head_track-response>) ostream)
  "Serializes a message object of type '<head_track-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <head_track-response>) istream)
  "Deserializes a message object of type '<head_track-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<head_track-response>)))
  "Returns string type for a service object of type '<head_track-response>"
  "hand_planner/head_trackResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'head_track-response)))
  "Returns string type for a service object of type 'head_track-response"
  "hand_planner/head_trackResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<head_track-response>)))
  "Returns md5sum for a message object of type '<head_track-response>"
  "731ff06c42f90c84fb6b7569644fba82")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'head_track-response)))
  "Returns md5sum for a message object of type 'head_track-response"
  "731ff06c42f90c84fb6b7569644fba82")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<head_track-response>)))
  "Returns full string definition for message of type '<head_track-response>"
  (cl:format cl:nil "bool success ~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'head_track-response)))
  "Returns full string definition for message of type 'head_track-response"
  (cl:format cl:nil "bool success ~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <head_track-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <head_track-response>))
  "Converts a ROS message object to a list"
  (cl:list 'head_track-response
    (cl:cons ':success (success msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'head_track)))
  'head_track-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'head_track)))
  'head_track-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'head_track)))
  "Returns string type for a service object of type '<head_track>"
  "hand_planner/head_track")