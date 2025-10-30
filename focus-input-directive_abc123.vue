<template>
  <div>
    <h1>Vue Focus Input Directive Example</h1>
    <input v-focus type="text" placeholder="This input will be automatically focused" />
    <br><br>
    <input type="text" placeholder="This input will NOT be focused" />
    <br><br>
    <input v-focus-delay="2000" type="text" placeholder="This input will be focused after a 2-second delay" />
  </div>
</template>

<script>
export default {
  name: 'FocusInputExample',
  directives: {
    // 自定义聚焦指令
    focus: {
      mounted(el) {
        el.focus();
      }
    },
    // 带延迟的聚焦指令
    'focus-delay': {
      mounted(el, binding) {
        setTimeout(() => {
          el.focus();
        }, binding.value || 0);
      }
    }
  }
}
</script>

<style scoped>
input {
  padding: 10px;
  margin: 5px;
  border: 2px solid #42b983;
  border-radius: 4px;
}
</style>