<script setup lang="ts">
import { RouterView } from 'vue-router'
</script>

<template>
  <div class="min-h-screen bg-background">
    <!-- Header -->
    <header class="sticky top-0 z-40 border-b bg-white/80 backdrop-blur">
      <div class="mx-auto flex max-w-7xl items-center gap-4 px-4 py-3">
        <div class="flex items-center gap-2">
          <div
            class="flex h-9 w-9 items-center justify-center rounded-xl bg-primary text-primary-foreground font-bold"
          >
            P
          </div>
          <div>
            <div class="text-sm text-muted-foreground">Perulo Central</div>
            <div class="text-lg font-semibold">Backoffice</div>
          </div>
        </div>
      </div>
    </header>

    <div class="mx-auto grid max-w-7xl grid-cols-1 gap-4 px-4 py-6 md:grid-cols-[260px_1fr]">
      <!-- Sidebar -->
      <aside class="hidden rounded-2xl border bg-white p-3 md:block">
        <nav class="grid gap-1">
          <span class="px-3 py-2 text-sm text-muted-foreground">Menu placeholder</span>
        </nav>
      </aside>

      <!-- Main -->
      <main>
        <RouterView />
      </main>
    </div>
  </div>
</template>
