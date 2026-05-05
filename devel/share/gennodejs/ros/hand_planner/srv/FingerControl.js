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

class FingerControlRequest {
  constructor(initObj={}) {
    if (initObj === null) {
      // initObj === null is a special case for deserialization where we don't initialize fields
      this.target_positions = null;
      this.control_data = null;
      this.hand_selection = null;
    }
    else {
      if (initObj.hasOwnProperty('target_positions')) {
        this.target_positions = initObj.target_positions
      }
      else {
        this.target_positions = [];
      }
      if (initObj.hasOwnProperty('control_data')) {
        this.control_data = initObj.control_data
      }
      else {
        this.control_data = 0;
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
    // Serializes a message object of type FingerControlRequest
    // Serialize message field [target_positions]
    bufferOffset = _arraySerializer.int64(obj.target_positions, buffer, bufferOffset, null);
    // Serialize message field [control_data]
    bufferOffset = _serializer.int64(obj.control_data, buffer, bufferOffset);
    // Serialize message field [hand_selection]
    bufferOffset = _serializer.string(obj.hand_selection, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type FingerControlRequest
    let len;
    let data = new FingerControlRequest(null);
    // Deserialize message field [target_positions]
    data.target_positions = _arrayDeserializer.int64(buffer, bufferOffset, null)
    // Deserialize message field [control_data]
    data.control_data = _deserializer.int64(buffer, bufferOffset);
    // Deserialize message field [hand_selection]
    data.hand_selection = _deserializer.string(buffer, bufferOffset);
    return data;
  }

  static getMessageSize(object) {
    let length = 0;
    length += 8 * object.target_positions.length;
    length += _getByteLength(object.hand_selection);
    return length + 16;
  }

  static datatype() {
    // Returns string type for a service object
    return 'hand_planner/FingerControlRequest';
  }

  static md5sum() {
    //Returns md5sum for a message object
    return 'ec9a69ed14fe70c14914ae2d0362d132';
  }

  static messageDefinition() {
    // Returns full string definition for message
    return `
    # Request
    int64[] target_positions
    int64 control_data
    string hand_selection  # "right", "left" (default="right")
    
    `;
  }

  static Resolve(msg) {
    // deep-construct a valid message object instance of whatever was passed in
    if (typeof msg !== 'object' || msg === null) {
      msg = {};
    }
    const resolved = new FingerControlRequest(null);
    if (msg.target_positions !== undefined) {
      resolved.target_positions = msg.target_positions;
    }
    else {
      resolved.target_positions = []
    }

    if (msg.control_data !== undefined) {
      resolved.control_data = msg.control_data;
    }
    else {
      resolved.control_data = 0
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

class FingerControlResponse {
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
    // Serializes a message object of type FingerControlResponse
    // Serialize message field [success]
    bufferOffset = _serializer.bool(obj.success, buffer, bufferOffset);
    // Serialize message field [message]
    bufferOffset = _serializer.string(obj.message, buffer, bufferOffset);
    return bufferOffset;
  }

  static deserialize(buffer, bufferOffset=[0]) {
    //deserializes a message object of type FingerControlResponse
    let len;
    let data = new FingerControlResponse(null);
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
    return 'hand_planner/FingerControlResponse';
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
    const resolved = new FingerControlResponse(null);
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
  Request: FingerControlRequest,
  Response: FingerControlResponse,
  md5sum() { return 'e1dcdbbf773a549981224166bddb98f1'; },
  datatype() { return 'hand_planner/FingerControl'; }
};
