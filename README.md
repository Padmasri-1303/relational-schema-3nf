# Relational Schema Modeling & 3NF Normalization

A multi-tenant SaaS (Project Management) database designed in PostgreSQL.
The schema follows **3rd Normal Form (3NF)** with strict referential integrity.

## ER Diagram

![ER Diagram](er_diagram.png)

## Tables (7)

| Table | Purpose |
|---|---|
| tenants | Companies (customers) using the SaaS |
| users | Users belonging to a tenant |
| user_profiles | Extra details of a user |
| roles | Role names (admin, member, viewer) |
| user_roles | Junction table between users and roles |
| projects | Projects owned by a tenant |
| tasks | Tasks inside a project, assigned to a user |

## Relationships

- **1:1** - users and user_profiles
- **1:N** - tenants to users, tenants to projects, projects to tasks, users to tasks
- **N:M** - users and roles (through user_roles)

## Constraints Used

- PRIMARY KEY and FOREIGN KEY
- NOT NULL and UNIQUE
- CHECK (plan, status, priority, project date range)
- ON DELETE CASCADE, ON UPDATE CASCADE, ON DELETE SET NULL

## 3NF Compliance

- Every column holds a single atomic value (1NF)
- Every non-key column depends on the whole primary key (2NF)
- No non-key column depends on another non-key column (3NF)

## How to Run

1. Create a database: `CREATE DATABASE saas_db;`
2. Run `schema.sql`
3. Run `seed_data.sql`

## Referential Integrity Test

### 1. ON DELETE CASCADE

Deleting a tenant removes all its users, projects and tasks automatically.

```sql
DELETE FROM tenants WHERE tenant_id = 1;
```

Before delete:

![Before](screenshots/before.png)

After delete:

![After](screenshots/after.png)

### 2. ON UPDATE CASCADE

Changing a tenant id updates the tenant_id of all its users automatically.

```sql
UPDATE tenants SET tenant_id = 100 WHERE tenant_id = 2;
```

![Update Cascade](screenshots/update_cascade.png)

### 3. ON DELETE SET NULL

Deleting a user keeps the task but sets `assigned_to` to NULL.

## Files

- `schema.sql` - CREATE TABLE scripts
- `seed_data.sql` - Sample data for all tables
- `er_diagram.png` - ER diagram
- `screenshots/` - Cascade test proof
# relational-schema-3nf
