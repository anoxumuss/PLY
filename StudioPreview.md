# Test the PLY interface in Roblox Studio

`StudioPreview.rbxmx` is a local GUI-only model. It contains a Folder named PLYPreview, a LocalScript, and the three required ModuleScripts (UILibrary, ReferenceGUI and Integration). It does not contain the gameplay modules or start the project's legacy gameplay entry point.

1. Download `StudioPreview.rbxmx` from the private repository.
2. Open a place you own in Roblox Studio.
3. Import the model into Explorer and put its PLYPreview folder under StarterPlayer > StarterPlayerScripts. Make sure the three ModuleScripts and StudioPreview LocalScript are siblings.
4. Press Play. The PLY window should open. Test the Info and Controls tabs, search, switches, sliders, dropdowns and notifications.
5. Stop the play test to clean up the preview.

The model does not need external Lua downloads, authentication tokens, or an executor. Existing asset references may require Roblox to load artwork. Use this preview in a place without another active PLY window. No gameplay functionality is exercised by this preview.
