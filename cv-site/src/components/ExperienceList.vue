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
    <li
      v-for="(job, index) in items"
      :key="job.company"
      class="job"
      :class="{ open: openIndex === index }"
    >
      <button
        type="button"
        class="row"
        :aria-expanded="openIndex === index"
        :aria-controls="`job-body-${index}`"
        @click="toggle(index)"
      >
        <img
          v-if="job.logo"
          class="logo"
          :src="job.logo"
          :alt="`${job.company} logo`"
          width="48"
          height="48"
        />
        <span class="text">
          <span class="company">{{ job.company }}</span>
          <span class="role">{{ job.role }}</span>
        </span>
        <span class="dates">{{ job.dates }}</span>
        <span class="chevron" :class="{ open: openIndex === index }" aria-hidden="true" />
      </button>

      <div
        :id="`job-body-${index}`"
        class="body"
        :class="{ open: openIndex === index }"
        :aria-hidden="openIndex !== index"
      >
        <div class="body-inner">
          <ul v-if="job.details?.length">
            <li v-for="(line, i) in job.details" :key="i">{{ line }}</li>
          </ul>
        </div>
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

.row:hover .company {
  color: #fff;
}

.row:focus-visible {
  outline: 2px solid rgba(255, 255, 255, 0.35);
  outline-offset: 2px;
  border-radius: 6px;
}

.logo {
  width: 48px;
  height: 48px;
  border-radius: 8px;
  object-fit: cover;
  flex-shrink: 0;
  transition: transform 0.25s cubic-bezier(0.4, 0, 0.2, 1);
}

.job.open .logo {
  transform: scale(1.06);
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
  transition: color 0.15s ease;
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
  transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1), border-color 0.2s ease;
  flex-shrink: 0;
}

.chevron.open {
  transform: rotate(-135deg) translateY(-2px);
  border-color: var(--cv-text);
}

/*
  Animated with grid-template-rows so height transitions without
  measuring scrollHeight in JS. 0fr -> 1fr is the modern idiom.
  visibility keeps collapsed content out of the a11y tree.
*/
.body {
  display: grid;
  grid-template-rows: 0fr;
  opacity: 0;
  visibility: hidden;
  transition:
    grid-template-rows 0.34s cubic-bezier(0.4, 0, 0.2, 1),
    opacity 0.26s ease,
    visibility 0s linear 0.34s;
}

.body.open {
  grid-template-rows: 1fr;
  opacity: 1;
  visibility: visible;
  transition:
    grid-template-rows 0.34s cubic-bezier(0.4, 0, 0.2, 1),
    opacity 0.26s ease,
    visibility 0s linear 0s;
}

.body-inner {
  overflow: hidden;
  min-height: 0;
}

.body-inner ul {
  margin: 0;
  padding: 2px 0 16px 64px;
  font-family: var(--font-body);
  font-size: 14px;
  line-height: 22px;
  color: var(--cv-body);
  list-style: none;
}

.body-inner li {
  position: relative;
  transform: translateY(-4px);
  transition: transform 0.34s cubic-bezier(0.4, 0, 0.2, 1);
}

.body.open .body-inner li {
  transform: translateY(0);
}

.body-inner li::before {
  content: '';
  position: absolute;
  left: -14px;
  top: 9px;
  width: 4px;
  height: 4px;
  border-radius: 50%;
  background: rgba(255, 255, 255, 0.35);
}

.body-inner li + li {
  margin-top: 6px;
}

@media (prefers-reduced-motion: reduce) {
  .body,
  .body-inner li,
  .chevron,
  .logo {
    transition-duration: 0.01ms;
  }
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

  .body-inner ul {
    padding-left: 0;
  }

  .body-inner li::before {
    display: none;
  }
}
</style>