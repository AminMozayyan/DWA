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

class JntAngsRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.iter = null;
      this.left_ft = null;
      this.right_ft = null;
      this.config = null;
      this.jnt_vel = null;
      this.accelerometer = null;
      this.gyro = null;
      this.right_bump = null;
      this.left_bump = null;
    }
    else {
      if (initObj.hasOwnProperty('iter')) {
        this.iter = initObj.iter
      }
      else {
        this.iter = 0;
      }
      if (initObj.hasOwnProperty('left_ft')) {
        this.left_ft = initObj.left_ft
      }
      else {
        this.left_ft = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('right_ft')) {
        this.right_ft = initObj.right_ft
      }
      else {
        this.right_ft = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('config')) {
        this.config = initObj.config
      }
      else {
        this.config = new Array(12).fill(0);
      }
      if (initObj.hasOwnProperty('jnt_vel')) {
        this.jnt_vel = initObj.jnt_vel
      }
      else {
        this.jnt_vel = new Array(12).fill(0);
      }
      if (initObj.hasOwnProperty('accelerometer')) {
        this.accelerometer = initObj.accelerometer
      }
      else {
        this.accelerometer = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('gyro')) {
        this.gyro = initObj.gyro
      }
      else {
        this.gyro = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('right_bump')) {
        this.right_bump = initObj.right_bump
      }
      else {
        this.right_bump = new Array(4).fill(0);
      }
      if (initObj.hasOwnProperty('left_bump')) {
        this.left_bump = initObj.left_bump
      }
      else {
        this.left_bump = new Array(4).fill(0);
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type JntAngsRequest
    // Serialize message field [iter]
    bufferOffset = _serializer.int32(obj.iter, buffer, bufferOffset);
    // Check that the constant length array field [left_ft] has the right length
    if (obj.left_ft.length !== 3) {
      throw new Error('Unable to serialize array field left_ft - length must be 3')
    }
    // Serialize message field [left_ft]
    bufferOffset = _arraySerializer.float64(obj.left_ft, buffer, bufferOffset, 3);
    // Check that the constant length array field [right_ft] has the right length
    if (obj.right_ft.length !== 3) {
      throw new Error('Unable to serialize array field right_ft - length must be 3')
    }
    // Serialize message field [right_ft]
    bufferOffset = _arraySerializer.float64(obj.right_ft, buffer, bufferOffset, 3);
    // Check that the constant length array field [config] has the right length
    if (obj.config.length !== 12) {
      throw new Error('Unable to serialize array field config - length must be 12')
    }
    // Serialize message field [config]
    bufferOffset = _arraySerializer.float64(obj.config, buffer, bufferOffset, 12);
    // Check that the constant length array field [jnt_vel] has the right length
    if (obj.jnt_vel.length !== 12) {
      throw new Error('Unable to serialize array field jnt_vel - length must be 12')
    }
    // Serialize message field [jnt_vel]
    bufferOffset = _arraySerializer.float64(obj.jnt_vel, buffer, bufferOffset, 12);
    // Check that the constant length array field [accelerometer] has the right length
    if (obj.accelerometer.length !== 3) {
      throw new Error('Unable to serialize array field accelerometer - length must be 3')
    }
    // Serialize message field [accelerometer]
    bufferOffset = _arraySerializer.float64(obj.accelerometer, buffer, bufferOffset, 3);
    // Check that the constant length array field [gyro] has the right length
    if (obj.gyro.length !== 3) {
      throw new Error('Unable to serialize array field gyro - length must be 3')
    }
    // Serialize message field [gyro]
    bufferOffset = _arraySerializer.float64(obj.gyro, buffer, bufferOffset, 3);
    // Check that the constant length array field [right_bump] has the right length
    if (obj.right_bump.length !== 4) {
      throw new Error('Unable to serialize array field right_bump - length must be 4')
    }
    // Serialize message field [right_bump]
    bufferOffset = _arraySerializer.int32(obj.right_bump, buffer, bufferOffset, 4);
    // Check that the constant length array field [left_bump] has the right length
    if (obj.left_bump.length !== 4) {
      throw new Error('Unable to serialize array field left_bump - length must be 4')
    }
    // Serialize message field [left_bump]
    bufferOffset = _arraySerializer.int32(obj.left_bump, buffer, bufferOffset, 4);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type JntAngsRequest
    let len;
    let data = new JntAngsRequest(null);
    // Deserialize message field [iter]
    data.iter = _deserializer.int32(buffer, bufferOffset);
    // Deserialize message field [left_ft]
    data.left_ft = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [right_ft]
    data.right_ft = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [config]
    data.config = _arrayDeserializer.float64(buffer, bufferOffset, 12)
    // Deserialize message field [jnt_vel]
    data.jnt_vel = _arrayDeserializer.float64(buffer, bufferOffset, 12)
    // Deserialize message field [accelerometer]
    data.accelerometer = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [gyro]
    data.gyro = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [right_bump]
    data.right_bump = _arrayDeserializer.int32(buffer, bufferOffset, 4)
    // Deserialize message field [left_bump]
    data.left_bump = _arrayDeserializer.int32(buffer, bufferOffset, 4)
    return data;
  }

  static getMessageSize(object) {
    return 324;
  }

  static datatype() {
    // Returns string type for a service object
    return 'gait_planner/JntAngsRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'c033779e256ac64e58daab9ab857e94d';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    int32 iter
    float64[3] left_ft
    float64[3] right_ft
    float64[12] config
    float64[12] jnt_vel
    float64[3] accelerometer
    float64[3] gyro
    int32[4] right_bump
    int32[4] left_bump
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new JntAngsRequest(null);
    if (msg.iter !== undefined) {
      resolved.iter = msg.iter;
    }
    else {
      resolved.iter = 0
    }

    if (msg.left_ft !== undefined) {
      resolved.left_ft = msg.left_ft;
    }
    else {
      resolved.left_ft = new Array(3).fill(0)
    }

    if (msg.right_ft !== undefined) {
      resolved.right_ft = msg.right_ft;
    }
    else {
      resolved.right_ft = new Array(3).fill(0)
    }

    if (msg.config !== undefined) {
      resolved.config = msg.config;
    }
    else {
      resolved.config = new Array(12).fill(0)
    }

    if (msg.jnt_vel !== undefined) {
      resolved.jnt_vel = msg.jnt_vel;
    }
    else {
      resolved.jnt_vel = new Array(12).fill(0)
    }

    if (msg.accelerometer !== undefined) {
      resolved.accelerometer = msg.accelerometer;
    }
    else {
      resolved.accelerometer = new Array(3).fill(0)
    }

    if (msg.gyro !== undefined) {
      resolved.gyro = msg.gyro;
    }
    else {
      resolved.gyro = new Array(3).fill(0)
    }

    if (msg.right_bump !== undefined) {
      resolved.right_bump = msg.right_bump;
    }
    else {
      resolved.right_bump = new Array(4).fill(0)
    }

    if (msg.left_bump !== undefined) {
      resolved.left_bump = msg.left_bump;
    }
    else {
      resolved.left_bump = new Array(4).fill(0)
    }

    return resolved;
    }
};

class JntAngsResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.jnt_angs = null;
      this.status = null;
    }
    else {
      if (initObj.hasOwnProperty('jnt_angs')) {
        this.jnt_angs = initObj.jnt_angs
      }
      else {
        this.jnt_angs = new Array(12).fill(0);
      }
      if (initObj.hasOwnProperty('status')) {
        this.status = initObj.status
      }
      else {
        this.status = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type JntAngsResponse
    // Check that the constant length array field [jnt_angs] has the right length
    if (obj.jnt_angs.length !== 12) {
      throw new Error('Unable to serialize array field jnt_angs - length must be 12')
    }
    // Serialize message field [jnt_angs]
    bufferOffset = _arraySerializer.float32(obj.jnt_angs, buffer, bufferOffset, 12);
    // Serialize message field [status]
    bufferOffset = _serializer.int8(obj.status, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type JntAngsResponse
    let len;
    let data = new JntAngsResponse(null);
    // Deserialize message field [jnt_angs]
    data.jnt_angs = _arrayDeserializer.float32(buffer, bufferOffset, 12)
    // Deserialize message field [status]
    data.status = _deserializer.int8(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 49;
  }

  static datatype() {
    // Returns string type for a service object
    return 'gait_planner/JntAngsResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '3f775a3cf3a0143b5060557f91b2b78f';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float32[12] jnt_angs
    int8 status
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new JntAngsResponse(null);
    if (msg.jnt_angs !== undefined) {
      resolved.jnt_angs = msg.jnt_angs;
    }
    else {
      resolved.jnt_angs = new Array(12).fill(0)
    }

    if (msg.status !== undefined) {
      resolved.status = msg.status;
    }
    else {
      resolved.status = 0
    }

    return resolved;
    }
};

module.exports = {
  Request: JntAngsRequest,
  Response: JntAngsResponse,
  md5sum() { return 'fbb7ac35d65990f4d0320b27a7bdc3d8'; },
  datatype() { return 'gait_planner/JntAngs'; }
};
