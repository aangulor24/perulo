<script setup lang="ts">
import { RouterView } from 'vue-router'
</script>

<template>
  <div class="min-h-screen bg-background">
    <!-- Top bar -->
    <header class="sticky top-0 z-40 border-b bg-white/80 backdrop-blur">
      <div class="mx-auto flex max-w-lg items-center justify-between px-4 py-3">
        <div class="flex items-center gap-2">
          <div
            class="flex h-8 w-8 items-center justify-center rounded-lg bg-primary text-primary-foreground text-sm font-bold"
          >
            P
          </div>
          <span class="text-lg font-semibold">Perulo</span>
        </div>
      </div>
    </header>

    <!-- Main content -->
    <main class="mx-auto max-w-lg px-4 py-6">
      <RouterView />
    </main>

    <!-- Bottom navigation (mobile) -->
    <nav class="fixed bottom-0 left-0 right-0 z-40 border-t bg-white/90 backdrop-blur">
      <div class="mx-auto flex max-w-lg items-center justify-around py-2">
        <span class="text-xs text-muted-foreground">Inicio</span>
        <span class="text-xs text-muted-foreground">Tienda</span>
        <span class="text-xs text-muted-foreground">Historial</span>
        <span class="text-xs text-muted-foreground">Perfil</span>
      </div>
    </nav>
  </div>
</template>
