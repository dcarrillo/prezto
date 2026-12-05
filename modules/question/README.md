# Question

Press `?` at an empty shell prompt to open `AI>`. Press Enter to submit the
question or Ctrl-C to cancel. On a non-empty command line, `?` is inserted as
usual.

Add `question` to the `pmodule` list in `${ZDOTDIR:-$HOME}/.zpreztorc`.
The default command uses OpenCode's `plan` agent and the `deepseek/deepseek-flash`
model. To switch agents or use another CLI, set the `command` style. List the
executable and each fixed argument separately; the module appends the question
as one final argument.

```zsh
zstyle ':prezto:module:question' command \
  opencode run --agent build --model 'deepseek/deepseek-flash' --
```

Run the same `zstyle` command in your current shell to switch immediately.
