import { describe, it, expect } from 'vitest'
import { mount } from '@vue/test-utils'
import { createPinia } from 'pinia'
import { createMemoryHistory, createRouter } from 'vue-router'
import App from '../App.vue'
import HomeView from '../views/HomeView.vue'

describe('App', () => {
  it('mounts and renders SITRACAFE home hub', async () => {
    const router = createRouter({
      history: createMemoryHistory(),
      routes: [{ path: '/', component: HomeView }],
    })
    await router.push('/')
    await router.isReady()

    const wrapper = mount(App, {
      global: {
        plugins: [createPinia(), router],
      },
    })
    expect(wrapper.text()).toContain('SITRACAFE')
    expect(wrapper.text()).toContain('Pasaporte Digital de Lote')
    expect(wrapper.text()).toContain('Visor Local del Productor')
    expect(wrapper.text()).toContain('Portal de Cooperativa')
  })
})
