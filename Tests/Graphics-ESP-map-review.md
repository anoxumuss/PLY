# Graphics, ESP and map repair regression fixes

ESP: removed parentheses around 13 multi-return iterator calls. Parenthesized calls return only the key, leaving the target object nil. All existing category logic is retained.

Graphics: FPS mode snapshots and restores affected materials, reflectance, shadows, texture transparency, effect enabled states, terrain water settings and quality values. Disabled effects and shadows retain their original false values. Low Graphics and FPS mode share quality-override ownership so disabling one does not undo the other. Separate Remove Fog remains responsible for fog settings. Streamed descendants are captured when changed.

Map repair: accepts equipped maps as well as backpack maps, validates the character/tool/NPC/remote, waits for equipping, blocks overlapping requests, and reports timeout/rejection/failure instead of swallowing errors. The supplied binary export does not contain Jack Marrow/repairmap by those names. No replacement server contract was invented; the NPC may be streamed or unavailable. Actual successful repairs remain unverified. Messages currently go to the output log.

Tests: 261 offline assertions (24 new), plus four bootstrap scenarios pass. Neither live ESP visibility nor sustained graphics performance nor server-side repairs were exercised.
