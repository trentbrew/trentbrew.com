<script setup>
import { ref } from 'vue'

defineProps({
  items: { type: Array, required: true },
})

const openIndex = ref(null)

function toggle(index) {
  openIndex.value = openIndex.value === index ? null : index
}
</script>

<template>
  <ul class="experience">
    <li v-for="(job, index) in items" :key="job.company" class="job">
      <button
        type="button"
        class="job-head"
        :aria-expanded="openIndex === index"
        @click="toggle(index)"
      >
        <div class="job-meta">
          <h3 class="company">{{ job.company }}</h3>
          <p class="role">{{ job.role }}</p>
        </div>
        <p class="dates">{{ job.dates }}</p>
        <span class="chevron" :class="{ open: openIndex === index }" aria-hidden="true" />
      </button>
      <div v-if="openIndex === index && job.details?.length" class="job-body">
        <ul>
          <li v-for="(line, i) in job.details" :key="i">{{ line }}</li>
        </ul>
      </div>
    </li>
  </ul>
</template>

<style scoped>
.experience {
  list-style: none;
  margin: 0;
  padding: 0;
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.job {
  border-radius: var(--cv-radius);
  background: var(--cv-surface);
  border: 1px solid var(--cv-border);
  overflow: hidden;
}

.job-head {
  width: 100%;
  display: grid;
  grid-template-columns: 1fr auto auto;
  gap: 12px 16px;
  align-items: center;
  padding: 18px 20px;
  background: transparent;
  border: none;
  color: inherit;
  text-align: left;
  cursor: pointer;
  transition: background 0.15s ease;
}

.job-head:hover {
  background: var(--cv-surface-2);
}

.job-meta {
  min-width: 0;
}

.company {
  margin: 0;
  font-size: 1.125rem;
  font-weight: 600;
}

.role {
  margin: 4px 0 0;
  color: var(--cv-muted);
  font-size: 0.9375rem;
}

.dates {
  margin: 0;
  font-size: 0.875rem;
  color: var(--cv-muted);
  white-space: nowrap;
}

.chevron {
  width: 10px;
  height: 10px;
  border-right: 2px solid var(--cv-muted);
  border-bottom: 2px solid var(--cv-muted);
  transform: rotate(45deg);
  transition: transform 0.2s ease;
  margin-right: 4px;
}

.chevron.open {
  transform: rotate(-135deg) translateY(3px);
}

.job-body {
  padding: 0 20px 18px;
  border-top: 1px solid var(--cv-border);
}

.job-body ul {
  margin: 14px 0 0;
  padding-left: 1.1rem;
  color: var(--cv-muted);
  font-size: 0.9375rem;
}

.job-body li + li {
  margin-top: 8px;
}

@media (max-width: 640px) {
  .job-head {
    grid-template-columns: 1fr auto;
    grid-template-rows: auto auto;
  }

  .dates {
    grid-column: 1;
    white-space: normal;
  }

  .chevron {
    grid-row: 1 / span 2;
    grid-column: 2;
    align-self: center;
  }
}
</style>