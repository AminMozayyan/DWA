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

class move_hand_bothRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.ee_ini_posR = null;
      this.scenarioR = null;
      this.scenR_count = null;
      this.ee_ini_posL = null;
      this.scenarioL = null;
      this.scenL_count = null;
      this.t_total = null;
    }
    else {
      if (initObj.hasOwnProperty('ee_ini_posR')) {
        this.ee_ini_posR = initObj.ee_ini_posR
      }
      else {
        this.ee_ini_posR = '';
      }
      if (initObj.hasOwnProperty('scenarioR')) {
        this.scenarioR = initObj.scenarioR
      }
      else {
        this.scenarioR = [];
      }
      if (initObj.hasOwnProperty('scenR_count')) {
        this.scenR_count = initObj.scenR_count
      }
      else {
        this.scenR_count = 0;
      }
      if (initObj.hasOwnProperty('ee_ini_posL')) {
        this.ee_ini_posL = initObj.ee_ini_posL
      }
      else {
        this.ee_ini_posL = '';
      }
      if (initObj.hasOwnProperty('scenarioL')) {
        this.scenarioL = initObj.scenarioL
      }
      else {
        this.scenarioL = [];
      }
      if (initObj.hasOwnProperty('scenL_count')) {
        this.scenL_count = initObj.scenL_count
      }
      else {
        this.scenL_count = 0;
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
    // Serializes a message object of type move_hand_bothRequest
    // Serialize message field [ee_ini_posR]
    bufferOffset = _serializer.string(obj.ee_ini_posR, buffer, bufferOffset);
    // Serialize message field [scenarioR]
    bufferOffset = _arraySerializer.string(obj.scenarioR, buffer, bufferOffset, null);
    // Serialize message field [scenR_count]
    bufferOffset = _serializer.int64(obj.scenR_count, buffer, bufferOffset);
    // Serialize message field [ee_ini_posL]
    bufferOffset = _serializer.string(obj.ee_ini_posL, buffer, bufferOffset);
    // Serialize message field [scenarioL]
    bufferOffset = _arraySerializer.string(obj.scenarioL, buffer, bufferOffset, null);
    // Serialize message field [scenL_count]
    bufferOffset = _serializer.int64(obj.scenL_count, buffer, bufferOffset);
    // Serialize message field [t_total]
    bufferOffset = _serializer.int64(obj.t_total, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type move_hand_bothRequest
    let len;
    let data = new move_hand_bothRequest(null);
    // Deserialize message field [ee_ini_posR]
    data.ee_ini_posR = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [scenarioR]
    data.scenarioR = _arrayDeserializer.string(buffer, bufferOffset, null)
    // Deserialize message field [scenR_count]
    data.scenR_count = _deserializer.int64(buffer, bufferOffset);
    // Deserialize message field [ee_ini_posL]
    data.ee_ini_posL = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [scenarioL]
    data.scenarioL = _arrayDeserializer.string(buffer, bufferOffset, null)
    // Deserialize message field [scenL_count]
    data.scenL_count = _deserializer.int64(buffer, bufferOffset);
    // Deserialize message field [t_total]
    data.t_total = _deserializer.int64(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.ee_ini_posR);
    object.scenarioR.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    length += _getByteLength(object.ee_ini_posL);
    object.scenarioL.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    return length + 40;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand_planner/move_hand_bothRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '0ba108f4395dd4344983f2310128044e';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string ee_ini_posR
    string[] scenarioR
    int64 scenR_count
    string ee_ini_posL
    string[] scenarioL
    int64 scenL_count
    int64 t_total
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new move_hand_bothRequest(null);
    if (msg.ee_ini_posR !== undefined) {
      resolved.ee_ini_posR = msg.ee_ini_posR;
    }
    else {
      resolved.ee_ini_posR = ''
    }

    if (msg.scenarioR !== undefined) {
      resolved.scenarioR = msg.scenarioR;
    }
    else {
      resolved.scenarioR = []
    }

    if (msg.scenR_count !== undefined) {
      resolved.scenR_count = msg.scenR_count;
    }
    else {
      resolved.scenR_count = 0
    }

    if (msg.ee_ini_posL !== undefined) {
      resolved.ee_ini_posL = msg.ee_ini_posL;
    }
    else {
      resolved.ee_ini_posL = ''
    }

    if (msg.scenarioL !== undefined) {
      resolved.scenarioL = msg.scenarioL;
    }
    else {
      resolved.scenarioL = []
    }

    if (msg.scenL_count !== undefined) {
      resolved.scenL_count = msg.scenL_count;
    }
    else {
      resolved.scenL_count = 0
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

class move_hand_bothResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.ee_fnl_posR = null;
      this.ee_fnl_posL = null;
    }
    else {
      if (initObj.hasOwnProperty('ee_fnl_posR')) {
        this.ee_fnl_posR = initObj.ee_fnl_posR
      }
      else {
        this.ee_fnl_posR = '';
      }
      if (initObj.hasOwnProperty('ee_fnl_posL')) {
        this.ee_fnl_posL = initObj.ee_fnl_posL
      }
      else {
        this.ee_fnl_posL = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type move_hand_bothResponse
    // Serialize message field [ee_fnl_posR]
    bufferOffset = _serializer.string(obj.ee_fnl_posR, buffer, bufferOffset);
    // Serialize message field [ee_fnl_posL]
    bufferOffset = _serializer.string(obj.ee_fnl_posL, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type move_hand_bothResponse
    let len;
    let data = new move_hand_bothResponse(null);
    // Deserialize message field [ee_fnl_posR]
    data.ee_fnl_posR = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [ee_fnl_posL]
    data.ee_fnl_posL = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.ee_fnl_posR);
    length += _getByteLength(object.ee_fnl_posL);
    return length + 8;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand_planner/move_hand_bothResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'd7e059b46d090f87ff32c337e41a27de';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string ee_fnl_posR
    string ee_fnl_posL
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new move_hand_bothResponse(null);
    if (msg.ee_fnl_posR !== undefined) {
      resolved.ee_fnl_posR = msg.ee_fnl_posR;
    }
    else {
      resolved.ee_fnl_posR = ''
    }

    if (msg.ee_fnl_posL !== undefined) {
      resolved.ee_fnl_posL = msg.ee_fnl_posL;
    }
    else {
      resolved.ee_fnl_posL = ''
    }

    return resolved;
    }
};

module.exports = {
  Request: move_hand_bothRequest,
  Response: move_hand_bothResponse,
  md5sum() { return 'a7103daa9366d6b8b4bc257f4a3764ae'; },
  datatype() { return 'hand_planner/move_hand_both'; }
};
