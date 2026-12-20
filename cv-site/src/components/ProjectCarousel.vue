<script setup>
import { computed, onMounted, onUnmounted, ref } from 'vue'

const props = defineProps({
  title: { type: String, required: true },
  projects: { type: Array, required: true },
})

const track = ref(null)
const page = ref(0)
const perView = ref(2)

function measure() {
  if (typeof window === 'undefined') return
  perView.value = window.innerWidth < 640 ? 1 : 2
}

const pageCount = computed(() => Math.max(1, Math.ceil(props.projects.length / perView.value)))

function scrollTo(next) {
  const el = track.value
  if (!el) return
  const card = el.querySelector('.card')
  if (!card) return
  const step = card.offsetWidth + 10
  const target = Math.max(0, Math.min(pageCount.value - 1, next))
  page.value = target
  el.scrollTo({ left: target * step * perView.value, behavior: 'smooth' })
}

let observer
onMounted(() => {
  measure()
  window.addEventListener('resize', measure)
  observer = new ResizeObserver(measure)
  if (track.value) observer.observe(track.value)
})

onUnmounted(() => {
  window.removeEventListener('resize', measure)
  observer?.disconnect()
})
</script>

<template>
  <section class="group">
    <div class="head">
      <span class="label">{{ title }}</span>
    </div>

    <div class="viewport">
      <div ref="track" class="track">
        <article v-for="project in projects" :key="project.title + project.url" class="card">
          <div class="thumb">
            <img :src="project.image" :alt="project.title" loading="lazy" decoding="async" />
          </div>
          <div class="copy">
            <h3>{{ project.title }}</h3>
            <p>{{ project.description }}</p>
            <a :href="project.url" target="_blank" rel="noopener noreferrer">
              Click to view
              <svg viewBox="0 0 12 12" aria-hidden="true" width="10" height="10">
                <path d="M3 9L9 3M9 3H4M9 3V8" fill="none" stroke="currentColor" stroke-width="1.3" />
              </svg>
            </a>
          </div>
        </article>
      </div>

      <button
        type="button"
        class="arrow prev"
        aria-label="Previous"
        :disabled="page === 0"
        @click="scrollTo(page - 1)"
      >
        <svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true">
          <path d="M10 3L5 8l5 5" fill="none" stroke="currentColor" stroke-width="1.4" />
        </svg>
      </button>
      <button
        type="button"
        class="arrow next"
        aria-label="Next"
        :disabled="page >= pageCount - 1"
        @click="scrollTo(page + 1)"
      >
        <svg viewBox="0 0 16 16" width="14" height="14" aria-hidden="true">
          <path d="M6 3l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.4" />
        </svg>
      </button>
    </div>
  </section>
</template>

<style scoped>
.group {
  display: flex;
  flex-direction: column;
  gap: var(--cv-label-gap);
}

.head {
  display: flex;
}

.label {
  display: inline-flex;
  padding: 4px 8px;
  border: 0.8px solid var(--cv-border);
  border-radius: var(--cv-radius);
  font-family: var(--font-display);
  font-size: 14px;
  font-weight: 500;
  line-height: 16.8px;
  letter-spacing: 0.28px;
  text-transform: uppercase;
  color: var(--cv-text);
  white-space: nowrap;
}

.viewport {
  position: relative;
}

/* Measured: 230px cards, 10px gap, 8px radius, #222 surface, image 218x146. */
.track {
  display: flex;
  gap: 10px;
  overflow-x: auto;
  scroll-snap-type: x mandatory;
  scrollbar-width: none;
  -ms-overflow-style: none;
}

.track::-webkit-scrollbar {
  display: none;
}

.card {
  flex: 0 0 230px;
  height: 290px;
  scroll-snap-align: start;
  background: var(--cv-card);
  border-radius: var(--cv-radius);
  padding: 6px 6px 0;
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

.thumb {
  border-radius: var(--cv-radius);
  overflow: hidden;
  aspect-ratio: 218 / 146;
  background: #1a1a1a;
}

.thumb img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.copy {
  padding: 12px 6px 14px;
  display: flex;
  flex-direction: column;
  gap: 6px;
  flex: 1;
  min-height: 0;
}

.copy h3 {
  margin: 0;
  font-family: var(--font-display);
  font-size: 16px;
  font-weight: 500;
  line-height: 19.2px;
  color: var(--cv-text);
}

.copy p {
  margin: 0;
  flex: 1;
  min-height: 0;
  font-family: var(--font-body);
  font-size: 12px;
  line-height: 17px;
  color: var(--cv-body);
  display: -webkit-box;
  -webkit-line-clamp: 4;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.copy a {
  display: inline-flex;
  align-items: center;
  gap: 4px;
  font-family: var(--font-body);
  font-size: 13px;
  color: var(--cv-dim);
  width: fit-content;
}

.copy a:hover {
  color: var(--cv-text);
}

/* Measured: 34px circular arrows, rgba(0,0,0,0.24), vertically centered on the image. */
.arrow {
  position: absolute;
  top: 0;
  width: 34px;
  height: 34px;
  margin-top: 56px;
  display: grid;
  place-items: center;
  border: none;
  border-radius: 44px;
  background: rgba(0, 0, 0, 0.24);
  color: #fff;
  cursor: pointer;
  backdrop-filter: blur(6px);
  transition: background 0.15s ease, opacity 0.15s ease;
}

.arrow:hover:not(:disabled) {
  background: rgba(0, 0, 0, 0.45);
}

.arrow:disabled {
  opacity: 0;
  pointer-events: none;
}

.prev {
  left: 10px;
}

.next {
  right: 10px;
}

@media (max-width: 639px) {
  .card {
    flex: 0 0 100%;
    height: auto;
  }

  .arrow {
    display: none;
  }
}
</style>