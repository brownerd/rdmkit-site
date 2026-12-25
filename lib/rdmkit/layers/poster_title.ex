defmodule Rdmkit.Layers.PosterTitle do
  @moduledoc """
  A page's title as a poster: one word in very large type, broken over several lines, on
  amber, with a photo printed into the color. Each line is a whole number of rows tall.
  """
  use Layercaker.Layer,
    type: :poster_title,
    title: "Poster title",
    icon: "hero-photo",
    description: "The page's title in very large type, over a photo on amber",
    heading: [level: 1, field: :heading, subtitle: :subtitle],
    decorative: [:image_path],
    fields: [
      heading: [label: "Title (one word; put / where it breaks)", placeholder: "type/set/ting"],
      subtitle: [label: "Line below it (markdown, optional)"]
    ]

  @primary_key false

  embedded_schema do
    field :visibility, Ecto.Enum, values: [:hidden, :visible], default: :visible
    field :heading, :string, default: ""
    field :subtitle, :string
    field :image_path, :string
  end

  def changeset(%__MODULE__{} = layer, params \\ %{}) do
    layer
    |> Ecto.Changeset.cast(params, [:heading, :subtitle, :image_path])
    |> Layercaker.Schema.Layers.ListItem.validate_image(:image_path)
    # a page needs its h1: the page title can't be hidden
    |> Ecto.Changeset.put_change(:visibility, :visible)
  end

  # -- rendering ----------------------------------------------------------------

  attr :data, __MODULE__, required: true

  def render(assigns) do
    assigns = assign(assigns, lines: String.split(assigns.data.heading || "", "/", trim: true))

    ~H"""
    <section class="poster-title__layer">
      <img :if={present?(@data.image_path)} class="poster-title__image" src={@data.image_path} alt="" />
      <h1 id={Layercaker.Anchors.id(Enum.join(@lines))} class="poster-title__heading">
        <span :for={line <- @lines} class="poster-title__line">{line}</span>
      </h1>
      <div :if={present?(@data.subtitle)} class="poster-title__subtitle">
        {markdown(@data.subtitle)}
      </div>
    </section>
    """
  end

  defp markdown(text), do: text |> Layercaker.Markdown.to_html() |> Phoenix.HTML.raw()

  defp present?(value), do: is_binary(value) and String.trim(value) != ""
end
