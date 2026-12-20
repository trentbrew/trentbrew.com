<script setup>
defineProps({
  title: { type: String, required: true },
})
</script>

<template>
  <h2 class="section-heading">{{ title }}</h2>
</template>

<style scoped>
.section-heading {
  margin: 0 0 20px;
  font-size: 0.75rem;
  font-weight: 600;
  letter-spacing: 0.12em;
  text-transform: uppercase;
  color: var(--cv-muted);
}
</style>