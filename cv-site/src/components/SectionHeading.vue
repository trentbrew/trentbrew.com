<script setup>
defineProps({
  title: { type: String, required: true },
})
</script>

<template>
  <div class="label-row">
    <span class="label">{{ title }}</span>
  </div>
</template>

<style scoped>
/* Measured: 4px 8px padding, 8px radius, 0.8px border at 18% white. */
.label-row {
  display: inline-flex;
  align-items: center;
  padding: 4px 8px;
  border: 0.8px solid var(--cv-border);
  border-radius: var(--cv-radius);
  align-self: flex-start;
}

.label {
  font-family: var(--font-display);
  font-size: 14px;
  font-weight: 500;
  line-height: 16.8px;
  letter-spacing: 0.28px;
  text-transform: uppercase;
  color: var(--cv-text);
  white-space: nowrap;
}
</style>