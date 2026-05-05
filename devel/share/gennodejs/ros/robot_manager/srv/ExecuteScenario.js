// Auto-generated. Do not edit!

// (in-package robot_manager.srv)


"use strict";

const _serializer = _ros_msg_utils.Serialize;
const _arraySerializer = _serializer.Array;
const _deserializer = _ros_msg_utils.Deserialize;
const _arrayDeserializer = _deserializer.Array;
const _finder = _ros_msg_utils.Find;
const _getByteLength = _ros_msg_utils.getByteLength;

//-----------------------------------------------------------


//-----------------------------------------------------------

class ExecuteScenarioRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.scenario_name = null;
    }
    else {
      if (initObj.hasOwnProperty('scenario_name')) {
        this.scenario_name = initObj.scenario_name
      }
      else {
        this.scenario_name = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type ExecuteScenarioRequest
    // Serialize message field [scenario_name]
    bufferOffset = _serializer.string(obj.scenario_name, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ExecuteScenarioRequest
    let len;
    let data = new ExecuteScenarioRequest(null);
    // Deserialize message field [scenario_name]
    data.scenario_name = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.scenario_name);
    return length + 4;
  }

  static datatype() {
    // Returns string type for a service object
    return 'robot_manager/ExecuteScenarioRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'f8db1263fa94ef71a25951be9812323a';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    string scenario_name
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new ExecuteScenarioRequest(null);
    if (msg.scenario_name !== undefined) {
      resolved.scenario_name = msg.scenario_name;
    }
    else {
      resolved.scenario_name = ''
    }

    return resolved;
    }
};

class ExecuteScenarioResponse {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.success = null;
      this.message = null;
    }
    else {
      if (initObj.hasOwnProperty('success')) {
        this.success = initObj.success
      }
      else {
        this.success = false;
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
    // Serializes a message object of type ExecuteScenarioResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type ExecuteScenarioResponse
    let len;
    let data = new ExecuteScenarioResponse(null);
    // Deserialize message field [success]
    data.success = _deserializer.bool(buffer, bufferOffset);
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
    return 'robot_manager/ExecuteScenarioResponse';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '937c9679a518e3a18d831e57125ea522';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Response
    bool success
    string message
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new ExecuteScenarioResponse(null);
    if (msg.success !== undefined) {
      resolved.success = msg.success;
    }
    else {
      resolved.success = false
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
  Request: ExecuteScenarioRequest,
  Response: ExecuteScenarioResponse,
  md5sum() { return '49ad6dccb4141ce43faa2dea41abed12'; },
  datatype() { return 'robot_manager/ExecuteScenario'; }
};
