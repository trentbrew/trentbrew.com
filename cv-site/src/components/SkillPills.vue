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
.skills {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin: 0;
  padding: 0;
  list-style: none;
}

/* Neutral badge: subtle surface, hairline border, no accent color. */
.skills li {
  display: inline-flex;
  align-items: center;
  padding: 6px 12px;
  border-radius: 8px;
  background: var(--cv-card);
  border: 1px solid rgba(255, 255, 255, 0.06);
  font-family: var(--font-chip);
  font-size: 14px;
  font-weight: 400;
  line-height: 20px;
  letter-spacing: 0.2px;
  color: rgba(255, 255, 255, 0.84);
  transition: background 0.15s ease, border-color 0.15s ease;
}

.skills li:hover {
  background: #2a2a2a;
  border-color: rgba(255, 255, 255, 0.12);
}

@media (max-width: 520px) {
  .skills {
    gap: 6px;
  }

  .skills li {
    font-size: 13px;
    padding: 5px 10px;
  }
}
</style>