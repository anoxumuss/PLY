# PLY — v1.9.1 original GUI integration

This is the VESPER v1.8 local source package rebranded to PLY. The GUI now uses the actual user-provided Library.lua from Fisch-Privacy-Cleaned(1).zip, rather than the reconstructed v1.8 workbench. The user confirmed ownership of the supplied source. The supplied library's original window geometry, translucent dark panels, lavender accent, typography, artwork and icon asset references, animations, compact cards, one-column tab layout, search results, and switch/slider/dropdown visuals have been retained.

## Files and integration

- `ReferenceGUI.lua`: actual supplied GUI library with local presentation, scope, lifecycle, callback and sizing fixes. Original visual properties remain except for the PLY branding and layout/overflow corrections.
- `UILibrary.lua`: local compatibility facade for the existing project API. Both files and `Integration.lua` must be sibling ModuleScripts when used in a Roblox Studio local UI project.
- Existing GUI methods for groups, tabs, sections, buttons, toggles, inputs, sliders, dropdowns, paragraphs, separators, locks and silent programmatic updates are mapped to the supplied library. Group and left/right placement arguments are accepted; the original GUI renders a single scrolling column and a flat tab list.
- The reference library's separate file-backed settings system and global gameplay-state reset on close have been removed. Its UI-only state stays local to the window. Existing project config paths and identifiers remain for compatibility. Reference keybind/color-picker code remains in the native GUI source but the existing project's facade does not enable those optional controls.
- Local PlayerGui is used rather than a privileged GUI parent. Existing Roblox asset identifiers remain from the user’s design, so actual artwork appearance depends on Roblox asset availability. There is no remote Lua loader, raw third-party code request, or added telemetry.
- The original reference Main.lua and server-finder module were not imported. All 31 project module files are retained; only the visible old name in MiscFeatures.lua changes to PLY. Main.client.lua has visible branding changes only. Gameplay callbacks and dependencies otherwise remain unchanged.

## Tests

See Tests/StaticAudit-results.txt. The reference library itself and facade were exercised together with Lua UI test doubles: visual property checks, switch behavior, silent setters, locks, slider drag/release, invalid values, dropdown selections and refresh, paragraphs, native global search, local notifications and window cleanup. Structural checks on Luau files are approximations. No actual Roblox runtime or live gameplay was tested, and pixel-perfect in-engine rendering cannot be verified here. The earlier dependency audit remains relevant.

## v1.9.1

The title displays PLY alone; the subtitle and separator are hidden. No module or gameplay logic changes.

## GUI-only Studio preview

See [StudioPreview.md](StudioPreview.md) for an importable local GUI model and a small test entry point. This preview loads no gameplay modules.
