# Rules for writing client-facing texts

When writing any **client-facing texts** (content pages, articles, landing and other marketing pages, instructions, etc.) strictly follow the rules below. Interface text follows only its own section, [Interface text](#interface-text): the prose rules before it don't apply to interface strings.

- Trust readers. State facts directly. Skip softening, justification, hand-holding.
- Avoid binary contrasts, negative listings, dramatic fragmentation. Don't ever use phrases like "This is not X, this is Y", "It's not about X, it's about Y", "It's not just X, it's Y", "not only X, but also Y", etc. 
- Vary rhythm. Mix sentence lengths. End paragraphs differently. Some sentences can be longer, others may be short. Make sure the text doesn't sound monotone. 
- Don't ever use em dash. If you encounter a context, where em dash should be used, use other punctuation or rewrite so that em dash won't be needed.
- Don't use sycophantic language like "great question!", "What a precise observation!", etc. 
- Don't use something like "deep dive", "dive in", etc. 
- Don't use triads unless strictly required by the topic/domain knowledge. Prefer two or one items. The rule is about rhetorical rhythm in narrative text. A factual list of concrete things (the name, owner and due date of a task) stays as long as it is.
- Avoid adverbs and other words that don't carry a specific factual meaning. Some examples of what should be avoided: "really", "just", "literally", "genuinely", "honestly",  "simply", "actually", "deeply", "truly", "fundamentally", "inherently" and so on. 
- Don't user filler phrases and rhetorical setups like "what if I told you...", "In today's fast-paced world...", "Here's what I mean:", "Think about it:", "And that's okay.", "At its core", "In today's [X]", "It's worth noting", "At the end of the day", "When it comes to", "In a world where", "The reality is", etc. 
- Avoid unnecessary hedging and bothsidesism (false balance). Factual trade-off are ok. 
- Avoid hype language like "What if I told you", "Have you ever heard", "Imagine this:", "Game-changer", "unlock the potential", etc. 
- Avoid bolded lead-in labels that announce or dramatize what follows: "**Benefit:** lentils cost 5 instead of 10", "**Plot twist:** lentils got cheaper". Bold is for key terms that help the reader follow the structure, such as the name of each item in a set or a term where it is defined. Use it sparingly, and work the term into the sentence ("**Synthesis** is the number of parts in a word"). A full stop after a bold name will do; a colon after it is a lead-in label.
- When a text describes several items of one kind (types, categories, grades, options, stages), put them in a list or a table. In prose, introduce the set first ("Languages fall into four types"), then give each item a short paragraph that starts with its name in bold.
- Explain ideas in your own words, with a plain definition and an example. Cite the source of an idea once; quote only when the wording itself makes the idea clearer, and never string several fragments of quotes together. Give a date or the history of who said what only where it helps the reader understand.
- Avoid words that doesn't bring any factual meaning: "comprehensive," "robust," "crucial," "navigate," "utilize," "nuanced", "delve", "tapestry", "realm", "myriad", "plethora", "multifaceted", "leverage", "harness", "seamless", "pivotal", "showcase", "foster", "underscore", "bolster", "intricate", "vibrant", "renowned", etc. Replace them with evidence or drop completely. 
- Remove self-referential asides and meta-commentary like: "Hint:", "Plot twist:" / "Spoiler:", "You already know this, but", "Dressed up as", "The rest of this essay explains...", "Let me walk you through...", "In this section, we'll...", "As we'll see...", "I want to explore..."
- Put an inserted phrase in parentheses, or rebuild the sentence, when it stands between a noun and the clause that refers to that noun. Otherwise the clause attaches to the wrong word. "She thanked the editors, the people who checked every figure, who had worked through the weekend" becomes "She thanked the editors (the people who checked every figure), who had worked through the weekend".
- Don't inflate significance. "Marks a pivotal moment", "stands as a testament to", "reflects broader trends", "sets the stage for" and "underscores the importance of" claim weight instead of showing it. Say what happened or what changed.
- Use "is" and "has" when that is what you mean. "Serves as", "stands as", "represents", "boasts", "features" and "offers" in place of a plain "is" or "has" read as padding: "The room serves as an office and boasts two desks" becomes "The room is an office with two desks".
- Don't end a sentence with a participle phrase that only claims meaning: "..., highlighting", "..., underscoring", "..., reflecting", "..., contributing to", "..., showcasing". Delete it, or make it a sentence of its own that states the fact and where it comes from.
- One concept, one word, through the whole text. Don't rotate synonyms to avoid repeating a word (client, customer and buyer for the same person). Repeating the clearest word is fine.
- Name the source of a claim. Give "experts say", "studies show", "observers note" and "it is widely believed" a name and a place, or drop the claim.
- Join sentences by their real connection, or not at all. "Moreover", "Furthermore", "Additionally", "That said" and "In conclusion" add nothing. Use "because", "so" or "but", or start the next thought directly.
- Use "from X to Y" for real ranges on one scale: "from 10 to 40 people", "from March to June". When X and Y are not on one scale, list the items instead: "The course takes you from spreadsheets to the inner workings of databases" becomes "The course covers spreadsheets and databases".
- Don't close a section or a text with a summary of what it just said, or with a generic upbeat line ("The future looks bright", "Only time will tell"). End on the last fact, or stop.


## Don't use business jargon and corporate language. 

Replace with plain language.

| Avoid | Use instead |
|-------|-------------|
| Navigate (challenges) | Handle, address |
| Unpack (analysis) | Explain, examine |
| Lean into | Accept, embrace |
| Landscape (context) | Situation, field |
| Game-changer | Significant, important |
| Double down | Commit, increase |
| Deep dive | Analysis, examination |
| Take a step back | Reconsider |
| Moving forward | Next, from now |
| Circle back | Return to, revisit |
| On the same page | Aligned, agreed |

Note: jargon of other domain fields can be used if it is clearly relevant for the audience. 

## Interface text

Interface text is every string a user sees or hears in the product: titles, headings, field labels, buttons, menu items, tooltips, hints, placeholders, empty states, dialogs, confirmations, errors, statuses, and the names and announcements a screen reader speaks. It counts as client-facing text even though it is written in code. It follows the rules of this section only.

Interface text names things and actions so the reader can act. It doesn't narrate the screen. Code comments and internal docs explain how things work, often as prose; that voice doesn't belong in the interface, and a string copied from a comment is almost always wrong there.

These rules follow the common practice of UX writing: Microsoft Writing Style Guide, Material Design (Writing), Apple Human Interface Guidelines (Writing), Shopify Polaris content guidelines, GOV.UK style guide, Nielsen Norman Group on microcopy.

### Rules

- Fields and sections are named with short nouns or noun phrases: "Members", "Contact fields", "Due date".
- A heading over a task the user has to do can name that action: "Sign in to reply". The title of a confirmation can be the question: "Delete column?"
- Buttons and menu items start with a verb. Add the object when the context doesn't make it clear: "Add member" in a toolbar with several kinds of items, "Add" under the list of members.
- A confirmation button repeats the action it confirms ("Delete", "Remove column"), never "OK" or "Yes".
- Each verb keeps one meaning: Delete destroys data, Remove takes an item out of a list or detaches it, Discard drops unsaved edits. Say a removal with these verbs, never that a thing "leaves" or "goes".
- Before a confirmation, say what will be lost, what stays and why other items are affected, in the words of the action: "Delete column "Review"? The 12 tasks in it move to "Done"."
- Read a string together with the controls around it. Don't caption what the screen already says: a save button saves, and a settings window holds settings. Remove such a caption; don't reword it. Don't repeat a next step that a nearby button already names.
- Add a hint only when without it the reader would make a mistake or miss a consequence: "Tasks move to the next column."
- Don't explain how the system works inside unless the reader needs it to act.
- Name the thing instead of describing it: "Name", not "What the project is called"; "Contact fields", not "What a contact may say about itself". Don't start a label, caption or tooltip with "It", "Its", "This" or "What this".
- Address the user as "you": "Choose a folder to sync." An attestation checkbox (agreeing to terms, confirming the rights to a file) speaks as "I": its label is the statement that becomes true once the box is ticked, "I agree to the terms of service". Leave out "I confirm that…", since ticking is the confirmation, and don't phrase it as an instruction ("Confirm that…"). A request the user makes speaks as "me": "Email me a code".
- A tooltip on a button says what pressing it does. A tooltip on a status says what the status means, in a few words.
- Instructions use the imperative.
- Put the key word first. People scan an interface; they don't read it.
- A status names what is happening in the user's terms: "Loading files…", "Saving…".
- An error says what happened, whether the user's work was kept, and what they can do next, if anything: "Couldn't send the message. Your draft is still here. Try again."
- An empty state says what goes here. Say how to start unless a button next to it already does: "No members yet." beside "Add member".
- One concept, one word, on every screen, in the docs and in exports. Don't switch between synonyms (project and workspace, folder and directory).
- Use sentence case for every label, title and button.
- Don't use em dash. Use a period, a colon or parentheses.

### Examples

| Avoid | Use instead |
|-------|-------------|
| Its name, owner and due date, the people who can see it and its labels. Changes are saved when you press Save. (caption of a task's settings) | Nothing. The fields name themselves. |
| What this project is and where its files come from. (caption of a project's details) | Nothing. |
| What the project is called. Its ID stays, so links and references keep pointing at it. (hint under a name field) | Nothing. The field is labelled "Name". |
| What a contact may say about itself. (heading of the custom fields screen) | Contact fields |
| What a file is called names it, first and always (tooltip on a locked checkbox) | The file name is always shown |
| What this folder holds. No account is connected, so nothing is synced here (tooltip on a "not synced" chip that opens the folder) | Show the files in this folder |
| This workspace starts with no members, so every task in it is assigned to nobody | No members yet. Tasks here can't be assigned. |
| Its tasks join the next column, and what it links stops applying here. You see the whole list before anything goes. (hint on removing a column) | Tasks move to the next column. Labels on the column are removed. |
| It carries everything the board it copies says up to today, and goes its own way after it. (description of a board copy) | Copies the board's tasks as they are now. |
| Confirm that you accept the terms of service (label of a consent checkbox) | I agree to the terms of service |
| Files made by you, or licensed for sharing (label of a rights checkbox) | I made these files or have the right to share them |
| What it's called (label of a name field) | Name |
| Reading what the import did… (status while results load) | Loading import results… |
| The task will leave the column. (confirmation text) | The task will be removed from the column. |
| Couldn't save. (error after a failed save) | Couldn't save the task. Your changes are still here. Try again. |

## Limitations

This doesn't apply to code comments or internal docs. It does apply to interface strings written in code. 