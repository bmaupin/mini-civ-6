# Mini scenarios

## Lessons learned, so far

- Build maps from existing maps, ideally maps that come with the game
  - Creating a map from scratch is extremely time-consuming
- Need very small maps, otherwise a lot of time is spent fighting barbarians
- Need slower speeds, otherwise entire tech tree is researched too soon
- Probably need more features
  - Policy cards
  - Great people
  - Amenities?
  - Passive religion
- Add randomised tech tree
- Need more than just a map with true-start locations
  - Probably need pre-built cities
- Make lesser powers city-states instead of civs

## To do

- [ ] Document scenario creation steps
- [ ] Get one minimal scenario working
- [ ] Play test to refine map size

## Goal

- 4-6 players
- About 1 hour of playtime

## Steps

#### Planning

1. Decide a scenario
1. Determine the list of civs
   - Look up on wikipedia
   - If the inspiration is a podcast (e.g. Fall of Civilizations), ask ChatGPT (it has access to transcripts)
   - chronas.org
1. For each civ
   1. Map those civs to in-game civs
   1. Get city names
   1. Find leader images
      - e.g. [public-domain art](https://standardebooks.org/manual/1.7.0/10-art-and-images#10.3.3.7.1)
1. Get a map
   - Start with [the maps that come with the game](<https://civilization.fandom.com/wiki/Map_(Civ6)>)
   - Check [Steam workshop](https://steamcommunity.com/workshop/browse/?appid=289070&section=readytouseitems&requiredtags%5B%5D=Map+Packs)
   - Or this can be used to create a map from scratch: https://github.com/je-suis-tm/Sid-Meier-s-Civilization-6-modding

#### Implement the map

1. Make sure the map is big enough
   1. The map file should end in .civ6map
   1. Copy the map to ~/.local/share/aspyr-media/Sid Meier's Civilization VI/Saves/WorldBuilder/
   1. Start the game > _World Builder_ > _Load Map_ > select the map > _Load Map_
   1. Get an idea of where the map will be cropped on all sides to make sure the remaining map will be big enough
1. Determine which part of an existing map to use

West: 14
North:
East: 38
South:

```
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install ipykernel pandas numpy matplotlib opencv-python basemap scikit-learn
```

#### Add the scenario

1. Create the map
   - Make sure it has a unique UUID
1. Create a new directory in `src/Scenarios`
1. Create Config.xml
   - Add civs
     - Copy from players.xml or DLC
   - Update civ/leader names if custom
   - Update the map entry UUIDs
     - 👉 These should be the UUID of the mod, not the map
   - Set the map number of players

## Map size

#### Idea

- Start with small map (74x46)
- Halve each side
- Result: 36x24

#### Default maps

- Tiny map
  - Default players: 4
  - Default size: 60x38
- Small
  - Default players: 6
  - Default size: 74x46

## Scenarios

### Sumeria

Inspirations

- [Fall of Civilizations podcast](https://fallofcivilizationspodcast.com/2019/10/25/episode-8-is-now-live/)
- [Literature and History podcast](https://literatureandhistory.com/episode-001-the-tower-of-babel/)
- [Ozymandias game](https://ozymandiasgame.fandom.com/wiki/Fertile_Crescent)
  - ??x20 map

Map

- ~~Built-in map for Alexander scenario~~
  - Way too small, max 26 tiles wide for the area we want
- [Moda's Huge Earth Map Pack](https://steamcommunity.com/sharedfiles/filedetails/?id=1801916483)
  - Barely big enough but we could make it work
  - Terrain is very heterogenous but maybe not a big deal
- [Apry’s Bronze Age Map](https://steamcommunity.com/sharedfiles/filedetails/?id=3556194548)
  - Not sure about terrain, looks too dry
  - Definitely big enough
- ~~[Ancient Mesopotamia and Levant](https://steamcommunity.com/sharedfiles/filedetails/?id=2809277529)~~
  - Big but no mountains in the East
- ~~[Saph's Middle East: Cradle of Civilization](https://steamcommunity.com/sharedfiles/filedetails/?id=2844607622)~~
  - The whole thing is rotated; bizarre
  - Requires YnAMP
- ~~[The Fertile Crescent](https://steamcommunity.com/sharedfiles/filedetails/?id=2569001270)~~
  - Close; stops at the mountains on the east
  - Very big

#### Prompts

> I have created an empty 36x24 map here: test-ai-luna-from-alexander.Civ6Map
>
> I want you to take this map: ~/.local/share/Steam/steamapps/common/Sid Meier's Civilization VI/steamassets/dlc/alexanderscenario/map/alexander.civ6map
>
> I want you to cut it from these map coordinates:
>
> 9,30
> 9,12
> 36,30
> 36,12
>
> I want you to then enlargen them to fit into the 36x24 map
>
> Copy all of the appropriate values as needed into the new map, including
>
> - plot terrains, rivers, features, cliffs, etc
>
> Do not copy changes from these tables:
>
> - Buildings
> - Cities
> - CityAttributes
> - Districts
> - MapAttributes
> - MetaData
> - PlayerAttributes
> - Players
> - PlotImprovements
> - PlotOwners
> - PlotRoutes
> - Units

> This map will be for a new scenario I'm creating for Sumeria.
>
> I want these civilisations:
>
> - Sumeria
> - Kingdom of Akkad (Akkadians)
> - Amurru (Amorites)
> - Elam (Elamites)
> - Gutium (Gutians)
>
> For Sumeria, I will use the civ that comes with the game. For the others I will use the civilisation that's the closest geographic match:
>
> - Akkad: Babylon
> - Amurru: Phoenicians
> - Elam: Persians
> - Gutians: Georgia
>
> I want to add starting locations to the map for each of these civilisations (Sumeria, Akkad, Amurru, Elam, Gutians)
>
> I won't change the Civilisation name in the game (e.g. CIVILIZATION_BABYLON_STK, CIVILIZATION_PHOENICIA) I will simply change the string used for the name.
>
> set the starting locations in the map

> fix the rivers so they connect

### Persia

#### Prompts

> I have created an empty 36x24 map here: Persia.Civ6Map
>
> I want you to take this map: ~/.local/share/Steam/steamapps/common/Sid Meier's Civilization VI/steamassets/dlc/alexanderscenario/map/alexander.civ6map
>
> It's a map that's 66x38
>
> I want you to shrink it. The 36x24 map isn't quite the right dimentions, so you'll need to modify it so that it's 38x22, then shrink the alexander map to fit in it. If need be I can create an empty 38x22 map
>
> Copy all of the appropriate values as needed into the new map, including
>
> - plot terrains, rivers, features, cliffs, etc
>
> Do not copy changes from these tables:
>
> - Buildings
> - Cities
> - CityAttributes
> - Districts
> - MapAttributes
> - MetaData
> - PlayerAttributes
> - Players
> - PlotImprovements
> - PlotOwners
> - PlotRoutes
> - Units

> Similar to the Sumeria map, I would like starting locations set.
>
> These will be the civilisations on the map:
>
> - Persia
> - Macedon
> - Babylon
> - Egypt
> - Lydia: use the Ottomans
> - Medes: use Georgia
>
> Find the appropriate starting locations for these civilisations and set them on the map
>
> also don't make any more changes to the Mods needed for the map. I can manage that myself

> take this map: ~/.local/share/Steam/steamapps/common/Sid Meier's Civilization VI/steamassets/dlc/alexanderscenario/map/alexander.civ6map
>
> It's a 66x38 map of the Persian empire, with its western edge the eastern part of Greece. In the south it contains most of the Arabian peninsula. In the north it has about half the Caspian sea. The eastern edge goes to about the Western edge of the Indian subcontinent.
>
> Truncate all values in these tables:
>
> - Buildings
> - Cities
> - CityAttributes
> - Districts
> - MapAttributes
> - MetaData
> - PlayerAttributes
> - Players
> - PlotImprovements
> - PlotOwners
> - PlotRoutes
> - Units
>
> Drop the tiles 6 wide on the right side of the map so that the new map is 60x38.
>
> Then take this map: ~/.local/share/Steam/steamapps/common/Sid Meier's Civilization VI/steamassets/base/assets/maps/earthmaps/mediterraneanlarge.civ6map
>
> It's a 96x60 map of the mediterranean. It will need to be rescaled to align its right edge. Tile 57,36 (0-based) on the Mediterranean map lines up approximately with the top-left-most tile of the Alexander map. Tile 26,10 (0-based) on the Alexander map lines up approximately with the bottom-right-most tile of the Mediterranean map.
>
> The bottom of the map doesn't go as far as the Alexander map, so there will be some empty tiles at the bottom of the map.
>
> Once the maps are aligned, starting horizontally where the maps overlap, start there, go 6 tiles horizontally to the left, and add all of those to the left edge of the Alexander map to make up for the 6 tiles removed from the Alexandar map so the final map is once again 66x38 tiles.
>
> note that there will be some missing tiles on the bottom of the Mediterranean map because it doesn't go as far south. for all the missing tiles, they're in the Sahara, so make them desert tiles.
>
> Then resize to 38x22
>
> Fix invalid cliffs and fix the rivers so they connect
>
> then save it as a new Civ6Map file in ~/.local/share/aspyr-media/Sid Meier's Civilization VI/Saves/WorldBuilder
