import { test, expect } from '@playwright/test'

test('app loads and shows login', async ({ page }) => {
  await page.goto('/login')
  await expect(page.locator('h1')).toHaveText('Perulo')
})
