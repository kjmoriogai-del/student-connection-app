/// <reference types="vite/client" />

interface ImportMetaEnv {
  readonly VITE_DATA_SOURCE?: string
  readonly VITE_API_BASE_URL?: string
  readonly VITE_GOOGLE_SHEETS_API_KEY?: string
  readonly VITE_GOOGLE_SHEETS_ID?: string
}

interface ImportMeta {
  readonly env: ImportMetaEnv
}

