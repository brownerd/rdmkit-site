defmodule Rdmkit.Layers.TypeLessonTest do
  use ExUnit.Case, async: true

  import Phoenix.LiveViewTest, only: [rendered_to_string: 1]

  alias Rdmkit.Layers.TypeLesson

  @params %{
    "steps" => [
      %{
        "heading" => "Sample heading",
        "before" => "Some **bold** text",
        "action" => "spacing",
        "button" => "Sample button"
      },
      %{"heading" => "Voices", "action" => "face"},
      %{"heading" => "No button", "action" => "none", "button" => "Unused"}
    ]
  }

  test "a button for each action, and one for each typeface" do
    changeset = TypeLesson.changeset(%TypeLesson{}, @params)
    assert changeset.valid?

    document =
      changeset
      |> Ecto.Changeset.apply_changes()
      |> Layercaker.Layer.render()
      |> rendered_to_string()
      |> LazyHTML.from_fragment()

    assert count(document, ".type-lesson__step") == 3
    assert count(document, "[data-type-lesson-action]") == 1
    assert count(document, "[data-type-lesson-action=spacing][aria-pressed=false]") == 1
    assert count(document, "[data-type-lesson-face]") == 3
    assert count(document, ".type-lesson__prose strong") == 1
  end

  test "a step's picture is a picture" do
    params = %{"steps" => [%{"image_path" => "/images/pylons.pdf"}]}
    refute TypeLesson.changeset(%TypeLesson{}, params).valid?
  end

  test "is registered" do
    assert :type_lesson in Rdmkit.Layers.types()
  end

  defp count(document, selector), do: document |> LazyHTML.query(selector) |> Enum.count()
end
