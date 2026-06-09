# 2026-06-09

I don't know how other CYOA developers start their game design, but in my case, whether I am aiming to make a game development method/tool/strategy for educators or prepping myself for a harness engineering md file, it was important for me to have an understanding of the barebone story structure and unique constraints. Writing a story is important, but I also need to figure out what can be exactly used in that story to make it more entertaining. 

These are some considerations/constraints that I have identified. Details can be found on the figure at the end of this journal.
- Design around graph structure
- Design around orienteering
- Design around GenAI

As mentioned previously, the painpoint of making CYOA-style educational material is in the bulk. That is because one can write a story with a maximum of 2047 nodes for a seemingly benign 10-level story. A game cannot be too laborious, so it is not ideal to go for a perfect binary tree; however, having a GenAI would really help supplement nodes with its text generation capability.

The orienteering framework is something that I am actively trying to adopt, especially to collect data consistently if this were to be ever turned into a user study. In that user study, I won't be expecting players to do a loop. Thinking about the game under this framework has made me realize an important aspect: having a skewed tree structure for practial reasons would penalize most attempts at exploration, so the tree should as balanced as possible.

Players can play this game as an RPG, but this game is not intended as an RPG. Each story tree should be relevant to each user identity, and the tree should remain fixed for the entireity of the play once the player has provided the initial input. To what degree would I be able to implement that kind of system is what I am essentially trying to figure out through this project.

I began watching videos of custom-building gaming PCs. ... Yes, I have zero funding, but most Steam games require a Windows machine with a GPU!! And most new large-language model-related software now assume that the user has a GPU-loaded machine. It has been about 15 years since I have had a personal Windows machine and I have never really had the most game-enabling machines anyways, so my grasp on the normality in the Windows ecosystem is weak. Is it now normal to have a Windows machine with a GPU? I am not trying to make a game that requires a GPU, but yeah I am rethinking about tools at hand. A gaming PC is an interesting concept; one can have console systems to play some major games specially developed for that system, but to take advantage of the keyboard, mouse, and most interactive systems afforded by a computer, one must have an entire PC with regular functionalities. Amusing, amusing.

![2026-06-09 Design Considerations](./journals/images/2026-06-09_Design_Considerations.png)
