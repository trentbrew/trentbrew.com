<script setup>
defineProps({
  skills: { type: Array, required: true },
})
</script>

<template>
  <ul class="skills">
    <li v-for="skill in skills" :key="skill">{{ skill }}</li>
  </ul>
</template>

<style scoped>
/* Measured: chips are text-only, 16px Geist, 0.32px tracking, gap ~22px horizontal. */
.skills {
  display: flex;
  flex-wrap: wrap;
  gap: 12px 22px;
  margin: 0;
  padding: 0;
  list-style: none;
}

.skills li {
  font-family: var(--font-chip);
  font-size: 16px;
  font-weight: 400;
  line-height: 22.4px;
  letter-spacing: 0.32px;
  color: rgba(255, 255, 255, 0.84);
}

@media (max-width: 520px) {
  .skills {
    gap: 10px 18px;
  }

  .skills li {
    font-size: 15px;
  }
}
</style>