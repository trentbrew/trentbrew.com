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
        class="row"
        :aria-expanded="openIndex === index"
        @click="toggle(index)"
      >
        <img v-if="job.logo" class="logo" :src="job.logo" :alt="`${job.company} logo`" width="48" height="48" />
        <span class="text">
          <span class="company">{{ job.company }}</span>
          <span class="role">{{ job.role }}</span>
        </span>
        <span class="dates">{{ job.dates }}</span>
        <span class="chevron" :class="{ open: openIndex === index }" aria-hidden="true" />
      </button>
      <div v-if="openIndex === index && job.details?.length" class="body">
        <ul>
          <li v-for="(line, i) in job.details" :key="i">{{ line }}</li>
        </ul>
      </div>
    </li>
  </ul>
</template>

<style scoped>
/* Measured: 570px rows, 69px tall, 48px logo, 8px radius on the logo. */
.experience {
  margin: 0;
  padding: 0;
  list-style: none;
}

.job + .job {
  border-top: 1px solid rgba(255, 255, 255, 0.08);
}

.row {
  display: flex;
  align-items: center;
  gap: 16px;
  width: 100%;
  padding: 10px 0;
  background: none;
  border: none;
  color: inherit;
  text-align: left;
  cursor: pointer;
}

.logo {
  width: 48px;
  height: 48px;
  border-radius: 8px;
  object-fit: cover;
  flex-shrink: 0;
}

.text {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 2px;
  min-width: 0;
}

.company {
  font-family: var(--font-display);
  font-size: 16px;
  font-weight: 500;
  line-height: 19.2px;
  color: var(--cv-text);
}

.role {
  font-family: var(--font-body);
  font-size: 12px;
  line-height: 16px;
  color: var(--cv-dim);
}

.dates {
  font-family: var(--font-body);
  font-size: 12px;
  line-height: 12px;
  color: var(--cv-dim);
  white-space: nowrap;
}

.chevron {
  width: 6px;
  height: 6px;
  border-right: 1.2px solid var(--cv-dim);
  border-bottom: 1.2px solid var(--cv-dim);
  transform: rotate(45deg) translateY(-1px);
  transition: transform 0.2s ease;
  flex-shrink: 0;
}

.chevron.open {
  transform: rotate(-135deg) translateY(-2px);
}

.body {
  padding: 0 0 16px 64px;
}

.body ul {
  margin: 0;
  padding-left: 18px;
  font-family: var(--font-body);
  font-size: 14px;
  line-height: 22px;
  color: var(--cv-body);
}

.body li + li {
  margin-top: 6px;
}

@media (max-width: 520px) {
  .row {
    flex-wrap: wrap;
    gap: 10px;
  }

  .dates {
    width: 100%;
    padding-left: 64px;
  }

  .body {
    padding-left: 0;
  }
}
</style>