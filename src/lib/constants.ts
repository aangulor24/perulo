/** User roles in the system */
export const ROLES = {
  EMPLOYEE: 'employee',
  SUPERVISOR: 'supervisor',
  COMPANY_ADMIN: 'company_admin',
  PERULO_ADMIN: 'perulo_admin',
} as const

export type Role = (typeof ROLES)[keyof typeof ROLES]

/** Employee loyalty levels */
export const LEVELS = {
  BRONZE: 'bronze',
  SILVER: 'silver',
  GOLD: 'gold',
  DIAMOND: 'diamond',
} as const

export type Level = (typeof LEVELS)[keyof typeof LEVELS]

/** Level display names (Spanish) */
export const LEVEL_LABELS: Record<Level, string> = {
  [LEVELS.BRONZE]: 'Bronce',
  [LEVELS.SILVER]: 'Plata',
  [LEVELS.GOLD]: 'Oro',
  [LEVELS.DIAMOND]: 'Diamante',
}

/** Budget headroom status thresholds */
export const HEADROOM = {
  GREEN: 0.15,
  AMBER: 0.05,
} as const

export type HeadroomStatus = 'green' | 'amber' | 'red'

/** Default system parameters */
export const DEFAULTS = {
  POINT_VALUE_PEN: 0.1,
  SURVEY_POINTS: 20,
  WEEKLY_SURVEY_CAP: 2,
  MONTHLY_SURVEY_CAP: 4,
  ANNUAL_SURVEY_CAP: 15,
  SURVEY_POINTS_MIX_LIMIT: 0.1,
  EXPECTED_REDEMPTION_RATE: 0.7,
  POINTS_EXPIRATION_MONTHS: 12,
} as const
