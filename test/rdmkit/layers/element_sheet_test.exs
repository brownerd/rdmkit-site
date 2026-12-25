defmodule Rdmkit.Layers.ElementSheetTest do
  use ExUnit.Case, async: true

  import Phoenix.LiveViewTest, only: [rendered_to_string: 1]

  alias Rdmkit.Layers.ElementSheet
  alias Rdmkit.Layers.ElementSheet.Specimens

  test "every specimen renders, with a name on its layer" do
    for name <- Specimens.names() do
      document = render(%{"specimen" => to_string(name), "heading" => "Sample", "tags" => "a b"})

      assert count(document, ".element-sheet__tags > span") == 2, "#{name}"
      assert count(document, ".element-sheet__body > h2") == 1, "#{name}"
      assert count(document, ".element-sheet__specimen > *") > 0, "#{name}"
    end
  end

  test "every field in the specimens has a label" do
    for name <- Specimens.names(),
        document = render(%{"specimen" => to_string(name)}),
        id <-
          document |> LazyHTML.query("input[id], select, textarea") |> LazyHTML.attribute("id") do
      assert count(document, "label[for='#{id}']") == 1, id
    end
  end

  test "is registered" do
    assert :element_sheet in Rdmkit.Layers.types()
  end

  defp render(params) do
    changeset = ElementSheet.changeset(%ElementSheet{}, params)
    assert changeset.valid?

    changeset
    |> Ecto.Changeset.apply_changes()
    |> Layercaker.Layer.render()
    |> rendered_to_string()
    |> LazyHTML.from_fragment()
  end

  defp count(document, selector), do: document |> LazyHTML.query(selector) |> Enum.count()
end
