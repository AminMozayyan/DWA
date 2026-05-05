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

class GeneralTrajRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.init_com_pos = null;
      this.init_com_orient = null;
      this.final_com_pos = null;
      this.final_com_orient = null;
      this.init_lankle_pos = null;
      this.init_lankle_orient = null;
      this.final_lankle_pos = null;
      this.final_lankle_orient = null;
      this.init_rankle_pos = null;
      this.init_rankle_orient = null;
      this.final_rankle_pos = null;
      this.final_rankle_orient = null;
      this.time = null;
      this.dt = null;
    }
    else {
      if (initObj.hasOwnProperty('init_com_pos')) {
        this.init_com_pos = initObj.init_com_pos
      }
      else {
        this.init_com_pos = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('init_com_orient')) {
        this.init_com_orient = initObj.init_com_orient
      }
      else {
        this.init_com_orient = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('final_com_pos')) {
        this.final_com_pos = initObj.final_com_pos
      }
      else {
        this.final_com_pos = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('final_com_orient')) {
        this.final_com_orient = initObj.final_com_orient
      }
      else {
        this.final_com_orient = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('init_lankle_pos')) {
        this.init_lankle_pos = initObj.init_lankle_pos
      }
      else {
        this.init_lankle_pos = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('init_lankle_orient')) {
        this.init_lankle_orient = initObj.init_lankle_orient
      }
      else {
        this.init_lankle_orient = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('final_lankle_pos')) {
        this.final_lankle_pos = initObj.final_lankle_pos
      }
      else {
        this.final_lankle_pos = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('final_lankle_orient')) {
        this.final_lankle_orient = initObj.final_lankle_orient
      }
      else {
        this.final_lankle_orient = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('init_rankle_pos')) {
        this.init_rankle_pos = initObj.init_rankle_pos
      }
      else {
        this.init_rankle_pos = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('init_rankle_orient')) {
        this.init_rankle_orient = initObj.init_rankle_orient
      }
      else {
        this.init_rankle_orient = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('final_rankle_pos')) {
        this.final_rankle_pos = initObj.final_rankle_pos
      }
      else {
        this.final_rankle_pos = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('final_rankle_orient')) {
        this.final_rankle_orient = initObj.final_rankle_orient
      }
      else {
        this.final_rankle_orient = new Array(3).fill(0);
      }
      if (initObj.hasOwnProperty('time')) {
        this.time = initObj.time
      }
      else {
        this.time = 0.0;
      }
      if (initObj.hasOwnProperty('dt')) {
        this.dt = initObj.dt
      }
      else {
        this.dt = 0.0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type GeneralTrajRequest
    // Check that the constant length array field [init_com_pos] has the right length
    if (obj.init_com_pos.length !== 3) {
      throw new Error('Unable to serialize array field init_com_pos - length must be 3')
    }
    // Serialize message field [init_com_pos]
    bufferOffset = _arraySerializer.float64(obj.init_com_pos, buffer, bufferOffset, 3);
    // Check that the constant length array field [init_com_orient] has the right length
    if (obj.init_com_orient.length !== 3) {
      throw new Error('Unable to serialize array field init_com_orient - length must be 3')
    }
    // Serialize message field [init_com_orient]
    bufferOffset = _arraySerializer.float64(obj.init_com_orient, buffer, bufferOffset, 3);
    // Check that the constant length array field [final_com_pos] has the right length
    if (obj.final_com_pos.length !== 3) {
      throw new Error('Unable to serialize array field final_com_pos - length must be 3')
    }
    // Serialize message field [final_com_pos]
    bufferOffset = _arraySerializer.float64(obj.final_com_pos, buffer, bufferOffset, 3);
    // Check that the constant length array field [final_com_orient] has the right length
    if (obj.final_com_orient.length !== 3) {
      throw new Error('Unable to serialize array field final_com_orient - length must be 3')
    }
    // Serialize message field [final_com_orient]
    bufferOffset = _arraySerializer.float64(obj.final_com_orient, buffer, bufferOffset, 3);
    // Check that the constant length array field [init_lankle_pos] has the right length
    if (obj.init_lankle_pos.length !== 3) {
      throw new Error('Unable to serialize array field init_lankle_pos - length must be 3')
    }
    // Serialize message field [init_lankle_pos]
    bufferOffset = _arraySerializer.float64(obj.init_lankle_pos, buffer, bufferOffset, 3);
    // Check that the constant length array field [init_lankle_orient] has the right length
    if (obj.init_lankle_orient.length !== 3) {
      throw new Error('Unable to serialize array field init_lankle_orient - length must be 3')
    }
    // Serialize message field [init_lankle_orient]
    bufferOffset = _arraySerializer.float64(obj.init_lankle_orient, buffer, bufferOffset, 3);
    // Check that the constant length array field [final_lankle_pos] has the right length
    if (obj.final_lankle_pos.length !== 3) {
      throw new Error('Unable to serialize array field final_lankle_pos - length must be 3')
    }
    // Serialize message field [final_lankle_pos]
    bufferOffset = _arraySerializer.float64(obj.final_lankle_pos, buffer, bufferOffset, 3);
    // Check that the constant length array field [final_lankle_orient] has the right length
    if (obj.final_lankle_orient.length !== 3) {
      throw new Error('Unable to serialize array field final_lankle_orient - length must be 3')
    }
    // Serialize message field [final_lankle_orient]
    bufferOffset = _arraySerializer.float64(obj.final_lankle_orient, buffer, bufferOffset, 3);
    // Check that the constant length array field [init_rankle_pos] has the right length
    if (obj.init_rankle_pos.length !== 3) {
      throw new Error('Unable to serialize array field init_rankle_pos - length must be 3')
    }
    // Serialize message field [init_rankle_pos]
    bufferOffset = _arraySerializer.float64(obj.init_rankle_pos, buffer, bufferOffset, 3);
    // Check that the constant length array field [init_rankle_orient] has the right length
    if (obj.init_rankle_orient.length !== 3) {
      throw new Error('Unable to serialize array field init_rankle_orient - length must be 3')
    }
    // Serialize message field [init_rankle_orient]
    bufferOffset = _arraySerializer.float64(obj.init_rankle_orient, buffer, bufferOffset, 3);
    // Check that the constant length array field [final_rankle_pos] has the right length
    if (obj.final_rankle_pos.length !== 3) {
      throw new Error('Unable to serialize array field final_rankle_pos - length must be 3')
    }
    // Serialize message field [final_rankle_pos]
    bufferOffset = _arraySerializer.float64(obj.final_rankle_pos, buffer, bufferOffset, 3);
    // Check that the constant length array field [final_rankle_orient] has the right length
    if (obj.final_rankle_orient.length !== 3) {
      throw new Error('Unable to serialize array field final_rankle_orient - length must be 3')
    }
    // Serialize message field [final_rankle_orient]
    bufferOffset = _arraySerializer.float64(obj.final_rankle_orient, buffer, bufferOffset, 3);
    // Serialize message field [time]
    bufferOffset = _serializer.float64(obj.time, buffer, bufferOffset);
    // Serialize message field [dt]
    bufferOffset = _serializer.float64(obj.dt, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GeneralTrajRequest
    let len;
    let data = new GeneralTrajRequest(null);
    // Deserialize message field [init_com_pos]
    data.init_com_pos = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [init_com_orient]
    data.init_com_orient = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [final_com_pos]
    data.final_com_pos = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [final_com_orient]
    data.final_com_orient = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [init_lankle_pos]
    data.init_lankle_pos = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [init_lankle_orient]
    data.init_lankle_orient = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [final_lankle_pos]
    data.final_lankle_pos = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [final_lankle_orient]
    data.final_lankle_orient = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [init_rankle_pos]
    data.init_rankle_pos = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [init_rankle_orient]
    data.init_rankle_orient = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [final_rankle_pos]
    data.final_rankle_pos = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [final_rankle_orient]
    data.final_rankle_orient = _arrayDeserializer.float64(buffer, bufferOffset, 3)
    // Deserialize message field [time]
    data.time = _deserializer.float64(buffer, bufferOffset);
    // Deserialize message field [dt]
    data.dt = _deserializer.float64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 304;
  }

  static datatype() {
    // Returns string type for a service object
    return 'gait_planner/GeneralTrajRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '8038b57c45d214075610d6acbf6f0316';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    float64[3] init_com_pos
    float64[3] init_com_orient
    float64[3] final_com_pos
    float64[3] final_com_orient
    float64[3] init_lankle_pos
    float64[3] init_lankle_orient
    float64[3] final_lankle_pos
    float64[3] final_lankle_orient
    float64[3] init_rankle_pos
    float64[3] init_rankle_orient
    float64[3] final_rankle_pos
    float64[3] final_rankle_orient
    float64 time
    float64 dt
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new GeneralTrajRequest(null);
    if (msg.init_com_pos !== undefined) {
      resolved.init_com_pos = msg.init_com_pos;
    }
    else {
      resolved.init_com_pos = new Array(3).fill(0)
    }

    if (msg.init_com_orient !== undefined) {
      resolved.init_com_orient = msg.init_com_orient;
    }
    else {
      resolved.init_com_orient = new Array(3).fill(0)
    }

    if (msg.final_com_pos !== undefined) {
      resolved.final_com_pos = msg.final_com_pos;
    }
    else {
      resolved.final_com_pos = new Array(3).fill(0)
    }

    if (msg.final_com_orient !== undefined) {
      resolved.final_com_orient = msg.final_com_orient;
    }
    else {
      resolved.final_com_orient = new Array(3).fill(0)
    }

    if (msg.init_lankle_pos !== undefined) {
      resolved.init_lankle_pos = msg.init_lankle_pos;
    }
    else {
      resolved.init_lankle_pos = new Array(3).fill(0)
    }

    if (msg.init_lankle_orient !== undefined) {
      resolved.init_lankle_orient = msg.init_lankle_orient;
    }
    else {
      resolved.init_lankle_orient = new Array(3).fill(0)
    }

    if (msg.final_lankle_pos !== undefined) {
      resolved.final_lankle_pos = msg.final_lankle_pos;
    }
    else {
      resolved.final_lankle_pos = new Array(3).fill(0)
    }

    if (msg.final_lankle_orient !== undefined) {
      resolved.final_lankle_orient = msg.final_lankle_orient;
    }
    else {
      resolved.final_lankle_orient = new Array(3).fill(0)
    }

    if (msg.init_rankle_pos !== undefined) {
      resolved.init_rankle_pos = msg.init_rankle_pos;
    }
    else {
      resolved.init_rankle_pos = new Array(3).fill(0)
    }

    if (msg.init_rankle_orient !== undefined) {
      resolved.init_rankle_orient = msg.init_rankle_orient;
    }
    else {
      resolved.init_rankle_orient = new Array(3).fill(0)
    }

    if (msg.final_rankle_pos !== undefined) {
      resolved.final_rankle_pos = msg.final_rankle_pos;
    }
    else {
      resolved.final_rankle_pos = new Array(3).fill(0)
    }

    if (msg.final_rankle_orient !== undefined) {
      resolved.final_rankle_orient = msg.final_rankle_orient;
    }
    else {
      resolved.final_rankle_orient = new Array(3).fill(0)
    }

    if (msg.time !== undefined) {
      resolved.time = msg.time;
    }
    else {
      resolved.time = 0.0
    }

    if (msg.dt !== undefined) {
      resolved.dt = msg.dt;
    }
    else {
      resolved.dt = 0.0
    }

    return resolved;
    }
};

class GeneralTrajResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.duration = null;
    }
    else {
      if (initObj.hasOwnProperty('duration')) {
        this.duration = initObj.duration
      }
      else {
        this.duration = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type GeneralTrajResponse
    // Serialize message field [duration]
    bufferOffset = _serializer.int32(obj.duration, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type GeneralTrajResponse
    let len;
    let data = new GeneralTrajResponse(null);
    // Deserialize message field [duration]
    data.duration = _deserializer.int32(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    return 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'gait_planner/GeneralTrajResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '1f60182c6a4cf2e688b1837c24d5f12e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    int32 duration
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new GeneralTrajResponse(null);
    if (msg.duration !== undefined) {
      resolved.duration = msg.duration;
    }
    else {
      resolved.duration = 0
    }

    return resolved;
    }
};

module.exports = {
  Request: GeneralTrajRequest,
  Response: GeneralTrajResponse,
  md5sum() { return '84e3b77f8a65d39028e5c8695de83e13'; },
  datatype() { return 'gait_planner/GeneralTraj'; }
};
