# [Feature Name] — Process Document

<!--
Process documents describe HOW a feature should work before Claude builds it.
Write one for each major feature. Claude reads these before coding.

Delete this example file after you've created your own process docs.
-->

## Overview
[What this feature does and why it exists]

## User Flow
```
Step 1: User does X
Step 2: System does Y
Step 3: User sees Z
```

## Data Model
```sql
-- Table: feature_items
create table feature_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id),
  title text not null,
  status text default 'active' check (status in ('active', 'inactive', 'archived')),
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

alter table feature_items enable row level security;
```

## API Routes
```
POST   /api/feature-items      — Create item (auth required)
GET    /api/feature-items      — List user's items (auth required)
GET    /api/feature-items/[id] — Get item detail
PUT    /api/feature-items/[id] — Update item (owner only)
DELETE /api/feature-items/[id] — Soft delete (owner only)
```

## Business Rules
- [Rule 1: e.g., "Users can create max 10 items on free plan"]
- [Rule 2: e.g., "Items auto-archive after 30 days of inactivity"]
- [Rule 3: e.g., "Admin can override any status"]

## Edge Cases
- What happens if the user is not authenticated?
- What happens if the item doesn't exist?
- What happens on concurrent updates?

## Constants Required
```typescript
// Add to lib/constants.ts
FEATURE: {
  maxItemsFreePlan: 10,
  autoArchiveDays: 30,
}
```
