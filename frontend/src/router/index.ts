import { createRouter, createWebHistory } from 'vue-router'
import HomeView from '@/views/HomeView.vue'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/',
      name: 'home',
      component: HomeView,
    },
    {
      path: '/pasaporte',
      name: 'pasaporte',
      component: () => import('@/views/PasaporteView.vue'),
    },
    {
      path: '/visor',
      name: 'visor',
      component: () => import('@/views/VisorView.vue'),
    },
    {
      path: '/cooperativa',
      name: 'cooperativa',
      component: () => import('@/views/CooperativaView.vue'),
    },
  ],
  scrollBehavior(to) {
    if (to.hash) {
      return { el: to.hash, behavior: 'smooth' }
    }
    return { top: 0 }
  },
})

export default router
