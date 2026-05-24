# EventEase Docs and Database

This repository folder contains database scripts, test planning, contribution documentation, report files, and presentation files for the EventEase Booking Management Portal.

## Database Files

```text
database/create_database.sql
database/seed_data.sql
database/drop_database.sql
```

## Database Name

```text
eventease_db
```

## Main Tables

```text
users
packages
booking_requests
```

## Import Order

1. Run `create_database.sql`
2. Run `seed_data.sql`

## Demo Admin Setup

Users should be created through the backend registration API because the backend stores passwords using bcrypt hashing.

After creating the admin user, run:

```sql
UPDATE users
SET role = 'admin'
WHERE email = 'admin@eventease.com';
```
