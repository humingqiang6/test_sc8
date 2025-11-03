<?php

class MagicClass {
    private $properties = [];
    
    // Magic method to get property value
    public function __get($name) {
        if (array_key_exists($name, $this->properties)) {
            return $this->properties[$name];
        }
        
        $trace = debug_backtrace();
        trigger_error(
            'Undefined property via __get(): ' . $name .
            ' in ' . $trace[0]['file'] .
            ' on line ' . $trace[0]['line'],
            E_USER_NOTICE
        );
        return null;
    }
    
    // Magic method to set property value
    public function __set($name, $value) {
        $this->properties[$name] = $value;
    }
    
    // Magic method to check if property is set
    public function __isset($name) {
        return isset($this->properties[$name]);
    }
    
    // Magic method to unset property
    public function __unset($name) {
        unset($this->properties[$name]);
    }
    
    // Magic method for calling undefined methods
    public function __call($name, $arguments) {
        echo "Calling object method '$name' with arguments: " . implode(', ', $arguments) . "\n";
    }
    
    // Magic method for static calls to undefined methods
    public static function __callStatic($name, $arguments) {
        echo "Calling static method '$name' with arguments: " . implode(', ', $arguments) . "\n";
    }
    
    // Magic method for string representation
    public function __toString() {
        return "This is an instance of MagicClass with properties: " . 
               json_encode($this->properties);
    }
    
    // Magic method called during serialization
    public function __sleep() {
        return array_keys($this->properties);
    }
    
    // Magic method called after unserialization
    public function __wakeup() {
        // Reinitialize any resources if needed
        if (!isset($this->properties)) {
            $this->properties = [];
        }
    }
    
    // Magic method called when object is cloned
    public function __clone() {
        // Perform a deep copy of properties if needed
        $this->properties = unserialize(serialize($this->properties));
    }
    
    // Magic method called when object is being destroyed
    public function __destruct() {
        // Cleanup operations if needed
    }
}

// Example usage:
$obj = new MagicClass();

// Using __set
$obj->dynamicProperty = "Hello World";

// Using __get
echo $obj->dynamicProperty . "\n";

// Using __call
$obj->someUndefinedMethod("arg1", "arg2");

// Using __toString
echo $obj . "\n";

// Using __isset
var_dump(isset($obj->dynamicProperty));

// Using __unset
unset($obj->dynamicProperty);
var_dump(isset($obj->dynamicProperty));