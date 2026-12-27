# End of Levels

The End of Level node, under Level Control, where you set up the dialogue at the end
of the level, with different ranks and dialogues depending on how well they did.

The ending dialogue plays in this order:
	- Intro Dialogue
	- Rank Dialogue (for the rank the player got)
	- Other Dialogue
	- Final Dialogue (for the rank)

These use the event system, but for most cases, you can just use the ShowDialogue actions that are already there.
Just click on the thing that says "Array" and you can add a line of text for each dialogue popup.
	
## Ranks

Ranks are the different grades/types of ending/etc the player can get for how well they did.
E.g. "A-rank" + "You did a great job!"

Ranks should be ordered from best to worst, and they have these properties:
	- Rank name: What is displayed as what the player got, e.g. "A" or "Gold"
	- Perfect Clear: Check this for an ending that is reached by triggering a "perfect clear ending"
	- Score threshold: The score required for this rank
	- Mode: How the player's score needs to compare to the threshold, does it need to be greater than or less than it?
