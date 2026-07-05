# Diagnosis: Missing Data Investigation

## 1. Comparison: Mock Data vs Supabase Seed Logic
The script `bin/generate_seed.dart` took the old mock data and heavily mutated it before generating `INSERT` statements to match the new Supabase schema. During this process, many critical relational fields (names, plot numbers, dates) were stripped out because the new schema relies on foreign key UUIDs (`plot_id`, `volunteer_id`, `catalog_id`). Since the referenced tables (`plots`, `botanical_catalog`) were not seeded, the foreign keys were left as `NULL` or omitted entirely.

## 2. Diagnosis of Missing Entities

### A. Volunteer Tasks List (Empty)
- **Why it's empty in DB:** The `generate_seed.dart` script removes `volunteer`, `plot`, and `due_date` before generating the SQL for tasks. Therefore, all tasks in the database have `volunteer_id = NULL`.
- **UI Filter Issue:** `TaskManagementScreen` filters tasks by checking if `task.volunteerId == currentVolunteer` (where `currentVolunteer` is the string name of the user, e.g., 'João Silva'). Because the tasks have no assigned volunteer (null) and the comparison is comparing a UUID field against a string name, the "Minhas Tarefas" list evaluates to 0 items.

### B. Botanical Cycle Data (Empty)
- **Why it's empty in DB:** The `plot_cycles` seed logic drops `plot`, `plant`, `volunteer`, `planted_date`, and `estimated_harvest`. 
- **Deserialization Crash:** The `PlotCycle` model in Dart (`lib/data/models/plot_cycle.dart`) still defines these fields as `required String`. When `BotanicalProvider` fetches the records from Supabase, `PlotCycle.fromJson` throws a `TypeError` (Null check operator used on a null value), which causes the provider to fail silently and return an empty list.

### C. Inventory (Stock & Materials) (Empty)
- **Plants (Stock):** The `Plants` provider tries to query `supabase.from('plants')`. However, the Supabase schema has no `plants` table (it was normalized into `botanical_catalog` and `seed_inventory`). This results in a PostgrestException (Table not found), breaking the list.
- **Tools:** The `generate_seed.dart` script removes `used_by` and `last_used`. The `Tool` data model still expects `required String usedBy` and `required String lastUsed`. This causes a deserialization crash when fetching tools, similar to Plot Cycles.

### D. Volunteers/Users Roster
- **Why it's missing:** The script `bin/generate_seed.dart` defines `_initialUsers` but completely omits the code to generate the `INSERT` statement for the `users` table.
- **RLS/Foreign Key constraint:** Even if it generated the SQL, inserting directly into `public.users` would fail because it has a foreign key constraint referencing `auth.users(id)`.

## 3. Technical Strategy for Seeding Mock Volunteers
To safely seed mock volunteers without breaking auth constraints or RLS, I propose:
1. **Admin Auth Script:** Create a separate Dart initialization script (e.g., `bin/seed_users.dart`) that uses the Supabase Admin API (`supabase.auth.admin.createUser`) utilizing the `service_role` key. This will safely insert the users into `auth.users` with secure mock passwords.
2. **Trigger Pipeline:** Our existing `on_auth_user_created` Postgres trigger will automatically intercept these new auth accounts and insert them into `public.users`.
3. **Garden Members Assignment:** The script will then execute a direct insert into `public.garden_members` to attach these newly created users to the default garden with their respective roles, satisfying RLS policies.

## 4. Other Missing Mocked Entities Identified
During the audit, I found that the following entities were completely omitted from the seed script and do not exist in the database:
- **`plots`:** The physical canteiros were never seeded in `generate_seed.dart`.
- **`botanical_catalog`:** The plant species (Alface, Tomate, etc.) were never seeded. This is required for `seed_inventory` and `plot_cycles` foreign keys.
- **`garden_members`:** While the two manual logins are seeded manually at the bottom of `seed.sql`, the rest of the mock users were never added to `garden_members`. Without this, RLS will block them from seeing any garden data.

## Proposed Execution Plan
- [x] **Model & Provider Updates:** Update data models (e.g. `PlotCycle`, `Tool`) to align with the database columns (using `String?` for nullables) and fix the `Plants` provider to query `seed_inventory` instead of `plants`.
- [x] **Seeding Script Update:** Fix `bin/generate_seed.dart` to insert `plots` and `botanical_catalog`, and to map the UUIDs properly for tasks and plot cycles.
- [x] **Volunteer Seeder:** Create the `bin/seed_users.dart` script to properly seed the mock users into Supabase Auth.
- [x] **UI Refactoring:** Update `TaskManagementScreen`, `DashboardScreen`, `ProfileScreen`, and `CoordinatorTasksScreen` to filter by UUID instead of string names and remove hardcoded dropdown references.
