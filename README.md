## Scorphish

Compact. Sufficient.

![scorphish](https://user-images.githubusercontent.com/2112697/60178902-def52b80-97f2-11e9-961d-0f7c115ccc49.png)

Requires fish 3.5 or later.

### Left prompt

Abbreviated path, Ruby version and gemset, Python version and virtualenv, Rust
version, NodeJS version, Git information and last command execution time.

#### Git information:

The branch is shown with its folders shortened: `feature/prompt-tests` shows
as `f/prompt-tests`.

```
‹f/prompt-tests*!+1-2›       * uncommitted, !+1-2: 1 ahead, 2 behind upstream
‹:5b179d5›                   detached head
‹v1.2.0:5b179d5›             detached head on a tag
‹f/prompt-tests|rebase 2/5›  rebase in progress, step 2 of 5
```

The operation in progress can be `rebase`, `merge`, `cherry-pick`, `revert`,
`am` or `bisect`.

#### Configuration:

The following options can be added to `~/.config/fish/conf.d/omf.fish` to change
the appearance and behavior of left prompt.

 * To display current Rust version:

```fish
set -g theme_display_rust yes
```

 * To display current Node version:

```fish
set -g theme_display_node yes
```

> Note: Node version may be lazy loaded depending on which nvm plugin you're
> using

 * To display current working directory on a second line:

```fish
set -g theme_display_pwd_on_second_line yes
```

 * To display Git information on the first line:

```fish
set -g theme_display_git_on_first_line yes
```

 * To display command duration in right prompt and current time in its
   place on the left:

```fish
set -g theme_display_command_duration_in_right_prompt yes
```

 * To change the glyph before the time the last command took (`…` by
   default; an empty value removes it):

```fish
set -g theme_command_duration_glyph ⚡️
```

 * To omit only dirty status of current local Git repository and have
   a faster prompt:

```fish
set -g theme_display_git_dirty no
```

 * To omit information of current Git repository altogether:

```fish
set -g theme_display_git no
```

 * To omit current Ruby version and gemset:

```fish
set -g theme_display_ruby no
```

 * To omit current Python version and virtualenv:

```fish
set -g theme_display_virtualenv no
```

### Right prompt

Last command's exit code and current time

#### Configuration:

 * To hide the right prompt:

```fish
set -g theme_display_right_prompt no
```

### Tests

The tests use `fish-spec`, which comes with Oh My Fish. Run them from the
theme's folder with:

```fish
fish-spec tests/*_spec.fish
```

### Acknowledgments

This theme is based on Zish and Coffeandcode themes, many thanks to their
authors!

Enjoy!
