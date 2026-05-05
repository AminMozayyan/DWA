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

class MoveHandsGeneralRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.right_commands = null;
      this.left_commands = null;
      this.right_enable = null;
      this.left_enable = null;
      this.go_home_on_finish = null;
    }
    else {
      if (initObj.hasOwnProperty('right_commands')) {
        this.right_commands = initObj.right_commands
      }
      else {
        this.right_commands = [];
      }
      if (initObj.hasOwnProperty('left_commands')) {
        this.left_commands = initObj.left_commands
      }
      else {
        this.left_commands = [];
      }
      if (initObj.hasOwnProperty('right_enable')) {
        this.right_enable = initObj.right_enable
      }
      else {
        this.right_enable = false;
      }
      if (initObj.hasOwnProperty('left_enable')) {
        this.left_enable = initObj.left_enable
      }
      else {
        this.left_enable = false;
      }
      if (initObj.hasOwnProperty('go_home_on_finish')) {
        this.go_home_on_finish = initObj.go_home_on_finish
      }
      else {
        this.go_home_on_finish = false;
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MoveHandsGeneralRequest
    // Serialize message field [right_commands]
    bufferOffset = _arraySerializer.string(obj.right_commands, buffer, bufferOffset, null);
    // Serialize message field [left_commands]
    bufferOffset = _arraySerializer.string(obj.left_commands, buffer, bufferOffset, null);
    // Serialize message field [right_enable]
    bufferOffset = _serializer.bool(obj.right_enable, buffer, bufferOffset);
    // Serialize message field [left_enable]
    bufferOffset = _serializer.bool(obj.left_enable, buffer, bufferOffset);
    // Serialize message field [go_home_on_finish]
    bufferOffset = _serializer.bool(obj.go_home_on_finish, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MoveHandsGeneralRequest
    let len;
    let data = new MoveHandsGeneralRequest(null);
    // Deserialize message field [right_commands]
    data.right_commands = _arrayDeserializer.string(buffer, bufferOffset, null)
    // Deserialize message field [left_commands]
    data.left_commands = _arrayDeserializer.string(buffer, bufferOffset, null)
    // Deserialize message field [right_enable]
    data.right_enable = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [left_enable]
    data.left_enable = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [go_home_on_finish]
    data.go_home_on_finish = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    object.right_commands.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    object.left_commands.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    return length + 11;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand_planner/MoveHandsGeneralRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'ba25565734026831781ff2c45390c99f';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string[] right_commands
    string[] left_commands
    bool right_enable
    bool left_enable
    bool go_home_on_finish
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MoveHandsGeneralRequest(null);
    if (msg.right_commands !== undefined) {
      resolved.right_commands = msg.right_commands;
    }
    else {
      resolved.right_commands = []
    }

    if (msg.left_commands !== undefined) {
      resolved.left_commands = msg.left_commands;
    }
    else {
      resolved.left_commands = []
    }

    if (msg.right_enable !== undefined) {
      resolved.right_enable = msg.right_enable;
    }
    else {
      resolved.right_enable = false
    }

    if (msg.left_enable !== undefined) {
      resolved.left_enable = msg.left_enable;
    }
    else {
      resolved.left_enable = false
    }

    if (msg.go_home_on_finish !== undefined) {
      resolved.go_home_on_finish = msg.go_home_on_finish;
    }
    else {
      resolved.go_home_on_finish = false
    }

    return resolved;
    }
};

class MoveHandsGeneralResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.ok = null;
      this.message = null;
    }
    else {
      if (initObj.hasOwnProperty('ok')) {
        this.ok = initObj.ok
      }
      else {
        this.ok = false;
      }
      if (initObj.hasOwnProperty('message')) {
        this.message = initObj.message
      }
      else {
        this.message = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type MoveHandsGeneralResponse
    // Serialize message field [ok]
    bufferOffset = _serializer.bool(obj.ok, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MoveHandsGeneralResponse
    let len;
    let data = new MoveHandsGeneralResponse(null);
    // Deserialize message field [ok]
    data.ok = _deserializer.bool(buffer, bufferOffset);
    // Deserialize message field [message]
    data.message = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.message);
    return length + 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand_planner/MoveHandsGeneralResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'f6fcb3b1ed8c7743c7fb7d5bcca28513';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    bool ok
    string message
    
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MoveHandsGeneralResponse(null);
    if (msg.ok !== undefined) {
      resolved.ok = msg.ok;
    }
    else {
      resolved.ok = false
    }

    if (msg.message !== undefined) {
      resolved.message = msg.message;
    }
    else {
      resolved.message = ''
    }

    return resolved;
    }
};

module.exports = {
  Request: MoveHandsGeneralRequest,
  Response: MoveHandsGeneralResponse,
  md5sum() { return '4652987d1602f7e8b2361f0227cf3a75'; },
  datatype() { return 'hand_planner/MoveHandsGeneral'; }
};
