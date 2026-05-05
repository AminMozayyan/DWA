// Auto-generated. Do not edit!

// (in-package hand_planner.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class move_hand_singleRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.mode = null;
      this.ee_ini_pos = null;
      this.scenario = null;
      this.scen_count = null;
      this.t_total = null;
    }
    else {
      if (initObj.hasOwnProperty('mode')) {
        this.mode = initObj.mode
      }
      else {
        this.mode = '';
      }
      if (initObj.hasOwnProperty('ee_ini_pos')) {
        this.ee_ini_pos = initObj.ee_ini_pos
      }
      else {
        this.ee_ini_pos = '';
      }
      if (initObj.hasOwnProperty('scenario')) {
        this.scenario = initObj.scenario
      }
      else {
        this.scenario = [];
      }
      if (initObj.hasOwnProperty('scen_count')) {
        this.scen_count = initObj.scen_count
      }
      else {
        this.scen_count = 0;
      }
      if (initObj.hasOwnProperty('t_total')) {
        this.t_total = initObj.t_total
      }
      else {
        this.t_total = 0;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type move_hand_singleRequest
    // Serialize message field [mode]
    bufferOffset = _serializer.string(obj.mode, buffer, bufferOffset);
    // Serialize message field [ee_ini_pos]
    bufferOffset = _serializer.string(obj.ee_ini_pos, buffer, bufferOffset);
    // Serialize message field [scenario]
    bufferOffset = _arraySerializer.string(obj.scenario, buffer, bufferOffset, null);
    // Serialize message field [scen_count]
    bufferOffset = _serializer.int64(obj.scen_count, buffer, bufferOffset);
    // Serialize message field [t_total]
    bufferOffset = _serializer.int64(obj.t_total, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type move_hand_singleRequest
    let len;
    let data = new move_hand_singleRequest(null);
    // Deserialize message field [mode]
    data.mode = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [ee_ini_pos]
    data.ee_ini_pos = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [scenario]
    data.scenario = _arrayDeserializer.string(buffer, bufferOffset, null)
    // Deserialize message field [scen_count]
    data.scen_count = _deserializer.int64(buffer, bufferOffset);
    // Deserialize message field [t_total]
    data.t_total = _deserializer.int64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.mode);
    length += _getByteLength(object.ee_ini_pos);
    object.scenario.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    return length + 28;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand_planner/move_hand_singleRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '849ea71794bcb7d0cb4b4a04e70983d1';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string mode
    string ee_ini_pos
    string[] scenario
    int64 scen_count
    int64 t_total
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new move_hand_singleRequest(null);
    if (msg.mode !== undefined) {
      resolved.mode = msg.mode;
    }
    else {
      resolved.mode = ''
    }

    if (msg.ee_ini_pos !== undefined) {
      resolved.ee_ini_pos = msg.ee_ini_pos;
    }
    else {
      resolved.ee_ini_pos = ''
    }

    if (msg.scenario !== undefined) {
      resolved.scenario = msg.scenario;
    }
    else {
      resolved.scenario = []
    }

    if (msg.scen_count !== undefined) {
      resolved.scen_count = msg.scen_count;
    }
    else {
      resolved.scen_count = 0
    }

    if (msg.t_total !== undefined) {
      resolved.t_total = msg.t_total;
    }
    else {
      resolved.t_total = 0
    }

    return resolved;
    }
};

class move_hand_singleResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.ee_fnl_pos = null;
    }
    else {
      if (initObj.hasOwnProperty('ee_fnl_pos')) {
        this.ee_fnl_pos = initObj.ee_fnl_pos
      }
      else {
        this.ee_fnl_pos = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type move_hand_singleResponse
    // Serialize message field [ee_fnl_pos]
    bufferOffset = _serializer.string(obj.ee_fnl_pos, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type move_hand_singleResponse
    let len;
    let data = new move_hand_singleResponse(null);
    // Deserialize message field [ee_fnl_pos]
    data.ee_fnl_pos = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.ee_fnl_pos);
    return length + 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand_planner/move_hand_singleResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'c86b22f2847e093240accfc583bdb084';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string ee_fnl_pos
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new move_hand_singleResponse(null);
    if (msg.ee_fnl_pos !== undefined) {
      resolved.ee_fnl_pos = msg.ee_fnl_pos;
    }
    else {
      resolved.ee_fnl_pos = ''
    }

    return resolved;
    }
};

module.exports = {
  Request: move_hand_singleRequest,
  Response: move_hand_singleResponse,
  md5sum() { return '524c816a193ef0f9ecbab8a00330f1c6'; },
  datatype() { return 'hand_planner/move_hand_single'; }
};
