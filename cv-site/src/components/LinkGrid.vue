<script setup>
defineProps({
  links: { type: Array, required: true },
})
</script>

<template>
  <div class="link-grid">
    <a
      v-for="link in links"
      :key="link.url"
      :href="link.url"
      class="link-card"
      target="_blank"
      rel="noopener noreferrer"
    >
      {{ link.label }}
    </a>
  </div>
</template>

<style scoped>
.link-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 12px;
}

@media (min-width: 640px) {
  .link-grid {
    grid-template-columns: repeat(3, minmax(0, 1fr));
  }
}

.link-card {
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 56px;
  padding: 14px 16px;
  border-radius: var(--cv-radius);
  background: var(--cv-surface);
  border: 1px solid var(--cv-border);
  text-decoration: none;
  font-weight: 500;
  transition: border-color 0.15s ease, background 0.15s ease;
}

.link-card:hover {
  background: var(--cv-surface-2);
  border-color: rgba(149, 208, 152, 0.35);
}
</style>