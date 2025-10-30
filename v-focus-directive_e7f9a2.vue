<template>
  <div class="container">
    <h1>Advanced Vue Focus Directive Example</h1>
    
    <!-- 基础聚焦指令 -->
    <div class="input-group">
      <label>Auto-focused input:</label>
      <input v-focus type="text" placeholder="Automatically focused on mount" />
    </div>
    
    <!-- 带条件的聚焦指令 -->
    <div class="input-group">
      <label>Conditionally focused input:</label>
      <input v-focus="shouldFocus" type="text" placeholder="Focused based on condition" />
      <button @click="toggleFocus">Toggle Focus Condition</button>
    </div>
    
    <!-- 带延迟的聚焦指令 -->
    <div class="input-group">
      <label>Delayed focused input:</label>
      <input v-focus="{ delay: 1500, select: true }" type="text" value="Will be selected after 1.5s" />
    </div>
    
    <!-- 可以禁用的聚焦指令 -->
    <div class="input-group">
      <label>Focus enabled input:</label>
      <input v-focus="{ enabled: focusEnabled, delay: 500 }" type="text" placeholder="Focus enabled/disabled dynamically" />
      <button @click="toggleFocusEnabled">Toggle Focus Enabled</button>
    </div>
  </div>
</template>

<script>
export default {
  name: 'AdvancedFocusDirective',
  data() {
    return {
      shouldFocus: true,
      focusEnabled: true
    }
  },
  methods: {
    toggleFocus() {
      this.shouldFocus = !this.shouldFocus;
      if (this.shouldFocus) {
        console.log('Focus condition enabled');
      } else {
        console.log('Focus condition disabled');
      }
    },
    toggleFocusEnabled() {
      this.focusEnabled = !this.focusEnabled;
      console.log(`Focus enabled status: ${this.focusEnabled}`);
    }
  },
  directives: {
    focus: {
      mounted(el, binding) {
        // 检查是否启用了聚焦
        const options = binding.value || {};
        const enabled = options.enabled !== undefined ? options.enabled : true;
        
        if (!enabled) return;
        
        // 处理延迟
        const delay = options.delay || 0;
        
        setTimeout(() => {
          // 确保元素仍然存在于DOM中
          if (document.contains(el)) {
            el.focus();
            
            // 如果需要，可以选择文本
            if (options.select && typeof el.select === 'function') {
              el.select();
            }
          }
        }, delay);
      },
      updated(el, binding) {
        // 当绑定值更新时重新处理聚焦
        const options = binding.value || {};
        const enabled = options.enabled !== undefined ? options.enabled : true;
        
        if (!enabled) return;
        
        const delay = options.delay || 0;
        
        setTimeout(() => {
          if (document.contains(el)) {
            el.focus();
            
            if (options.select && typeof el.select === 'function') {
              el.select();
            }
          }
        }, delay);
      }
    }
  }
}
</script>

<style scoped>
.container {
  max-width: 600px;
  margin: 0 auto;
  padding: 20px;
  font-family: Arial, sans-serif;
}

.input-group {
  margin-bottom: 20px;
}

.input-group label {
  display: block;
  margin-bottom: 5px;
  font-weight: bold;
}

.input-group input {
  width: 100%;
  padding: 10px;
  border: 2px solid #ccc;
  border-radius: 4px;
  font-size: 16px;
}

.input-group input:focus {
  border-color: #42b983;
  outline: none;
  box-shadow: 0 0 5px rgba(66, 185, 131, 0.5);
}

.input-group button {
  margin-top: 5px;
  padding: 8px 15px;
  background-color: #42b983;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}

.input-group button:hover {
  background-color: #359c6d;
}
</style>