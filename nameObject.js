const nameObject = {
  _name: '',

  getName() {
    return this._name;
  },

  setName(name) {
    this._name = name;
  }
};

// Export the object for use in other files
module.exports = nameObject;