import { describe, it, expect } from 'vitest'
import { mount } from '@vue/test-utils'
import EmployeeHomeView from '../views/EmployeeHomeView.vue'

describe('EmployeeHomeView', () => {
  it('renders welcome message', () => {
    const wrapper = mount(EmployeeHomeView)
    expect(wrapper.text()).toContain('Bienvenido a Perulo')
  })
})
