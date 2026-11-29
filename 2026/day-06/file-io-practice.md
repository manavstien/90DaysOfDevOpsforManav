# Day 06 – Linux File I/O Practice

## Practice location
`~/devops-lab/day06`

## Commands run and observations

| Command | What it did / what I observed |
|---|---|
| `touch notes.txt` | Created an empty file named `notes.txt`. |
| `ls -l notes.txt` | Confirmed that the file existed. |
| `echo "Day 6 - linux study" > notes.txt` | Wrote the first line and replaced any previous file contents. |
| `echo "learning file redirection" >> notes.txt` | Appended the second line without removing the first. |
| `echo "practising cat head and tail" \\| tee -a notes.txt` | Displayed the third line in the terminal and appended it to the file. |
| `cat notes.txt` | Displayed the complete three-line file. |
| `head -n 2 notes.txt` | Displayed the first two lines. |
| `tail -n 2 notes.txt` | Displayed the last two lines. |

## Final contents of `notes.txt`

```text
Day 6 - linux study
learning file redirection
practising cat head and tail
```

## Key learnings

- `>` creates a file or overwrites all its existing contents.
- `>>` appends content to the end of a file.
- `tee` writes input to a file and displays it in the terminal; `tee -a` appends instead of overwriting.
- `cat` displays the whole file.
- `head -n 2` displays the first two lines.
- `tail -n 2` displays the last two lines.
- Without redirection or a pipe, `echo` prints to the terminal by default.

## Troubleshooting note

An initial attempt to list `notes.txt` returned “No such file or directory” because the file had not yet been created. Running `touch notes.txt` resolved this.

*No passwords, tokens, or other secrets are included in this practice note.*
