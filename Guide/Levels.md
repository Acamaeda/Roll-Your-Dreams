# Levels

Levels are the heart of Roll Your Dreams. To start, make a copy of Template Level.tscn (or an existing level), and
put it in Levels/[Campaign Name]/[Level Name] You can change the names later, and the campaign can just be "[Yourname]'s levels" or something.

Key elements:
	- Level Control. Has a lot of settings that are important to the level.
	- The player: This is the player. Place it where the player starts.
		(You can also replace it with a different player object to change the player character)
	- Zones: A zone is a portion of the level that unlocks when you reach a certain size. For small levels they don't matter a huge amount,
		but you should put all of the Rollables into the "Rollables" of a zone.

## Initial stuff in Level Control

The first thing you need to do is set the level's scale, which is the same as the player's starting size in meters.
If you aren't using an existing map, set map_scale to the same size.
Tip: If the level is getting hard to edit because it's too big, increase level_scale temporarily to shrink it down.

## Building the level
	
Get Rollables from the "Stuff you use" folder and place them into the level under the "Rollables" of a Zone.
Don't drag them into the scene directly or they'll be the wrong size. You can adjust the position and rotation.
You can also duplicate existing objects to save time. While terrain technically doesn't have to be rollable, it's treated the same way.

(Tip! Rotating objects differently can make things seem more natural and varied!)

## Running the level

Right click the tab for the scene at the top of the screen and choose "set as main scene". Then, when you press F5, it will run your level!

## The Player

The Player has various features that can be customized. Anything related to the player's physics and movement will be in the
root "player" node, while things related to rolling up and growing are in the "collector" node.

Collector features:
	- Rollup ratio: How many times bigger the player needs to be than an object to roll it up.
	- Exponent: Affects how much growth you get from Rollables of different sizes. With 3 exponent, a 2-meter object is worth 8 1-meter objects.
	- Growth mult: A flat multiplier to the player's growth.

## Adding features to objects

You can put a Feature as a child of a Rollable to change it in some way. The most important Feature, RollableProperties, lets you modify some basic properties of a Rollable.
For example, if an object is too large to roll up in the level, you should set "include in collection" to false so it's possible to complete the collection for the level.
Also, if a value is left blank it keeps the Rollable's original value.

## Setting up the timer, goals, and other score values

All of this is related to the Level Rules, which has its [own page](Guide/Stuff in levels/Level Rules.md).

You can also set the end-of-level dialogue and give the player a rank for how well they did, read about that [here][own page](Guide/Stuff in levels/Ending.md).

## Making larger levels

The idea of Zones is to break up the level into sections that are unlocked at different sizes, then load in things for that section. Zones have three key parts:
	- Rollables: The stuff that loads when this zone is opened. But remember, things go into a zone if they're VISIBLE from that zone, even if outside it.
	- Barrier: An invisible wall that is removed when the zone is opened. Add CollisionShapes/Polygons to it if you need them to keep the player in
	- Spawnpoint: Sets a new emergency respawn point at the position of this object for the player in case something goes wrong.
	
Properties:
	- Unlock with size: If true, it works how you'd expect. Otherwise, it must be unlocked another way.
	- Size Required: The size the player needs to unlock the zone. If it's zero, the zone is always unlocked.
	- Lowest height: The lowest height of the ground in the zone. (Needed to determine if the player fell off the map)

## More Customization

You can change the song file in LevelControl's "music" 
You can modify the WorldEnvironment and DirectionalLight3D to change the look of the level as a whole a lot.
Particularly you can change the texture of the sky.
