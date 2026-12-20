<script setup>
import { computed, onMounted, onUnmounted, ref, watch } from 'vue'

const props = defineProps({
  title: { type: String, required: true },
  projects: { type: Array, required: true },
})

const scroller = ref(null)
const page = ref(0)

const perPage = ref(3)

function updatePerPage() {
  if (typeof window === 'undefined') return
  perPage.value = window.innerWidth < 720 ? 1 : window.innerWidth < 1024 ? 2 : 3
}

const pageCount = computed(() => Math.max(1, Math.ceil(props.projects.length / perPage.value)))

watch(perPage, () => {
  page.value = Math.min(page.value, pageCount.value - 1)
})

function scrollToPage(next) {
  const el = scroller.value
  if (!el) return
  const card = el.querySelector('.card')
  const gap = 16
  const width = card ? card.offsetWidth + gap : el.clientWidth
  const maxPage = pageCount.value - 1
  page.value = Math.max(0, Math.min(maxPage, next))
  el.scrollTo({ left: page.value * width * perPage.value, behavior: 'smooth' })
}

function onPrev() {
  scrollToPage(page.value - 1)
}

function onNext() {
  scrollToPage(page.value + 1)
}

let ro
onMounted(() => {
  updatePerPage()
  window.addEventListener('resize', updatePerPage)
  ro = new ResizeObserver(updatePerPage)
  if (scroller.value) ro.observe(scroller.value)
})

onUnmounted(() => {
  window.removeEventListener('resize', updatePerPage)
  ro?.disconnect()
})
</script>

<template>
  <section class="carousel-section">
    <div class="carousel-head">
      <h2 class="section-heading">{{ title }}</h2>
      <div class="nav" role="group" aria-label="Carousel pagination controls">
        <button type="button" class="nav-btn" :disabled="page === 0" aria-label="Previous" @click="onPrev">
          ‹
        </button>
        <button
          type="button"
          class="nav-btn"
          :disabled="page >= pageCount - 1"
          aria-label="Next"
          @click="onNext"
        >
          ›
        </button>
      </div>
    </div>

    <div ref="scroller" class="scroller">
      <article v-for="project in projects" :key="project.title + project.url" class="card">
        <div class="thumb-wrap">
          <img :src="project.image" :alt="`${project.title} preview`" loading="lazy" decoding="async" />
        </div>
        <div class="card-copy">
          <h3>{{ project.title }}</h3>
          <p>{{ project.description }}</p>
          <a :href="project.url" target="_blank" rel="noopener noreferrer" class="cta">Click to view</a>
        </div>
      </article>
    </div>
  </section>
</template>

<style scoped>
.carousel-section {
  margin-top: 48px;
}

.carousel-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  margin-bottom: 16px;
}

.section-heading {
  margin: 0;
  font-size: 0.75rem;
  font-weight: 600;
  letter-spacing: 0.12em;
  text-transform: uppercase;
  color: var(--cv-muted);
}

.nav {
  display: flex;
  gap: 8px;
}

.nav-btn {
  width: 36px;
  height: 36px;
  border-radius: 999px;
  border: 1px solid var(--cv-border);
  background: var(--cv-surface);
  color: var(--cv-text);
  font-size: 1.25rem;
  line-height: 1;
  cursor: pointer;
}

.nav-btn:disabled {
  opacity: 0.35;
  cursor: not-allowed;
}

.scroller {
  display: flex;
  gap: 16px;
  overflow-x: auto;
  scroll-snap-type: x mandatory;
  scroll-padding: 4px;
  padding-bottom: 8px;
  scrollbar-width: thin;
}

.card {
  flex: 0 0 calc((100% - 32px) / 3);
  min-width: 280px;
  scroll-snap-align: start;
  border-radius: var(--cv-radius);
  background: var(--cv-surface);
  border: 1px solid var(--cv-border);
  overflow: hidden;
  display: flex;
  flex-direction: column;
}

.thumb-wrap {
  aspect-ratio: 16 / 9;
  background: #111;
  overflow: hidden;
}

.thumb-wrap img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.card-copy {
  padding: 16px 18px 20px;
  display: flex;
  flex-direction: column;
  flex: 1;
  gap: 8px;
}

.card-copy h3 {
  margin: 0;
  font-size: 1.05rem;
  font-weight: 600;
}

.card-copy p {
  margin: 0;
  color: var(--cv-muted);
  font-size: 0.9rem;
  flex: 1;
}

.cta {
  font-size: 0.875rem;
  font-weight: 500;
  color: var(--cv-accent);
  text-decoration: none;
}

.cta:hover {
  text-decoration: underline;
}

@media (max-width: 1023px) {
  .card {
    flex: 0 0 calc((100% - 16px) / 2);
  }
}

@media (max-width: 719px) {
  .card {
    flex: 0 0 100%;
    min-width: 0;
  }
}
</style>