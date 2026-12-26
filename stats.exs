# Sets Lepton's numbers on every page of the site, in each page's own
# way of writing them: 86,000; in Vietnamese, Spanish, German, Portuguese,
# Italian, Dutch, Greek, Romanian and Croatian 86.000; in Czech, Swedish,
# Finnish, Polish, Hungarian and Bulgarian 86 000, with a no-break space,
# and in French with a narrow one. Spanish, Polish, Hungarian and
# Bulgarian leave four digits ungrouped (1067).
#
#     elixir stats.exs LINES COMMANDS TESTS RELEASES
#
# They are the elements marked data-stat="lines", "commands", "tests" and
# "releases".
names = ~w(lines commands tests releases)

values =
  case Enum.map(System.argv(), &Integer.parse/1) do
    [_, _, _, _] = parsed when is_list(parsed) ->
      if Enum.all?(parsed, &match?({n, ""} when n >= 0, &1)), do: Enum.map(parsed, &elem(&1, 0)), else: nil

    _ ->
      nil
  end

unless values do
  IO.puts(:stderr, "usage: elixir stats.exs LINES COMMANDS TESTS RELEASES")
  System.halt(1)
end

pages = Path.wildcard(Path.join(__DIR__, "index.html")) ++ Path.wildcard(Path.join(__DIR__, "*/index.html"))

for page <- pages do
  html = File.read!(page)
  [_, lang] = Regex.run(~r/<html lang="([^"]+)"/, html)
  sep = Map.get(%{"vi" => ".", "es" => ".", "de" => ".", "pt-BR" => ".", "it" => ".", "nl" => ".", "el" => ".", "ro" => ".", "hr" => ".", "cs" => "\u00A0", "hu" => "\u00A0", "bg" => "\u00A0", "sv" => "\u00A0", "fi" => "\u00A0", "pl" => "\u00A0", "fr" => "\u202F"}, lang, ",")
  format = fn n when lang in ["es", "pl", "hu", "bg"] and n < 10_000 -> Integer.to_string(n)
    n -> n |> Integer.to_string() |> String.reverse() |> String.graphemes() |> Enum.chunk_every(3) |> Enum.join(sep) |> String.reverse() end

  new =
    Enum.zip(names, values)
    |> Enum.reduce(html, fn {name, n}, html ->
      Regex.replace(~r/(data-stat="#{name}">)[^<]*/, html, "\\g{1}#{format.(n)}")
    end)

  for name <- names, not String.contains?(html, ~s(data-stat="#{name}")), do: IO.puts(:stderr, "#{Path.relative_to(page, __DIR__)}: no #{name}")
  if new != html, do: File.write!(page, new)
  IO.puts("#{Path.relative_to(page, __DIR__)}: #{if new != html, do: "updated", else: "unchanged"}")
end
