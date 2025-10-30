<template>
  <div>
    <h2>Vue自定义聚焦指令示例</h2>
    <input v-focus type="text" placeholder="这个输入框会自动获得焦点" />
    <br><br>
    <input type="text" placeholder="这个输入框没有自动聚焦" />
    <br><br>
    <input v-focus-on-demand type="text" placeholder="点击按钮使此输入框获得焦点" />
    <button @click="focusInput">聚焦输入框</button>
  </div>
</template>

<script>
export default {
  name: 'FocusDirectiveExample',
  data() {
    return {
      focusTrigger: false
    }
  },
  methods: {
    focusInput() {
      this.focusTrigger = !this.focusTrigger
    }
  },
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus()
      }
    },
    // 条件聚焦指令
    'focus-on-demand': {
      updated(el, binding) {
        if (binding.value) {
          el.focus()
          // 重置值以避免重复聚焦
          binding.instance.focusTrigger = false
        }
      }
    }
  }
}
</script>

<style scoped>
div {
  padding: 20px;
  font-family: Arial, sans-serif;
}

input {
  padding: 8px;
  margin: 10px 0;
  border: 1px solid #ccc;
  border-radius: 4px;
}

button {
  padding: 8px 12px;
  background-color: #007bff;
  color: white;
  border: none;
  border-radius: 4px;
  cursor: pointer;
  margin-left: 10px;
}

button:hover {
  background-color: #0056b3;
}
</style>