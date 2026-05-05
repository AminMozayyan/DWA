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

class FingerScenarioRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.scenario_name = null;
      this.hand_selection = null;
    }
    else {
      if (initObj.hasOwnProperty('scenario_name')) {
        this.scenario_name = initObj.scenario_name
      }
      else {
        this.scenario_name = '';
      }
      if (initObj.hasOwnProperty('hand_selection')) {
        this.hand_selection = initObj.hand_selection
      }
      else {
        this.hand_selection = '';
      }
    }
  }

  static serialize(obj, buffer, bufferOffset) {
    // Serializes a message object of type FingerScenarioRequest
    // Serialize message field [scenario_name]
    bufferOffset = _serializer.string(obj.scenario_name, buffer, bufferOffset);
    // Serialize message field [hand_selection]
    bufferOffset = _serializer.string(obj.hand_selection, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type FingerScenarioRequest
    let len;
    let data = new FingerScenarioRequest(null);
    // Deserialize message field [scenario_name]
    data.scenario_name = _deserializer.string(buffer, bufferOffset);
    // Deserialize message field [hand_selection]
    data.hand_selection = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += _getByteLength(object.scenario_name);
    length += _getByteLength(object.hand_selection);
    return length + 8;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand_planner/FingerScenarioRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return '1aa3b5ba71494fead403a5138cb11935';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    string scenario_name
    string hand_selection  # "right", "left" (default="right")
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new FingerScenarioRequest(null);
    if (msg.scenario_name !== undefined) {
      resolved.scenario_name = msg.scenario_name;
    }
    else {
      resolved.scenario_name = ''
    }

    if (msg.hand_selection !== undefined) {
      resolved.hand_selection = msg.hand_selection;
    }
    else {
      resolved.hand_selection = ''
    }

    return resolved;
    }
};

class FingerScenarioResponse {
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
    // Serializes a message object of type FingerScenarioResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type FingerScenarioResponse
    let len;
    let data = new FingerScenarioResponse(null);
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
    return 'hand_planner/FingerScenarioResponse';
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
    const resolved = new FingerScenarioResponse(null);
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
  Request: FingerScenarioRequest,
  Response: FingerScenarioResponse,
  md5sum() { return '4b6e9db72604731e0d48def7f31684bb'; },
  datatype() { return 'hand_planner/FingerScenario'; }
};
