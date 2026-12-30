# Balanced SpongeBob Mock Case Converters

Give ordinary text the sarcastic, uneven capitalization of the
[Mocking SpongeBob meme](https://knowyourmeme.com/memes/mocking-spongebob) on Know Your Meme.

> I never use sarcasm.  
> i NeVeR uSe sARcAsM.

Type or paste a line to see it change as you write. Hit **Shuffle** for a different
take on the same words, then **Copy text** when it looks right.

## Use it online

[Open the web converter](https://thefreezingchicken.github.io/balanced-spongebob-mocking-case-converter/)

## Use it in your code or terminal

Choose from **dozens of programming and scripting languages** in the
[language index](libraries/README.md). Copy the folder for your language.
Its README explains how to use the library and, where available, its terminal command.

For example, see [Python](libraries/python/README.md) for a line-by-line filter,
[JavaScript](libraries/javascript/README.md) for browser and Node.js imports, or
[PowerShell](libraries/powershell/README.md) for object pipelines.

## Why is it "balanced"?

Some converters switch case after every letter. Others flip a coin for each letter,
so a whole word can easily come out in capitals. This one **remembers the streak**.
The longer a run of uppercase or lowercase letters gets, the less likely it is to continue.

The first letter has a 50/50 chance of being uppercase or lowercase. The next letter
has a 25% chance of matching it. Each repeat halves that probability. When the case changes,
the chance of another match resets to 25%.

Spaces, punctuation, numbers and emoji stay in place without interrupting the streak.

## License

Copyright © 2026 The Freezing Chicken

Licensed under the [GNU Affero General Public License v3.0](https://www.gnu.org/licenses/agpl-3.0.html)
(`AGPL-3.0-only`).
