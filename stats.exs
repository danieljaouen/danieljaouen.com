# Sets Lepton's numbers on every page of the site, in each page's own
# way of writing them (86,000; in Vietnamese, Spanish, German,
# Portuguese and Italian 86.000; in French 86 000, with a narrow no-break
# space):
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
  sep = Map.get(%{"vi" => ".", "es" => ".", "de" => ".", "pt-BR" => ".", "it" => ".", "fr" => "\u202F"}, lang, ",")
  format = fn n -> n |> Integer.to_string() |> String.reverse() |> String.graphemes() |> Enum.chunk_every(3) |> Enum.join(sep) |> String.reverse() end

  new =
    Enum.zip(names, values)
    |> Enum.reduce(html, fn {name, n}, html ->
      Regex.replace(~r/(data-stat="#{name}">)[^<]*/, html, "\\g{1}#{format.(n)}")
    end)

  for name <- names, not String.contains?(html, ~s(data-stat="#{name}")), do: IO.puts(:stderr, "#{Path.relative_to(page, __DIR__)}: no #{name}")
  if new != html, do: File.write!(page, new)
  IO.puts("#{Path.relative_to(page, __DIR__)}: #{if new != html, do: "updated", else: "unchanged"}")
end
