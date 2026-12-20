<script setup>
import { computed } from 'vue'

const props = defineProps({
  logos: { type: Array, required: true },
})

const track = computed(() => [...props.logos, ...props.logos])
</script>

<template>
  <div class="marquee-wrap" aria-hidden="false">
    <div class="marquee">
      <div class="track">
        <div v-for="(src, index) in track" :key="`${src}-${index}`" class="logo-cell">
          <img :src="src" alt="" loading="lazy" decoding="async" />
        </div>
      </div>
    </div>
  </div>
</template>

<style scoped>
.marquee-wrap {
  overflow: hidden;
  mask-image: linear-gradient(90deg, transparent, #000 8%, #000 92%, transparent);
}

.marquee {
  width: 100%;
}

.track {
  display: flex;
  gap: 20px;
  width: max-content;
  animation: scroll 45s linear infinite;
  padding: 8px 0 16px;
}

.track:hover {
  animation-play-state: paused;
}

.logo-cell {
  flex-shrink: 0;
  width: 72px;
  height: 72px;
  border-radius: 16px;
  background: var(--cv-surface);
  border: 1px solid var(--cv-border);
  display: grid;
  place-items: center;
  padding: 12px;
}

.logo-cell img {
  width: 100%;
  height: 100%;
  object-fit: contain;
}

@keyframes scroll {
  from {
    transform: translateX(0);
  }
  to {
    transform: translateX(-50%);
  }
}

@media (prefers-reduced-motion: reduce) {
  .track {
    animation: none;
    flex-wrap: wrap;
    width: 100%;
    justify-content: center;
  }
}
</style>