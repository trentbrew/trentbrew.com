<script setup>
import SectionHeading from './components/SectionHeading.vue'
import SkillPills from './components/SkillPills.vue'
import ExperienceList from './components/ExperienceList.vue'
import TechMarquee from './components/TechMarquee.vue'
import ProjectCarousel from './components/ProjectCarousel.vue'
import LinkGrid from './components/LinkGrid.vue'
import {
  profile,
  skills,
  experience,
  techLogos,
  projectGroups,
  links,
} from './data/cv.js'
</script>

<template>
  <div class="page">
    <header class="hero">
      <img
        v-if="profile.avatar"
        class="avatar"
        :src="profile.avatar"
        :alt="profile.name"
        width="100"
        height="100"
      />
      <div class="hero-text">
        <h1>{{ profile.name }}</h1>
        <p class="tagline">{{ profile.tagline }}</p>
      </div>
    </header>

    <section class="block">
      <SectionHeading title="About" />
      <p class="about">{{ profile.about }}</p>
    </section>

    <section class="block">
      <SectionHeading title="Core Skills" />
      <SkillPills :skills="skills" />
    </section>

    <section class="block">
      <SectionHeading title="Experience" />
      <ExperienceList :items="experience" />
    </section>

    <section class="block">
      <SectionHeading title="tech-stack" />
      <TechMarquee :logos="techLogos" />
    </section>

    <ProjectCarousel
      v-for="group in projectGroups"
      :key="group.id"
      :title="group.title"
      :projects="group.projects"
    />

    <section class="block">
      <SectionHeading title="Links" />
      <LinkGrid :links="links" />
    </section>
  </div>
</template>

<style scoped>
/* Measured: 810px container, 120px side padding, 20px top / 80px bottom, 42px section gap. */
.page {
  width: 100%;
  max-width: var(--cv-container);
  margin: 0 auto;
  padding: 20px var(--cv-pad-x) 80px;
  display: flex;
  flex-direction: column;
  gap: var(--cv-section-gap);
}

/* Measured hero: row layout, avatar + text, 24px gap, vertically centered. */
.hero {
  display: flex;
  flex-direction: row;
  align-items: center;
  gap: 24px;
  padding-top: 80px;
}

.hero-text {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.avatar {
  width: 100px;
  height: 100px;
  border-radius: 70px;
  object-fit: cover;
  flex-shrink: 0;
}

.hero h1 {
  margin: 0;
  font-family: var(--font-display);
  font-size: 20px;
  font-weight: 500;
  line-height: 24px;
  color: #fff;
  mask-image: linear-gradient(284deg, rgba(0, 0, 0, 0.32) -17%, #000 100%);
}

.tagline {
  margin: 0;
  font-family: var(--font-body);
  font-size: 14px;
  line-height: 16.8px;
  color: var(--cv-body);
}

.block {
  display: flex;
  flex-direction: column;
  gap: var(--cv-label-gap);
}

.about {
  margin: 0;
  font-family: var(--font-body);
  font-size: 16px;
  line-height: 24px;
  color: var(--cv-body);
}

@media (max-width: 520px) {
  .hero {
    padding-top: 40px;
  }

  .avatar {
    width: 76px;
    height: 76px;
  }
}
</style>