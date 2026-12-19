# Changelog

## [Unreleased]

## [1.1.2] - 2026-12-19

### Added

- concept_ui as a notify, help text, progress bar, menu and input provider. It is picked
  first when it is running; set the provider choice to keep another one.

### Fixed

- Make extension exports callable so consumers can retrieve their module tables.
- Keep ESX identity, job, metadata and account reads safe before character load,
  and return zero for missing server hunger/thirst entries.
- Report missing or invalid version-check metadata without throwing.
- Initialize the client skill registry before creating skills.
- Correct particle native arguments and asset cleanup, use boolean ped prop flags,
  and ignore invalid numeric entity rotations.
- Run QB-format menu options through ox_lib, lation_ui and wasabi_uikit: event
  options did nothing, and command, QB command and action options now run as in qb-menu.
- Select a restarted provider (inventory, target and the others) again once it has
  started. Until now the default stayed, and inventory item calls failed until the
  server restarted.
- Return nothing instead of an error from the default inventory's `GetItemBySlot`,
  `GetItemInfo` and `ItemList` where the framework has no such call (Qbox, QBCore).
- Treat the usual ambulance state bags (`isDead`, `dead`, `isDowned`, `inlaststand`,
  `isInLastStand`) as down on ESX and ox_core.
- Return named fields from the QBCore `GetItemBySlot` (one definition each of
  `GetPlayerInventory` and `GetItemBySlot`).
- Return false from the qb-inventory v1 `CanCarryItem` for a player who cannot be
  found, instead of measuring an empty inventory.
- Keep the clothing converters on the server, so qb-clothing and esx_skin no longer
  fail with `ConvertToDefault` missing on their first appearance call, including when
  rcore_clothing or 17mov_CharacterSystem is installed but stopped.
- Return the label, weight and image from the ESX server `GetItemInfo`. It was empty for
  every item.
- Return the right `stack` value for one_inventory items. It was the opposite.
- Do not leave an entity behind when the player walks away while its model is loading.
- Make `IsVehicleOwnedByPlayer` work on ESX, where the vehicle table has no `id` column.
  The returned `id` is the plate.
- Return an empty list from the ESX `GetOwnedVehicles` while the player is not loaded.
- Respect the required count in the ESX `HasItem`.
- Return no row from the ESX `GetItem` when the player has none of the item.
- Fill `onDuty` in the ESX server job data.
- Fill `onDuty` in the ESX client job data.
- Match the given metadata fields in the QBCore `GetItem` and `GetItemCount`. A metadata
  filter never found anything before.
- Use query parameters in the QBCore owned-vehicle lookups, and return nothing for a
  player who is not loaded.
- Start from 0 in the QBCore `AddStress` when the player has no stress value yet.
- Send and return QBCore stress within 0 and 100, the same value that is stored.
- Return QBCore hunger and thirst within 0 and 100 after `AddHunger` and `AddThirst`.
- Return 0 from the QBCore `GetAccountBalance` for an account the player does not have.
- Return the right `stack` value for QBCore items. It was the opposite.
- Use query parameters in the Qbox owned-vehicle lookups, and return nothing for a
  player who is not loaded.
- Match the given metadata fields in the Qbox `GetItem` and `GetItemCount`. A metadata
  filter never found anything before.
- Match the given metadata fields in the ox_core `GetItem`.
- Send the Qbox inventory update event only after an item was really added or removed.
- Return nothing from the Qbox `GetPlayerGang` while the player is not loaded.
- Start from 0 in the Qbox `AddStress` when the player has no stress value yet.
- Send and return Qbox stress within 0 and 100, the same value that is stored.
- Return Qbox hunger and thirst within 0 and 100 after `AddHunger` and `AddThirst`.
- Count the jobs of players who are online when the bridge restarts.
- Check and withdraw DHS-BankingSim business money in one database statement, so two
  withdrawals at the same time cannot push the account below zero.
- Send a burst of built-in Discord logs in messages of ten. Discord refuses more than ten
  at once, so all of them were lost.
- Send the inventory update event once per change with the default inventory.
- Put an item in the requested slot with ox_inventory.
- Return the right `stack` value from the ox_inventory `GetItemInfo`.
- Return false from the ox_inventory `AddStashItems` when any item was refused.
- Return false from the qb-inventory `AddStashItems` when any item was refused.
- Return the real label from the qb-inventory `GetItemBySlot`.
- Return true from the qb-inventory `RegisterShop` for a new shop.
- Open a stash that was not registered with qb-inventory v1, using the default size.
- Return the right `stack` value for qb-inventory slot items. It was the opposite.
- Return the right `stack` value for ps-inventory slot items. It was the opposite.
- Return the right `stack` value for qs-inventory items. It was the opposite.
- Return the right `stack` value for jpr-inventory items. It was the opposite.
- Return the right `stack` value for codem-inventory items. It was the opposite.
- Remove server-created entities from the clients when their script stops or
  `DestroyBulk` is called. They stayed in the world.
- Forget deleted server entities, so a stopping script no longer deletes an id that
  another script uses by then.
- Respect `heading` in `ServerEntity.CreateBulk`.
- Turn a spawned entity at once when its `rotation` or `heading` is updated.
- Send the existing server markers to players who join later.
- Remove server markers when the script that made them stops.
- Send the markers of `Marker.CreateBulk` in one event. It sent one event per marker and
  then a bulk event that clients could not use.
- Keep the animation loop running when an `onComplete` function fails, and let it start
  the next animation with the same id.
- Keep one animation loop when animations are stopped and started quickly, and none when
  nothing plays.
- Play an effect once with `Particle.CreateOnEntity` when it is not looped. It never ended.
- Show effects that cannot loop in `Particle.Play`.
- Apply the colour to looped particle effects.
- Delete props that are stuck to the player in `Utility.ReloadSkin`.
- Take off props that a restored look does not have in `Utility.SetEntitySkinData`.
- Use the 0.35 default when `Utility.Draw3DHelpText` is called without a scale, instead of
  failing with an error.
- Stop printing a debug line on every `Math.GetOffsetFromMatrix` call.
- Raise a skill by several levels at once when one XP reward is enough for them, and stop
  at its maximum level.
- Use the maximum level of the skill in `Skills.SetSkillLevel`.
- Return 0 from the client `Skills.GetXP` for a skill without XP, like the server.
- Return 0 for a skill that OT_skills does not know.
- Give XP to OT_skills with `Skills.AddXP`.
- Give XP to evolent_skills with `Skills.AddXP`.
- Give XP to pickle_xp with `Skills.AddXP`.
- Return the answers of a qb-input style dialog shown with ox_lib. They were empty.
- Show the fields of a qb-input style dialog with lation_ui and return the answers by name.
- Hide the text of qb-input password fields in the converted dialogs.
- Keep the `default` of qb-input fields in the converted dialogs.
- Show the options of qb-input radio fields, as a select field.
- Run menu options that use `event` or `serverEvent` with qb-menu.
- Show error and success notifications as such with the default provider.
- Show a list of props in the lation_ui progress bar.
- Find the closest door on qb-doorlock servers that have double doors.

## [1.1.1] - 2026-10-22

### Fixed

- Preserve negative Qbox cash, bank and other account balances on the server and
  client, and negative ESX client account balances, including the cash/money alias.
  Consumers receive the signed balance instead of zero.

## [1.1.0] - 2026-10-20

### Removed

- Remove the built-in `Dialogue` module, its NPC dialogue UI and the unused clipboard
  listener. Scripts using `Dialogue()`, `Bridge().Dialogue`, `Dialogue.Open` or
  `Dialogue.Close` must use a separate dialogue resource. Bridge no longer ships a
  web app or requires frontend dependencies/builds for installation or releases.

- Remove the unused entity-action extension, which depended on a missing action engine.

### Changed

- Clients download only client and shared code; server modules are no longer sent to them.

- Lower client cost: QBCore, Qbox and ESX player data is cached and follows the framework's
  update events, public calls no longer ask the game for the provider state each time, and
  target `canInteract` checks are freed with their entity or zone.

### Fixed

- Target `canInteract` results are cached per option and per target entity, so looking from one
  player to another within a second no longer shows the first player's options.

- ox_core: `LocalPlayer.state.isLoggedIn` and `GetIsPlayerLoaded` follow the loaded character
  instead of always reporting a loaded player, including on the character select screen.

- QBCore and Qbox: client getters return nil or an empty value before a character is loaded
  instead of erroring, and QBCore `GetPlayerDob` reads the birth date from the player data.

- ox_core: account balances requested at the same time (for example cash and bank) are all
  answered; the request limit still applies.

- `oxmysql` is listed as a dependency; the bridge loads its MySQL library on the server.

- Target zones: a stopping resource removes only its own zones. Zones of other resources stay
  tracked and removable (ox_target forgot all of them on any stop, which left ghost options and
  duplicate zones after a restart), and a restarted target system no longer receives stale zone ids.

- sleepless_interact zones: box and sphere zones are added as coords points the way the
  provider expects (box zones were never registered, sphere zones called a missing export) and
  each zone removes only its own options at a shared position.

- Clear ESX needs caches across character changes and status-resource restarts,
  and discard delayed status results from previous sessions.

- Validate sensitive client requests, authorize dispatch relays on the server, and
  reject stale identity/provider results and client assertions of inventory-less item use.
  Keep server configuration out of the client download.

- Select only running providers, resolve conflicts consistently, and refresh adapters
  when providers start, stop or restart. Consumers that cache provider state must
  handle `Bridge:Refresh` to update their own caches.

- Preserve server shell permission hooks and configured buckets; validate client
  entry and exit points and restore the original player bucket on exit or cleanup.

- Restore the previous shell entrance when switching directly between shells.

- Keep clients synchronized when bulk shell creation fails after earlier entries succeed,
  and return an explicit success result for completed batches.

- Reject bucket 0 as a shell destination while preserving return to a player's
  original world bucket on exit.

- Reject repeated shell entry when the recorded visit or current routing bucket
  no longer matches, preserving explicit server recovery after another resource moves a player.

## [1.0.0] - 2026-10-14

First Concept Bridge release.

### Added

- Framework, inventory and provider adapters for FiveM, including OX, QBCore,
  Qbox and ESX integrations.
- Seatbelt, voice and weapon data used by Concept HUD, plus the dialogue UI.
- `Framework.GetIsPlayerDown(src)` on the server and `Framework.GetIsPlayerDown()`
  on the client. It includes death and last stand; `GetIsPlayerDead` retains its
  existing behavior.
- `Inventory.SavePlayerInventory(src)` for qb-inventory, ps-inventory and
  jpr-inventory. Other providers return `false, 'unsupported'`; provider failures
  return `false, 'provider_error'`.

### Fixed

- Return the shells library table so the bridge starts correctly with ox_lib's
  module loader. Invalid module results are logged and skipped during startup.
- Bind housing notifications to their sender, validate property identifiers and
  active adapters, normalize exits, and recognize qb-apartments correctly.
- Authorize fallback shop opening and checkout using server character, position,
  routing bucket and group grades. Reject invalid quantities and accounts and
  reserve finite stock before payment.
- Restore stock and refund payment when shop delivery fails. Retain unresolved
  payment and refund records across restarts to avoid duplicate refunds.
- Allow configured free items through the fallback shop quantity menu.

### Dependencies

- Use ox_lib directly for callbacks, loading, locales, points, zones, raycasts,
  vehicle properties, tables, printing, IDs and scaleforms.
- Use oxmysql directly for database access. Provider adapters and bridge-specific
  world and animation extensions remain available.

### Distribution

- Includes the prebuilt UI, complete editable Lua and UI source, build tooling
  and locked dependencies in the downloadable resource ZIP.
- Preserves GPLv3 licensing and upstream attribution in `ORIGIN.Md`.
- Release notes are manually maintained in this changelog.
