source (path dirname (status filename))/helpers.fish

function first_line
  set -g CMD_DURATION 123
  set -g theme_display_git no
  set -g theme_display_rust no
  set -g theme_display_ruby no
  set -g theme_display_virtualenv no
  set -g theme_display_node no
  set -g theme_display_pwd_on_second_line yes
  set -l lines (fish_prompt | string replace -ra '\e\[[^m]*m|\e\(B' '')
  echo $lines[1]
end

function describe_command_duration
  function before_all
    start_spec
  end

  function after_each
    end_test
  end

  function after_all
    end_spec
  end

  function it_shows_the_default_glyph_before_the_time
    start_test
    assert_equal '[] … 0.123s ' "$(first_line)"
  end

  function it_shows_the_glyph_that_is_set
    start_test
    set -g theme_command_duration_glyph ⚡️
    assert_equal '[] ⚡️ 0.123s ' "$(first_line)"
  end

  function it_prints_a_glyph_with_percent_and_backslash_as_it_is
    start_test
    set -g theme_command_duration_glyph '%s\n'
    assert_equal '[] %s\n 0.123s ' "$(first_line)"
  end

  function it_shows_no_glyph_when_the_value_is_empty
    start_test
    set -g theme_command_duration_glyph ''
    assert_equal '[] 0.123s ' "$(first_line)"
    set -g theme_command_duration_glyph
    assert_equal '[] 0.123s ' "$(first_line)"
  end

  function it_shows_the_time_of_day_without_glyph_when_the_duration_is_on_the_right
    start_test
    write_program $work/bin/date 'echo 12:34:56'
    set -g theme_display_command_duration_in_right_prompt yes
    set -g theme_command_duration_glyph ⚡️
    assert_equal '[] 12:34:56 ' "$(first_line)"
  end
end
