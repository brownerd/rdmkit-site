defmodule Rdmkit.Layers.ElementSheet do
  @moduledoc """
  A page of a type specimen, for HTML: the names of some elements in large type on one
  side, and the elements themselves, set by rdmkit with no classes of their own, on the
  other. `specimen` says which (`Rdmkit.Layers.ElementSheet.Specimens`).

  The last kind, `:index`, is a roll call: every element in the HTML standard, with the
  ones this page doesn't have crossed out (`assets/js/element_sheet.js` looks).
  """
  use Layercaker.Layer,
    type: :element_sheet,
    title: "Element sheet",
    icon: "hero-code-bracket-square",
    description: "HTML elements by name in large type, and set beside it",
    heading: [level: 2, field: :heading],
    fields: [
      tags: [label: "Elements (names, with spaces between)", placeholder: "ul ol li"],
      specimen: [label: "What to show"],
      side: [label: "Names on the", group: "Style", component: :segmented],
      background: [label: "Background", group: "Style"],
      intro: [type: "markdown", label: "Text (optional)"]
    ]

  alias Rdmkit.Layers.ElementSheet.Specimens

  @primary_key false

  embedded_schema do
    field :visibility, Ecto.Enum, values: [:hidden, :visible], default: :visible
    field :heading, :string
    field :tags, :string
    field :intro, :string
    field :specimen, Ecto.Enum, values: [:none | Specimens.names()], default: :none
    field :side, Ecto.Enum, values: [:left, :right], default: :left

    field :background, Ecto.Enum,
      values: [:paper, :bone, :ink, :amber, :blue],
      default: :paper
  end

  def changeset(%__MODULE__{} = layer, params \\ %{}) do
    layer
    |> Ecto.Changeset.cast(
      params,
      [:visibility, :heading, :tags, :intro, :specimen, :side, :background]
    )
    |> Ecto.Changeset.validate_required([:visibility, :specimen, :side, :background])
  end

  # -- rendering ----------------------------------------------------------------

  attr :data, __MODULE__, required: true

  def render(assigns) do
    assigns = assign(assigns, tags: String.split(assigns.data.tags || ""))

    ~H"""
    <section class={[
      "element-sheet__layer",
      "element-sheet__layer--#{@data.background}",
      "element-sheet__layer--#{@data.side}"
    ]}>
      <div class="element-sheet__content sw-grid">
        <p
          :if={@tags != []}
          class={["element-sheet__tags", length(@tags) > 9 && "element-sheet__tags--many"]}
        >
          <%= for tag <- @tags do %>
            <span>{tag}</span>
          <% end %>
        </p>
        <div class="element-sheet__body">
          <h2 :if={present?(@data.heading)} id={Layercaker.Anchors.id(@data.heading)}>
            {@data.heading}
          </h2>
          <div :if={present?(@data.intro)} class="element-sheet__intro">
            {markdown(@data.intro)}
          </div>
          <div :if={@data.specimen != :none} class="element-sheet__specimen">
            <Specimens.specimen name={@data.specimen} />
          </div>
        </div>
      </div>
    </section>
    """
  end

  defp markdown(text), do: text |> Layercaker.Markdown.to_html() |> Phoenix.HTML.raw()

  defp present?(value), do: is_binary(value) and String.trim(value) != ""
end
