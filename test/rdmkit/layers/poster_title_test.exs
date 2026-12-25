defmodule Rdmkit.Layers.PosterTitleTest do
  use ExUnit.Case, async: true

  import Phoenix.LiveViewTest, only: [rendered_to_string: 1]

  alias Rdmkit.Layers.PosterTitle

  test "one h1, a line for each part, and read as one word" do
    document =
      %PosterTitle{}
      |> PosterTitle.changeset(%{"heading" => "type/set/ting", "subtitle" => "~~most~~ every"})
      |> Ecto.Changeset.apply_changes()
      |> Layercaker.Layer.render()
      |> rendered_to_string()
      |> LazyHTML.from_fragment()

    assert document |> LazyHTML.query("h1 .poster-title__line") |> Enum.count() == 3
    assert document |> LazyHTML.query("h1") |> LazyHTML.text() |> String.trim() == "typesetting"
    assert document |> LazyHTML.query(".poster-title__subtitle del") |> Enum.count() == 1
  end

  test "is registered" do
    assert :poster_title in Rdmkit.Layers.types()
  end
end
