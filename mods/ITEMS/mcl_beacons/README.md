# `mcl_beacons`

This mod adds the beacon to Mineclonia

To make a node a valid part of a beacon pyramid, give it the `beacon_block` item group.
To make an item a valid "fuel" for a beacon (i.e. something which can be fed to the beacon to change the status effects it gives), give it the `beacon_fuel` item group.

The `mcl_beacons` global is created, but this mod puts no API functions under it; it is just used internally.

# Technical details to people maintaining this mod

## Summary of code

The code is divided into sections split between its files. Below is a short description of each section, but there is more in-depth information in the code comments.
If you change something about the code, please update this information to match.

### `init.lua`
- BEACON NODE META: Handles getting/setting the power level and effect selection from/to the node meta of the beacon
- BEAM ALGORITHMS: Creation/removal of beacon beams. This has 3 main functions:
    - `check_sky_access(pos)`
    - `create_beam(pos, load_ignores)`
    - `remove_beam(pos)`
- SOUNDS: Playing beacon sounds. Functions:
    - `play_beacon_activate(pos)`
    - `play_beacon_deactivate(pos)`
    - `play_beacon_idle(pos)`: Play the beacon's idle humming sound. This is about 3s long, so this should be called every 3s (by the ABM). The reason that this isn't longer is that if a sound is played but the player is out of range, they won't be able to hear it even if they get closer. So we have to restart the sound often so that players coming close to the beacon can hear it.
    Note that when the activate/deactivate sounds are played, the idle sound is also started/stopped
- GIVING EFFECTS TO PLAYERS AND POSITION STORAGE: This is the most involved section; see the comments at the top of the section for details. Essentially, in order for beacons to give effects to nearby players even when the beacon isn't loaded, the positions and power levels of beacons are stored persistently. All of the regions around active beacons where players will be given effects are stored in an AreaStore, which is checked at all player positions every few seconds.
- BEACON ACTIVATION/DEACTIVATION: This handles all of the things that must happen when a beacon activates of deactivates.
    - `update_beacon_activeness(pos)`: The main function of this section, which checks the beacon at `pos` and handles:
        - Whether it should activate (based on pyramid and sky access)
        - Creating/removing the beam
        - Storing the power level to the node meta
        - Playing activate/deactivate sounds
        - Updating the stored beacon positions
        - Giving achievements to players
    - `before_remove_beacon(pos)`: Cleans up a beacon before it is removed
- SELECTING EFFECTS: This section has functions which validate and set the effect selection of a beacon; see the comments for details.
- TOP-LEVEL CODE: This section registers the beacon and beacon beam nodes, the ABM and LBM that update beacon nodes, and a function
    - `check_missing_beacons`: Checks that stored beacon locations still have beacons at them.
    - `after_beam_destruct(pos)`: Called by the `after_destruct` of beacon beam nodes, updates the beacon that a beam is part of immediately when a node is placed in the way of the beam.
- COMPAT: Deprecated api functions and an LBM to update old beacon meta

### `formspec.lua`
The beacon formspec is somewhat complicated because the player can click multiple buttons to change the beacon's effects, then the tick button to confirm the selection. Therefore, the server must keep the current state of the player's selection in the formspec.
- FORMSPEC CONSTRUCTION & RENDERING: Creates the formspec string from the player's provisional effect selection and whether they have provided fuel in the beacon fuel slot.
- FIELD VALIDATION: Calculates how the effect selection should be updated when a button is pressed in the formspec.
- PLAYER SELECTION TRACKING: Keeps track of players' current selections and contains functions:
    - `show_beacon_formspec(player, beacon_pos, selection)`: Show the player the beacon formspec; called whenever anything needs to update in the formspec.
    - `beacons_shared.refresh_beacon_formspec(player)`: Called when the player puts/takes fuel into/from the fuel slot, manually show updated formspec.
    - `beacons_shared.open_beacon_formspec(player, beacon_pos)`: Open the beacon formspec, ideally called when it's not already open as it resets the player's selection.
    - `beacons_shared.update_all_player_formspecs(pos)`: Updates the formspecs of all players with the formspec open editing the effects of the beacon at `pos`. Called when the power level of the beacon changes, because new selections will become (un)available.
    - `beacons_shared.close_player_formspecs(pos)`: Close the formspecs of all players with the formspec open editing the effects of the beacon at `pos`. Called when a beacon is destroyed.

### `inventory.lua`
- BEACON FORMSPEC INVENTORY: Handles the beacon formspec's beacon fuel inventory slot (only gems and ingots can be put into it)

## Scripts for generating textures

### `scripts/animate_beam_texture.py`
Creates a vertical frames animated texture from a static beam texture.
Usage (from textures directory):
`python ../scripts/animate_beam_texture.py mcl_beacons_beam.png mcl_beacons_beam_animated.png`
Requires the `pillow` package

### `scripts/create_beacon_palette.py`
Creates a 256-color palette for the beacon beam, given a 16-color palette of the stained glass nodes.
This is because the beacon beam colour depends on the last 2 colours of stained glass it passed through.
More details in the script's comments.
Usage (from textures directory):
`uv run --with pillow ../scripts/create_beacon_palette.py ../../mcl_dyes/textures/mcl_dyes_palette.png mcl_beacons_beam_palette.png 0.333`
Requires the `pillow` and `numpy` packages.
