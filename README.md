# An intro to critical theory

A reading list of 62 texts of critical theory, from Marx, Nietzsche and Freud to Žižek, Fisher and Berlant, in an order meant for a first read.

The texts are grouped into 13 sections. Each one has a year, a step number, a theme and a line on why to read it and where to start.

The page also has:

- a map that places each text by year and section, with lines to the earlier texts on the list that it draws on or argues with (bigger circles are taken up by more texts on the list), and a "Compress years" toggle
- a panel showing what the selected text draws on and what takes it up
- a "read" tick for each text with a progress bar, saved in your browser's localStorage
- search across titles, authors, themes and sections

The format follows Papperoni's annotated reading lists, for example [An Intro to AI](https://papperoni.com.br/lists/bf43c59c-3395-4251-9496-121226d4e573).

## Running it

The site is a single self-contained `index.html` with no build step. Open it in a browser, or serve it from any static host such as GitHub Pages. It loads only Google Fonts from outside.

## Editing the list

The data is the `D` array near the top of the script in `index.html`. Each entry looks like this:

```js
{id:"althusser", s:5, t:"Ideology and Ideological State Apparatuses", a:"Louis Althusser",
 y:1970, th:"Marxism", w:"Why read it…", r:["marx-capital","gramsci","lacan-mirror","freud-dreams"]}
```

The fields are:

- `s`: index into the section names in `S`
- `y`: year of first publication in the original language; add `yd` to display a different label, e.g. `"1929–35"`
- `r`: ids of earlier texts on the list that this one takes up

Step numbers follow the order of the array. The links are editorial judgements, not citation counts.
