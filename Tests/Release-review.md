# Release reliability review

New export: place-20261225-163901-42940609-0.rbxl. All 3,255 chunks decoded; 301 classes and 158,058 named instances read. No exported Lua was executed.

| Named path | Snapshot class |
|---|---|
| `ReplicatedStorage.client.legacyControllers.DataController` | ModuleScript |
| `ReplicatedStorage.client.controllers.DataController` | absent |
| `ReplicatedStorage.packages.Net` | ModuleScript |
| `ReplicatedStorage.client.legacyControllers.ReelController` | ModuleScript |
| `ReplicatedStorage.client.legacyControllers.InventoryController` | ModuleScript |
| `ReplicatedStorage.client.legacyControllers.CurrencyController` | ModuleScript |
| `ReplicatedStorage.shared.modules.library` | ModuleScript |
| `ReplicatedStorage.shared.modules.library.rods` | ModuleScript |
| `ReplicatedStorage.shared.modules.library.fish` | ModuleScript |
| `ReplicatedStorage.shared.modules.library.items` | ModuleScript |
| `ReplicatedStorage.shared.modules.library.rods.enchants` | ModuleScript |
| `ReplicatedStorage.shared.modules.SharedDataHelper` | ModuleScript |
| `ReplicatedStorage.shared.modules.fishing.mutations` | ModuleScript |
| `ReplicatedStorage.shared.utils.FischUtils` | ModuleScript |
| `ReplicatedStorage.client.modules.legacyLocalPlayerData` | ModuleScript |
| `ReplicatedStorage.client.modules.ui.Backpack.itemDisplayInfo` | ModuleScript |
| `ReplicatedStorage.PLYServerDirectoryRequest` | absent |

15/16 checked game module paths are present. The older alternate client.controllers.DataController path is absent. The PLYServerDirectoryRequest endpoint is absent in this snapshot; this is not proof about the live game. No speculative remapping was made.

Changes: Home → Servers now mounts the existing adapter; bootstrap includes the Client folder module and omits archived volleyball download; client requests have 15-second timeout feedback and late-response suppression; asynchronous teleport failures appear in status; closing the UI disconnects the panel listener. Documentation now distinguishes client loading and server deployment.

Offline assertions: 229 passed (70 GUI, 76 integration, 25 profiles, 24 utilities, 16 directory, 18 panel). Four bootstrap scenarios passed: success and duplicate prevention, HTTP failure, syntax failure, timeout. These use test doubles and do not establish live performance.

Outstanding: deploy server components in the owned game; test at least two live public servers; native Luau compiler validation for the 12 approximate checks; measured CPU/memory soak tests; legacy AutoHop/AutoCosmic are still unavailable. No 10/10 or zero-bug claim.
