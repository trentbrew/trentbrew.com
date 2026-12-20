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
  <div class="cv-page">
    <header class="hero">
      <div class="hero-inner">
        <h1>{{ profile.name }}</h1>
        <p class="tagline">{{ profile.tagline }}</p>
      </div>
    </header>

    <main class="content">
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

      <section class="block links-block">
        <SectionHeading title="Links" />
        <LinkGrid :links="links" />
      </section>
    </main>
  </div>
</template>

<style scoped>
.cv-page {
  padding-bottom: 64px;
}

.hero {
  padding: 48px 24px 32px;
  border-bottom: 1px solid var(--cv-border);
}

.hero-inner {
  max-width: var(--cv-max);
  margin: 0 auto;
}

.hero h1 {
  margin: 0;
  font-size: clamp(2rem, 5vw, 2.75rem);
  font-weight: 700;
  letter-spacing: -0.03em;
}

.tagline {
  margin: 8px 0 0;
  font-size: 1.125rem;
  color: var(--cv-muted);
}

.content {
  max-width: var(--cv-max);
  margin: 0 auto;
  padding: 40px 24px 0;
}

.block + .block {
  margin-top: 40px;
}

.about {
  margin: 0;
  max-width: 42rem;
  font-size: 1.0625rem;
  color: var(--cv-text);
}

.links-block {
  margin-top: 56px;
}
</style>