# Rules for writing client-facing texts

When writing any **client-facing texts** (content pages, landing and other marketing pages, instructions, interface text, etc.) strictly follow the rules bellow. Interface text has extra rules of its own: see [Interface text](#interface-text).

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
- Avoid bolded lead-in labels (Word: then a sentence)
- Avoid words that doesn't bring any factual meaning: "comprehensive," "robust," "crucial," "navigate," "utilize," "nuanced", etc. Replace them with evidence or drop completely. 
- Remove self-referential asides and meta-commentary like: "Hint:", "Plot twist:" / "Spoiler:", "You already know this, but", "Dressed up as", "The rest of this essay explains...", "Let me walk you through...", "In this section, we'll...", "As we'll see...", "I want to explore..."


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

Interface text is every string a user sees in the product: titles, headings, field labels, buttons, menu items, tooltips, hints, placeholders, empty states, dialogs, confirmations and errors. It counts as client-facing text even though it is written in code.

Interface text names things and actions so the reader can act. It doesn't narrate the screen. Code comments and internal docs explain how things work, often as prose; that voice doesn't belong in the interface, and a string copied from a comment is almost always wrong there.

These rules follow the common practice of UX writing: Microsoft Writing Style Guide, Material Design (Writing), Apple Human Interface Guidelines (Writing), Shopify Polaris content guidelines, GOV.UK style guide, Nielsen Norman Group on microcopy.

### Rules

- Titles, headings and field labels are nouns or noun phrases: "Members", "Contact fields", "Due date".
- Buttons and menu items are a verb with its object: "Add member", "Remove column", "Save report".
- A confirmation button repeats the action it confirms ("Delete", "Remove column"), never "OK" or "Yes".
- Don't caption what the screen already says. A save button saves, and a settings window holds settings. Remove such a caption; don't reword it.
- Add a hint only when without it the reader would make a mistake or miss a consequence: "Tasks move to the next column."
- Don't explain how the system works inside unless the reader needs it to act.
- Don't start a label, caption or tooltip with a pronoun: "Its…", "It…", "This…", "What this…". Name the thing, or drop the text.
- Don't describe a thing in a roundabout way when it has a name: "Contact fields", not "What a contact may say about itself".
- A tooltip on a button says what pressing it does. A tooltip on a status says what the status means, in a few words.
- Instructions use the imperative. Use "you" when a sentence needs a subject: "Choose a folder to sync."
- Put the key word first. People scan an interface; they don't read it.
- An error says what happened and what to do next.
- An empty state says what goes here and how to start.
- One concept, one word, on every screen, in the docs and in exports. Don't switch between synonyms (project and workspace, folder and directory).
- Use sentence case for every label, title and button.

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

## Limitations

This doesn't apply to code comments or internal docs. It does apply to interface strings written in code. 