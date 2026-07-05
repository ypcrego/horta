# Relational Queries Backlog

The following providers currently rely on simple base table `.select()` queries and use `@Default` fallback values for missing relational data in their respective Freezed Dart models. These will eventually need to be updated to use PostgREST relationship joins to fetch the complete data graph, allowing the UI to render proper relational data (like User names instead of just UUIDs, or actual tool names).

1. **`inventory_requests_provider.dart`**
   - **Current Query:** `.from('inventory_requests').select()`
   - **Missing Relational Field(s):**
     - `toolName`: Currently defaults to `''`. Requires a join with the `tools` table via `tool_id` to get `tools(name)`.
     - `volunteerId`: Currently maps to a raw UUID string. Needs a join to `users` to display the actual volunteer's name on the card.

2. **`events_provider.dart`**
   - **Current Query:** `.from('events').select()`
   - **Missing Relational Field(s):**
     - `confirmed`: Currently defaults to `0`. Requires aggregating or joining the `event_volunteers` table to get the count of volunteers for each event.
     - `confirmedVolunteers`: Currently defaults to `[]`. Requires joining `event_volunteers` (and potentially `users`) to get the list of user IDs or names registered for the event.

3. **`occurrences_provider.dart`**
   - **Current Query:** `.from('occurrences').select()`
   - **Missing Relational Field(s):**
     - `author_id` (maps to `author`): Currently a raw UUID string. Needs a join to `users` to resolve the actual author name for the UI.
     - `plot_id` (maps to `plot`): Currently a raw UUID string. Needs a join to `plots` to display the actual plot name/number.

4. **`recurring_provider.dart`**
   - **Current Query:** `.from('recurring_activities').select()`
   - **Missing Relational Field(s):**
     - `volunteer_id` (maps to `volunteer`): Currently a raw UUID string. Needs a join to `users` to display the responsible volunteer's name.

5. **`tasks_provider.dart`**
   - **Current Query:** `.from('tasks').select()`
   - **Missing Relational Field(s):**
     - `volunteer_id`: Raw UUID. Needs join with `users`.
     - `plot_id`: Raw UUID. Needs join with `plots`.

## Action Plan for Future Sprints
- Update the `.select()` queries in the above providers to use Supabase foreign key joins (e.g., `.select('*, tools(name)')`).
- Adjust the Dart models and `fromJson` factories to correctly parse the nested JSON maps into flat properties or nested objects depending on the architectural preference.
- Remove the temporary `@Default` annotations and custom JSON converters from the Freezed models once the queries provide the full relational data.
