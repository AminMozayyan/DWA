; Auto-generated. Do not edit!


(cl:in-package hand_planner-msg)


;//! \htmlinclude DetectionInfoArray.msg.html

(cl:defclass <DetectionInfoArray> (roslisp-msg-protocol:ros-message)
  ((detections
    :reader detections
    :initarg :detections
    :type (cl:vector hand_planner-msg:DetectionInfo)
   :initform (cl:make-array 0 :element-type 'hand_planner-msg:DetectionInfo :initial-element (cl:make-instance 'hand_planner-msg:DetectionInfo))))
)

(cl:defclass DetectionInfoArray (<DetectionInfoArray>)
  ())

(cl:defmethod cl:initialize-instance :after ((m <DetectionInfoArray>) cl:&rest args)
  (cl:declare (cl:ignorable args))
  (cl:unless (cl:typep m 'DetectionInfoArray)
    (roslisp-msg-protocol:msg-deprecation-warning "using old message class name hand_planner-msg:<DetectionInfoArray> is deprecated: use hand_planner-msg:DetectionInfoArray instead.")))

(cl:ensure-generic-function 'detections-val :lambda-list '(m))
(cl:defmethod detections-val ((m <DetectionInfoArray>))
  (roslisp-msg-protocol:msg-deprecation-warning "Using old-style slot reader hand_planner-msg:detections-val is deprecated.  Use hand_planner-msg:detections instead.")
  (detections m))
(cl:defmethod roslisp-msg-protocol:serialize ((msg <DetectionInfoArray>) ostream)
  "Serializes a message object of type '<DetectionInfoArray>"
  (cl:let ((__ros_arr_len (cl:length (cl:slot-value msg 'detections))))
    (cl:write-byte (cl:ldb (cl:byte 8 0) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 8) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 16) __ros_arr_len) ostream)
    (cl:write-byte (cl:ldb (cl:byte 8 24) __ros_arr_len) ostream))
  (cl:map cl:nil #'(cl:lambda (ele) (roslisp-msg-protocol:serialize ele ostream))
   (cl:slot-value msg 'detections))
)
(cl:defmethod roslisp-msg-protocol:deserialize ((msg <DetectionInfoArray>) istream)
  "Deserializes a message object of type '<DetectionInfoArray>"
  (cl:let ((__ros_arr_len 0))
    (cl:setf (cl:ldb (cl:byte 8 0) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 8) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 16) __ros_arr_len) (cl:read-byte istream))
    (cl:setf (cl:ldb (cl:byte 8 24) __ros_arr_len) (cl:read-byte istream))
  (cl:setf (cl:slot-value msg 'detections) (cl:make-array __ros_arr_len))
  (cl:let ((vals (cl:slot-value msg 'detections)))
    (cl:dotimes (i __ros_arr_len)
    (cl:setf (cl:aref vals i) (cl:make-instance 'hand_planner-msg:DetectionInfo))
  (roslisp-msg-protocol:deserialize (cl:aref vals i) istream))))
  msg
)
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql '<DetectionInfoArray>)))
  "Returns string type for a message object of type '<DetectionInfoArray>"
  "hand_planner/DetectionInfoArray")
(cl:defmethod roslisp-msg-protocol:ros-datatype ((msg (cl:eql 'DetectionInfoArray)))
  "Returns string type for a message object of type 'DetectionInfoArray"
  "hand_planner/DetectionInfoArray")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql '<DetectionInfoArray>)))
  "Returns md5sum for a message object of type '<DetectionInfoArray>"
  "194f877c386c137c071a873a543ae6e0")
(cl:defmethod roslisp-msg-protocol:md5sum ((type (cl:eql 'DetectionInfoArray)))
  "Returns md5sum for a message object of type 'DetectionInfoArray"
  "194f877c386c137c071a873a543ae6e0")
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql '<DetectionInfoArray>)))
  "Returns full string definition for message of type '<DetectionInfoArray>"
  (cl:format cl:nil "DetectionInfo[] detections~%~%================================================================================~%MSG: hand_planner/DetectionInfo~%float32 distance~%int32 class_id~%int32 x~%int32 y~%int32 height~%int32 width~%~%~%"))
(cl:defmethod roslisp-msg-protocol:message-definition ((type (cl:eql 'DetectionInfoArray)))
  "Returns full string definition for message of type 'DetectionInfoArray"
  (cl:format cl:nil "DetectionInfo[] detections~%~%================================================================================~%MSG: hand_planner/DetectionInfo~%float32 distance~%int32 class_id~%int32 x~%int32 y~%int32 height~%int32 width~%~%~%"))
(cl:defmethod roslisp-msg-protocol:serialization-length ((msg <DetectionInfoArray>))
  (cl:+ 0
     4 (cl:reduce #'cl:+ (cl:slot-value msg 'detections) :key #'(cl:lambda (ele) (cl:declare (cl:ignorable ele)) (cl:+ (roslisp-msg-protocol:serialization-length ele))))
))
(cl:defmethod roslisp-msg-protocol:ros-message-to-list ((msg <DetectionInfoArray>))
  "Converts a ROS message object to a list"
  (cl:list 'DetectionInfoArray
    (cl:cons ':detections (detections msg))
))
