<script setup>
defineProps({
  skills: { type: Array, required: true },
})
</script>

<template>
  <ul class="skills">
    <li v-for="skill in skills" :key="skill" class="skill">{{ skill }}</li>
  </ul>
</template>

<style scoped>
.skills {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  list-style: none;
  margin: 0;
  padding: 0;
}

.skill {
  padding: 10px 16px;
  border-radius: 999px;
  background: var(--cv-surface);
  border: 1px solid var(--cv-border);
  font-size: 0.9375rem;
  color: var(--cv-text);
}
</style>