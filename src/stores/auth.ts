import { ref, computed } from 'vue'
import { defineStore } from 'pinia'
import type { User, Session } from '@supabase/supabase-js'
import type { Role } from '@/lib/constants'

export const useAuthStore = defineStore('auth', () => {
  const user = ref<User | null>(null)
  const session = ref<Session | null>(null)
  const role = ref<Role | null>(null)
  const loading = ref(true)

  const isAuthenticated = computed(() => !!session.value)
  const isEmployee = computed(() => role.value === 'employee' || role.value === 'supervisor')
  const isAdmin = computed(() => role.value === 'company_admin')
  const isPeruloAdmin = computed(() => role.value === 'perulo_admin')

  function setSession(newSession: Session | null) {
    session.value = newSession
    user.value = newSession?.user ?? null
  }

  function setRole(newRole: Role | null) {
    role.value = newRole
  }

  function clear() {
    user.value = null
    session.value = null
    role.value = null
  }

  return {
    user,
    session,
    role,
    loading,
    isAuthenticated,
    isEmployee,
    isAdmin,
    isPeruloAdmin,
    setSession,
    setRole,
    clear,
  }
})
