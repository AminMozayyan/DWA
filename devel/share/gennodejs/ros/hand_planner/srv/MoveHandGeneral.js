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

class MoveHandGeneralRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.commands = null;
      this.go_home_on_finish = null;
    }
    else {
      if (initObj.hasOwnProperty('commands')) {
        this.commands = initObj.commands
      }
      else {
        this.commands = [];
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
    // Serializes a message object of type MoveHandGeneralRequest
    // Serialize message field [commands]
    bufferOffset = _arraySerializer.string(obj.commands, buffer, bufferOffset, null);
    // Serialize message field [go_home_on_finish]
    bufferOffset = _serializer.bool(obj.go_home_on_finish, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MoveHandGeneralRequest
    let len;
    let data = new MoveHandGeneralRequest(null);
    // Deserialize message field [commands]
    data.commands = _arrayDeserializer.string(buffer, bufferOffset, null)
    // Deserialize message field [go_home_on_finish]
    data.go_home_on_finish = _deserializer.bool(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    object.commands.forEach((val) => {
      length += 4 + _getByteLength(val);
    });
    return length + 5;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand_planner/MoveHandGeneralRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'ab43f354ad6f957316de9c8154b8b272';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    string[] commands
    bool go_home_on_finish
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new MoveHandGeneralRequest(null);
    if (msg.commands !== undefined) {
      resolved.commands = msg.commands;
    }
    else {
      resolved.commands = []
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

class MoveHandGeneralResponse {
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
    // Serializes a message object of type MoveHandGeneralResponse
    // Serialize message field [ok]
    bufferOffset = _serializer.bool(obj.ok, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type MoveHandGeneralResponse
    let len;
    let data = new MoveHandGeneralResponse(null);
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
    return 'hand_planner/MoveHandGeneralResponse';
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
    const resolved = new MoveHandGeneralResponse(null);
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
  Request: MoveHandGeneralRequest,
  Response: MoveHandGeneralResponse,
  md5sum() { return '5efe8e9e95d751ef2ba6631de1547ec7'; },
  datatype() { return 'hand_planner/MoveHandGeneral'; }
};
