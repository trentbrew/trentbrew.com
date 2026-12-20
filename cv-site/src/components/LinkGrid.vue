<script setup>
defineProps({
  links: { type: Array, required: true },
})

/* 24px viewBox, 1.5 stroke, matching the Framer icon set. */
const ICONS = {
  calendar: `
    <rect x="3.75" y="5.25" width="16.5" height="15" rx="2.25" />
    <path d="M3.75 9.75h16.5M8.25 3v3M15.75 3v3" />
  `,
  github: `
    <path d="M9 19c-4.3 1.4-4.3-2.5-6-3m12 5v-3.5c0-1 .1-1.4-.5-2 2.8-.3 4.5-1.4 4.5-5a4.6 4.6 0 0 0-1.3-3.2 4.2 4.2 0 0 0-.1-3.2s-1.1-.3-3.5 1.3a12 12 0 0 0-6.2 0C6.2 1.8 5.1 2.1 5.1 2.1a4.2 4.2 0 0 0-.1 3.2A4.6 4.6 0 0 0 3.7 8.5c0 3.6 1.7 4.7 4.5 5-.6.6-.6 1.2-.5 2V20" />
  `,
  twitter: `
    <path d="M20.3 4.3a8 8 0 0 1-2.3.7 4 4 0 0 0 1.8-2.3 8 8 0 0 1-2.6 1A4 4 0 0 0 10.5 8a11.4 11.4 0 0 1-8.3-4.2 4 4 0 0 0 1.3 5.4 4 4 0 0 1-1.9-.5v.1a4 4 0 0 0 3.3 4 4 4 0 0 1-1.9.1 4 4 0 0 0 3.8 2.8 8.1 8.1 0 0 1-6 1.7 11.4 11.4 0 0 0 6.2 1.8c7.5 0 11.6-6.2 11.6-11.6v-.5a8.2 8.2 0 0 0 2-2.1Z" />
  `,
  instagram: `
    <rect x="3" y="3" width="18" height="18" rx="4.5" />
    <circle cx="12" cy="12" r="3.75" />
    <circle cx="17.25" cy="6.75" r="1" fill="currentColor" stroke="none" />
  `,
  linkedin: `
    <rect x="3" y="3" width="18" height="18" rx="2.25" />
    <path d="M7.5 10.5V17M7.5 7.1v.1M11.25 17v-3.75a2.25 2.25 0 0 1 4.5 0V17" />
  `,
  blog: `
    <path d="M18 8.25V18.75a2.25 2.25 0 0 1-2.25 2.25H5.25A2.25 2.25 0 0 1 3 18.75V6.75A2.25 2.25 0 0 1 5.25 4.5H12" />
    <path d="M15 3l6 6-6 6-3.75.75.75-3.75L18 6" />
  `,
}

const iconFor = (label) => {
  const key = label.toLowerCase()
  if (key.includes('book')) return ICONS.calendar
  if (key.includes('github')) return ICONS.github
  if (key.includes('twix')) return ICONS.twitter
  if (key.includes('instagram')) return ICONS.instagram
  if (key.includes('linkedin')) return ICONS.linkedin
  return ICONS.blog
}
</script>

<template>
  <div class="grid">
    <a
      v-for="link in links"
      :key="link.url"
      :href="link.url"
      target="_blank"
      rel="noopener noreferrer"
      class="item"
    >
      <svg
        class="icon"
        viewBox="0 0 24 24"
        fill="none"
        stroke="currentColor"
        stroke-width="1.5"
        stroke-linecap="round"
        stroke-linejoin="round"
        aria-hidden="true"
        v-html="iconFor(link.label)"
      />
      <span class="label">{{ link.label }}</span>
    </a>
  </div>
</template>

<style scoped>
/* Measured: 2 columns, 10px gap, 50px tall, icon left / label right. */
.grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 10px;
}

.item {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  min-height: 50px;
  padding: 12px;
  background: var(--cv-card);
  border-radius: var(--cv-radius);
  font-family: var(--font-body);
  font-size: 14px;
  color: var(--cv-text);
  transition: background 0.15s ease;
}

.item:hover {
  background: #2c2c2c;
}

.item:hover .icon {
  color: rgba(255, 255, 255, 0.9);
  transform: scale(1.06);
}

.icon {
  width: 24px;
  height: 24px;
  flex-shrink: 0;
  color: rgba(255, 255, 255, 0.5);
  transition: color 0.15s ease, transform 0.15s ease;
}

.label {
  flex: 1;
  text-align: right;
}

@media (max-width: 420px) {
  .item {
    font-size: 13px;
    padding: 10px;
  }

  .icon {
    width: 20px;
    height: 20px;
  }
}
</style>