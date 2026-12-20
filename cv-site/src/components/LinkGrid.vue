<script setup>
defineProps({
  links: { type: Array, required: true },
})
</script>

<template>
  <div class="grid">
    <a
      v-for="link in links"
      :key="link.url"
      :href="link.url"
      target="_blank"
      rel="noopener noreferrer"
      class="item"
    >
      {{ link.label }}
    </a>
  </div>
</template>

<style scoped>
/* Measured: 2 columns, 10px row gap, 50px tall, #222, 8px radius, 12px side padding. */
.grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 10px;
}

.item {
  display: flex;
  align-items: center;
  min-height: 50px;
  padding: 12px;
  background: var(--cv-card);
  border-radius: var(--cv-radius);
  font-family: var(--font-body);
  font-size: 14px;
  color: var(--cv-text);
  transition: background 0.15s ease;
}

.item:hover {
  background: #2c2c2c;
}
</style>