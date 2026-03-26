Verify all provider abstraction layers are properly used across the codebase:

1. Search for direct SDK imports in app/ pages and API routes:
   - `from '@anthropic-ai/sdk'` → should use `from '@/lib/ai'`
   - `from 'stripe'` or `from '@stripe/stripe-js'` → should use `from '@/lib/payments'`
   - `from 'cloudinary'` → should use `from '@/lib/storage'`
   - `from 'nodemailer'` or `from 'resend'` → should use `from '@/lib/email'`
   - `from '@supabase/supabase-js'` in pages → should use `from '@/lib/supabase/server'` or `client`

2. For each violation:
   - Show the file and import line
   - Show the correct abstraction import
   - Fix it

3. Verify each abstraction layer exports are consistent:
   - `lib/ai/index.ts` exports a unified interface
   - `lib/payments/index.ts` exports a unified interface
   - `lib/storage/index.ts` exports a unified interface
   - `lib/email/index.ts` exports a unified interface

Skip: lib/ abstraction files themselves (they're allowed to import SDKs), test files, node_modules
