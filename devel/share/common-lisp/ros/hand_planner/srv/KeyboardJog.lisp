; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude KeyboardJog-request.msg.html

(cl:defclass <KeyboardJog-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass KeyboardJog-request (<KeyboardJog-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <KeyboardJog-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'KeyboardJog-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<KeyboardJog-request> is deprecated: use hand_planner-srv:KeyboardJog-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <KeyboardJog-request>) ostream)
  "Serializes a message object of type '<KeyboardJog-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <KeyboardJog-request>) istream)
  "Deserializes a message object of type '<KeyboardJog-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<KeyboardJog-request>)))
  "Returns string type for a service object of type '<KeyboardJog-request>"
  "hand_planner/KeyboardJogRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'KeyboardJog-request)))
  "Returns string type for a service object of type 'KeyboardJog-request"
  "hand_planner/KeyboardJogRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<KeyboardJog-request>)))
  "Returns md5sum for a message object of type '<KeyboardJog-request>"
  "f6fcb3b1ed8c7743c7fb7d5bcca28513")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'KeyboardJog-request)))
  "Returns md5sum for a message object of type 'KeyboardJog-request"
  "f6fcb3b1ed8c7743c7fb7d5bcca28513")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<KeyboardJog-request>)))
  "Returns full string definition for message of type '<KeyboardJog-request>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'KeyboardJog-request)))
  "Returns full string definition for message of type 'KeyboardJog-request"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <KeyboardJog-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <KeyboardJog-request>))
  "Converts a ROS message object to a list"
  (cl:list 'KeyboardJog-request
))
;//! \htmlinclude KeyboardJog-response.msg.html

(cl:defclass <KeyboardJog-response> (roslisp-msg-protocol:ros-message)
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

(cl:defclass KeyboardJog-response (<KeyboardJog-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <KeyboardJog-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'KeyboardJog-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<KeyboardJog-response> is deprecated: use hand_planner-srv:KeyboardJog-response instead.")))

(cl:ensure-generic-function 'ok-val :lambda-list '(m))
(cl:defmethod ok-val ((m <KeyboardJog-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:ok-val is deprecated.  Use hand_planner-srv:ok instead.")
  (ok m))

(cl:ensure-generic-function 'message-val :lambda-list '(m))
(cl:defmethod message-val ((m <KeyboardJog-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:message-val is deprecated.  Use hand_planner-srv:message instead.")
  (message m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <KeyboardJog-response>) ostream)
  "Serializes a message object of type '<KeyboardJog-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'ok) 1 0)) ostream)
  (cl:let ((__ros_str_len (cl:length (cl:slot-value msg 'message))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_str_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_str_len) ostream))
  (cl:map cl:nil #'(cl:lambda (c) (cl:write-byte (cl:char-code c) ostream)) (cl:slot-value msg 'message))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <KeyboardJog-response>) istream)
  "Deserializes a message object of type '<KeyboardJog-response>"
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
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<KeyboardJog-response>)))
  "Returns string type for a service object of type '<KeyboardJog-response>"
  "hand_planner/KeyboardJogResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'KeyboardJog-response)))
  "Returns string type for a service object of type 'KeyboardJog-response"
  "hand_planner/KeyboardJogResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<KeyboardJog-response>)))
  "Returns md5sum for a message object of type '<KeyboardJog-response>"
  "f6fcb3b1ed8c7743c7fb7d5bcca28513")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'KeyboardJog-response)))
  "Returns md5sum for a message object of type 'KeyboardJog-response"
  "f6fcb3b1ed8c7743c7fb7d5bcca28513")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<KeyboardJog-response>)))
  "Returns full string definition for message of type '<KeyboardJog-response>"
  (cl:format cl:nil "bool ok~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'KeyboardJog-response)))
  "Returns full string definition for message of type 'KeyboardJog-response"
  (cl:format cl:nil "bool ok~%string message~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <KeyboardJog-response>))
  (cl:+ 0
     1
     4 (cl:length (cl:slot-value msg 'message))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <KeyboardJog-response>))
  "Converts a ROS message object to a list"
  (cl:list 'KeyboardJog-response
    (cl:cons ':ok (ok msg))
    (cl:cons ':message (message msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'KeyboardJog)))
  'KeyboardJog-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'KeyboardJog)))
  'KeyboardJog-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'KeyboardJog)))
  "Returns string type for a service object of type '<KeyboardJog>"
  "hand_planner/KeyboardJog")