import { createRouter, createWebHistory } from 'vue-router'

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    // --- Auth (no layout) ---
    {
      path: '/login',
      name: 'login',
      component: () => import('@/modules/auth/views/LoginView.vue'),
      meta: { requiresAuth: false },
    },

    // --- Employee routes ---
    {
      path: '/',
      component: () => import('@/layouts/EmployeeLayout.vue'),
      meta: { requiresAuth: true, roles: ['employee', 'supervisor'] },
      children: [
        {
          path: '',
          name: 'employee-home',
          component: () => import('@/modules/dashboard/views/EmployeeHomeView.vue'),
        },
      ],
    },

    // --- Admin routes (company HR) ---
    {
      path: '/admin',
      component: () => import('@/layouts/AdminLayout.vue'),
      meta: { requiresAuth: true, roles: ['company_admin'] },
      children: [
        {
          path: '',
          name: 'admin-home',
          component: () => import('@/modules/dashboard/views/AdminHomeView.vue'),
        },
      ],
    },

    // --- Backoffice routes (Perulo Central) ---
    {
      path: '/backoffice',
      component: () => import('@/layouts/BackofficeLayout.vue'),
      meta: { requiresAuth: true, roles: ['perulo_admin'] },
      children: [
        {
          path: '',
          name: 'backoffice-home',
          component: () => import('@/modules/dashboard/views/BackofficeHomeView.vue'),
        },
      ],
    },

    // --- Catch-all ---
    {
      path: '/:pathMatch(.*)*',
      name: 'not-found',
      component: () => import('@/modules/auth/views/LoginView.vue'),
    },
  ],
})

// Navigation guard placeholder — will be implemented with auth store
router.beforeEach((_to, _from, next) => {
  // TODO: Implement auth guard with Supabase session check
  next()
})

export default router
