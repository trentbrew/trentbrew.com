<script setup>
import { computed } from 'vue'

const props = defineProps({
  logos: { type: Array, required: true },
})

const track = computed(() => [...props.logos, ...props.logos])
</script>

<template>
  <div class="marquee">
    <div class="track">
      <img
        v-for="(src, index) in track"
        :key="`${src}-${index}`"
        :src="src"
        alt=""
        width="40"
        height="40"
        loading="lazy"
        decoding="async"
      />
    </div>
  </div>
</template>

<style scoped>
/* Measured: 40px icons in a single scrolling row. */
.marquee {
  overflow: hidden;
  mask-image: linear-gradient(90deg, transparent, #000 6%, #000 94%, transparent);
}

.track {
  display: flex;
  align-items: center;
  gap: 28px;
  width: max-content;
  animation: slide 40s linear infinite;
}

.track:hover {
  animation-play-state: paused;
}

.track img {
  width: 40px;
  height: 40px;
  object-fit: contain;
  flex-shrink: 0;
}

@keyframes slide {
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
    gap: 20px;
  }
}
</style>