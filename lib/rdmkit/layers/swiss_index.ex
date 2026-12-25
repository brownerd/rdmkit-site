defmodule Rdmkit.Layers.SwissIndex do
  @moduledoc """
  A programme, like the one on a theatre poster: a very large heading, then a ruled row
  for each item with its number, its name in large type, and its details beside it. The
  rules are painted, so they take no height and every line stays on the grid.
  """
  use Layercaker.Layer,
    type: :swiss_index,
    title: "Swiss index",
    icon: "hero-list-bullet",
    description: "A numbered programme with a ruled row for each item",
    heading: [level: 2, field: :heading],
    fields: [
      intro: [type: "textarea", rows: 3, label: "Intro (optional)"],
      items: [
        item_label: "Item",
        max: 24,
        noun: "items",
        fields: [
          name: [placeholder: "vrt"],
          title: [label: "What it is", placeholder: "The grid"],
          keys: [label: "Keys (optional)", placeholder: ",,"],
          body: [type: "markdown"],
          url: [label: "Link (optional)", link: true]
        ]
      ]
    ]

  @primary_key false

  embedded_schema do
    field :visibility, Ecto.Enum, values: [:hidden, :visible], default: :visible
    field :heading, :string
    field :intro, :string
    embeds_many :items, Rdmkit.Layers.SwissIndex.Item, on_replace: :delete
  end

  def changeset(%__MODULE__{} = layer, params \\ %{}) do
    layer
    |> Ecto.Changeset.cast(params, [:visibility, :heading, :intro])
    |> Ecto.Changeset.validate_required([:visibility])
    |> Ecto.Changeset.cast_embed(:items, sort_param: :items_sort, drop_param: :items_drop)
    |> Layercaker.Layer.validate_limit(__MODULE__, :items)
  end

  # -- rendering ----------------------------------------------------------------

  attr :data, __MODULE__, required: true

  def render(assigns) do
    ~H"""
    <section class="swiss-index__layer">
      <div class="swiss-index__content">
        <header class="sw-grid">
          <h2
            :if={present?(@data.heading)}
            id={Layercaker.Anchors.id(@data.heading)}
            class="sw-display swiss-index__heading"
          >
            {@data.heading}
          </h2>
          <p :if={present?(@data.intro)} class="swiss-index__intro">{@data.intro}</p>
        </header>
        <ol :if={@data.items != []} class="swiss-index__items">
          <li :for={{item, i} <- Enum.with_index(@data.items, 1)} class="swiss-index__item sw-grid">
            <span class="swiss-index__number" aria-hidden="true">{pad(i)}</span>
            <h3 :if={present?(item.name)} class="swiss-index__name">
              <a :if={present?(item.url)} href={item.url}>{item.name}</a>
              <%= if !present?(item.url) do %>
                {item.name}
              <% end %>
            </h3>
            <p class="swiss-index__title">
              {item.title}
              <kbd :if={present?(item.keys)}>{item.keys}</kbd>
            </p>
            <div :if={present?(item.body)} class="swiss-index__body">{markdown(item.body)}</div>
          </li>
        </ol>
      </div>
    </section>
    """
  end

  defp pad(number), do: number |> to_string() |> String.pad_leading(2, "0")

  defp markdown(text), do: text |> Layercaker.Markdown.to_html() |> Phoenix.HTML.raw()

  defp present?(value), do: is_binary(value) and String.trim(value) != ""
end
