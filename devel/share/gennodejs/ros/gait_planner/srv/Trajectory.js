// Auto-generated. Do not edit!

// (in-package gait_planner.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class TrajectoryRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.alpha = null;
      this.t_double_support = null;
      this.t_step = null;
      this.step_length = null;
      this.step_width = null;
      this.COM_height = null;
      this.step_count = null;
      this.ankle_height = null;
      this.dt = null;
      this.theta = null;
      this.step_height = null;
      this.com_offset = null;
      this.is_config = null;
      this.hand_swing_angle = null;
    }
    else {
      if (initObj.hasOwnProperty('alpha')) {
        this.alpha = initObj.alpha
      }
      else {
        this.alpha = 0.0;
      }
      if (initObj.hasOwnProperty('t_double_support')) {
        this.t_double_support = initObj.t_double_support
      }
      else {
        this.t_double_support = 0.0;
      }
      if (initObj.hasOwnProperty('t_step')) {
        this.t_step = initObj.t_step
      }
      else {
        this.t_step = 0.0;
      }
      if (initObj.hasOwnProperty('step_length')) {
        this.step_length = initObj.step_length
      }
      else {
        this.step_length = 0.0;
      }
      if (initObj.hasOwnProperty('step_width')) {
        this.step_width = initObj.step_width
      }
      else {
        this.step_width = 0.0;
      }
      if (initObj.hasOwnProperty('COM_height')) {
        this.COM_height = initObj.COM_height
      }
      else {
        this.COM_height = 0.0;
      }
      if (initObj.hasOwnProperty('step_count')) {
        this.step_count = initObj.step_count
      }
      else {
        this.step_count = 0;
      }
      if (initObj.hasOwnProperty('ankle_height')) {
        this.ankle_height = initObj.ankle_height
      }
      else {
        this.ankle_height = 0.0;
      }
      if (initObj.hasOwnProperty('dt')) {
        this.dt = initObj.dt
      }
      else {
        this.dt = 0.0;
      }
      if (initObj.hasOwnProperty('theta')) {
        this.theta = initObj.theta
      }
      else {
        this.theta = 0.0;
      }
      if (initObj.hasOwnProperty('step_height')) {
        this.step_height = initObj.step_height
      }
      else {
        this.step_height = 0.0;
      }
      if (initObj.hasOwnProperty('com_offset')) {
        this.com_offset = initObj.com_offset
      }
      else {
        this.com_offset = 0.0;
      }
      if (initObj.hasOwnProperty('is_config')) {
        this.is_config = initObj.is_config
      }
      else {
        this.is_config = false;
      }
      if (initObj.hasOwnProperty('hand_swing_angle')) {
        this.hand_swing_angle = initObj.hand_swing_angle
      }
      else {
        this.hand_swing_angle = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type TrajectoryRequest
    // Serialize message field [alpha]
    bufferOffset = _serializer.float64(obj.alpha, buffer, bufferOffset);
    // Serialize message field [t_double_support]
    bufferOffset = _serializer.float64(obj.t_double_support, buffer, bufferOffset);
    // Serialize message field [t_step]
    bufferOffset = _serializer.float64(obj.t_step, buffer, bufferOffset);
    // Serialize message field [step_length]
    bufferOffset = _serializer.float64(obj.step_length, buffer, bufferOffset);
    // Serialize message field [step_width]
    bufferOffset = _serializer.float64(obj.step_width, buffer, bufferOffset);
    // Serialize message field [COM_height]
    bufferOffset = _serializer.float64(obj.COM_height, buffer, bufferOffset);
    // Serialize message field [step_count]
    bufferOffset = _serializer.int8(obj.step_count, buffer, bufferOffset);
    // Serialize message field [ankle_height]
    bufferOffset = _serializer.float64(obj.ankle_height, buffer, bufferOffset);
    // Serialize message field [dt]
    bufferOffset = _serializer.float64(obj.dt, buffer, bufferOffset);
    // Serialize message field [theta]
    bufferOffset = _serializer.float64(obj.theta, buffer, bufferOffset);
    // Serialize message field [step_height]
    bufferOffset = _serializer.float64(obj.step_height, buffer, bufferOffset);
    // Serialize message field [com_offset]
    bufferOffset = _serializer.float64(obj.com_offset, buffer, bufferOffset);
    // Serialize message field [is_config]
    bufferOffset = _serializer.bool(obj.is_config, buffer, bufferOffset);
    // Serialize message field [hand_swing_angle]
    bufferOffset = _serializer.float32(obj.hand_swing_angle, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type TrajectoryRequest
    let len;
    let data = new TrajectoryRequest(null);
    // Deserialize message field [alpha]
    data.alpha = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [t_double_support]
    data.t_double_support = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [t_step]
    data.t_step = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [step_length]
    data.step_length = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [step_width]
    data.step_width = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [COM_height]
    data.COM_height = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [step_count]
    data.step_count = _deserializer.int8(buffer, bufferOffset);
    // Deserialize message field [ankle_height]
    data.ankle_height = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [dt]
    data.dt = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [theta]
    data.theta = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [step_height]
    data.step_height = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [com_offset]
    data.com_offset = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [is_config]
    data.is_config = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [hand_swing_angle]
    data.hand_swing_angle = _deserializer.float32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 94;
  }

  static datatype() {
    // Returns string type for a service object
    return 'gait_planner/TrajectoryRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'a880d1e3ecaa62f1685e428ed62a2227';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64 alpha
    float64 t_double_support
    float64 t_step
    float64 step_length
    float64 step_width
    float64 COM_height
    int8 step_count
    float64 ankle_height
    float64 dt
    float64 theta
    float64 step_height
    float64 com_offset
    bool is_config
    float32 hand_swing_angle   
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new TrajectoryRequest(null);
    if (msg.alpha !== undefined) {
      resolved.alpha = msg.alpha;
    }
    else {
      resolved.alpha = 0.0
    }

    if (msg.t_double_support !== undefined) {
      resolved.t_double_support = msg.t_double_support;
    }
    else {
      resolved.t_double_support = 0.0
    }

    if (msg.t_step !== undefined) {
      resolved.t_step = msg.t_step;
    }
    else {
      resolved.t_step = 0.0
    }

    if (msg.step_length !== undefined) {
      resolved.step_length = msg.step_length;
    }
    else {
      resolved.step_length = 0.0
    }

    if (msg.step_width !== undefined) {
      resolved.step_width = msg.step_width;
    }
    else {
      resolved.step_width = 0.0
    }

    if (msg.COM_height !== undefined) {
      resolved.COM_height = msg.COM_height;
    }
    else {
      resolved.COM_height = 0.0
    }

    if (msg.step_count !== undefined) {
      resolved.step_count = msg.step_count;
    }
    else {
      resolved.step_count = 0
    }

    if (msg.ankle_height !== undefined) {
      resolved.ankle_height = msg.ankle_height;
    }
    else {
      resolved.ankle_height = 0.0
    }

    if (msg.dt !== undefined) {
      resolved.dt = msg.dt;
    }
    else {
      resolved.dt = 0.0
    }

    if (msg.theta !== undefined) {
      resolved.theta = msg.theta;
    }
    else {
      resolved.theta = 0.0
    }

    if (msg.step_height !== undefined) {
      resolved.step_height = msg.step_height;
    }
    else {
      resolved.step_height = 0.0
    }

    if (msg.com_offset !== undefined) {
      resolved.com_offset = msg.com_offset;
    }
    else {
      resolved.com_offset = 0.0
    }

    if (msg.is_config !== undefined) {
      resolved.is_config = msg.is_config;
    }
    else {
      resolved.is_config = false
    }

    if (msg.hand_swing_angle !== undefined) {
      resolved.hand_swing_angle = msg.hand_swing_angle;
    }
    else {
      resolved.hand_swing_angle = 0.0
    }

    return resolved;
    }
};

class TrajectoryResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.result = null;
    }
    else {
      if (initObj.hasOwnProperty('result')) {
        this.result = initObj.result
      }
      else {
        this.result = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type TrajectoryResponse
    // Serialize message field [result]
    bufferOffset = _serializer.bool(obj.result, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type TrajectoryResponse
    let len;
    let data = new TrajectoryResponse(null);
    // Deserialize message field [result]
    data.result = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 1;
  }

  static datatype() {
    // Returns string type for a service object
    return 'gait_planner/TrajectoryResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'eb13ac1f1354ccecb7941ee8fa2192e8';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool result
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new TrajectoryResponse(null);
    if (msg.result !== undefined) {
      resolved.result = msg.result;
    }
    else {
      resolved.result = false
    }

    return resolved;
    }
};

module.exports = {
  Request: TrajectoryRequest,
  Response: TrajectoryResponse,
  md5sum() { return '71007361308189900727450cbc4dea4b'; },
  datatype() { return 'gait_planner/Trajectory'; }
};
