; Auto-generated. Do not edit!


(cl:in-package hand_planner-srv)


;//! \htmlinclude arm_back_to_home-request.msg.html

(cl:defclass <arm_back_to_home-request> (roslisp-msg-protocol:ros-message)
  ()
)

(cl:defclass arm_back_to_home-request (<arm_back_to_home-request>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <arm_back_to_home-request>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'arm_back_to_home-request)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<arm_back_to_home-request> is deprecated: use hand_planner-srv:arm_back_to_home-request instead.")))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <arm_back_to_home-request>) ostream)
  "Serializes a message object of type '<arm_back_to_home-request>"
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <arm_back_to_home-request>) istream)
  "Deserializes a message object of type '<arm_back_to_home-request>"
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<arm_back_to_home-request>)))
  "Returns string type for a service object of type '<arm_back_to_home-request>"
  "hand_planner/arm_back_to_homeRequest")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'arm_back_to_home-request)))
  "Returns string type for a service object of type 'arm_back_to_home-request"
  "hand_planner/arm_back_to_homeRequest")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<arm_back_to_home-request>)))
  "Returns md5sum for a message object of type '<arm_back_to_home-request>"
  "358e233cde0c8a8bcfea4ce193f8fc15")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'arm_back_to_home-request)))
  "Returns md5sum for a message object of type 'arm_back_to_home-request"
  "358e233cde0c8a8bcfea4ce193f8fc15")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<arm_back_to_home-request>)))
  "Returns full string definition for message of type '<arm_back_to_home-request>"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'arm_back_to_home-request)))
  "Returns full string definition for message of type 'arm_back_to_home-request"
  (cl:format cl:nil "~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <arm_back_to_home-request>))
  (cl:+ 0
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <arm_back_to_home-request>))
  "Converts a ROS message object to a list"
  (cl:list 'arm_back_to_home-request
))
;//! \htmlinclude arm_back_to_home-response.msg.html

(cl:defclass <arm_back_to_home-response> (roslisp-msg-protocol:ros-message)
  ((success
    :reader success
    :initarg :success
    :type cl:boolean
    :initform cl:nil))
)

(cl:defclass arm_back_to_home-response (<arm_back_to_home-response>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <arm_back_to_home-response>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'arm_back_to_home-response)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-srv:<arm_back_to_home-response> is deprecated: use hand_planner-srv:arm_back_to_home-response instead.")))

(cl:ensure-generic-function 'success-val :lambda-list '(m))
(cl:defmethod success-val ((m <arm_back_to_home-response>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-srv:success-val is deprecated.  Use hand_planner-srv:success instead.")
  (success m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <arm_back_to_home-response>) ostream)
  "Serializes a message object of type '<arm_back_to_home-response>"
  (cl:write-byte (cl:ldb (cl:byte 8 0) (cl:if (cl:slot-value msg 'success) 1 0)) ostream)
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <arm_back_to_home-response>) istream)
  "Deserializes a message object of type '<arm_back_to_home-response>"
    (cl:setf (cl:slot-value msg 'success) (cl:not (cl:zerop (cl:read-byte istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<arm_back_to_home-response>)))
  "Returns string type for a service object of type '<arm_back_to_home-response>"
  "hand_planner/arm_back_to_homeResponse")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'arm_back_to_home-response)))
  "Returns string type for a service object of type 'arm_back_to_home-response"
  "hand_planner/arm_back_to_homeResponse")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<arm_back_to_home-response>)))
  "Returns md5sum for a message object of type '<arm_back_to_home-response>"
  "358e233cde0c8a8bcfea4ce193f8fc15")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'arm_back_to_home-response)))
  "Returns md5sum for a message object of type 'arm_back_to_home-response"
  "358e233cde0c8a8bcfea4ce193f8fc15")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<arm_back_to_home-response>)))
  "Returns full string definition for message of type '<arm_back_to_home-response>"
  (cl:format cl:nil "bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'arm_back_to_home-response)))
  "Returns full string definition for message of type 'arm_back_to_home-response"
  (cl:format cl:nil "bool success~%~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <arm_back_to_home-response>))
  (cl:+ 0
     1
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <arm_back_to_home-response>))
  "Converts a ROS message object to a list"
  (cl:list 'arm_back_to_home-response
    (cl:cons ':success (success msg))
))
(cl:defmethod roslisp-msg-protocol:service-request-type ((msg (cl:eql 'arm_back_to_home)))
  'arm_back_to_home-request)
(cl:defmethod roslisp-msg-protocol:service-response-type ((msg (cl:eql 'arm_back_to_home)))
  'arm_back_to_home-response)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'arm_back_to_home)))
  "Returns string type for a service object of type '<arm_back_to_home>"
  "hand_planner/arm_back_to_home")