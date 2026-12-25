defmodule Rdmkit.Layers.MarkHero do
  @moduledoc """
  The homepage's title: the RDMKIT mark across the page, a very large heading, and a list
  of what's in the kit.
  """
  use Layercaker.Layer,
    type: :mark_hero,
    title: "Mark hero",
    icon: "hero-bars-3-bottom-left",
    description: "The homepage's title, under the RDMKIT mark",
    heading: [level: 1, field: :heading, subtitle: :subtitle],
    fields: [
      heading: [label: "Heading (the page's h1)"],
      subtitle: [type: "textarea", rows: 3, label: "Text beside it (optional)"],
      specs: [
        type: "textarea",
        rows: 5,
        label: "Specs (optional; one per line, shown in capitals with slashes between)"
      ],
      command: [label: "Command to copy (optional)", placeholder: "npm i …"],
      button_label: [label: "Button text (optional)", group: "Button"],
      button_url: [label: "Button link", link: true, group: "Button"]
    ]

  @primary_key false

  embedded_schema do
    field :visibility, Ecto.Enum, values: [:hidden, :visible], default: :visible
    field :heading, :string, default: ""
    field :subtitle, :string
    field :specs, :string
    field :command, :string
    field :button_label, :string
    field :button_url, :string
  end

  def changeset(%__MODULE__{} = layer, params \\ %{}) do
    layer
    |> Ecto.Changeset.cast(
      params,
      [:heading, :subtitle, :specs, :command, :button_label, :button_url]
    )
    # a page needs its h1: the page title can't be hidden
    |> Ecto.Changeset.put_change(:visibility, :visible)
  end

  # -- rendering ----------------------------------------------------------------

  attr :data, __MODULE__, required: true

  def render(assigns) do
    assigns = assign(assigns, specs: lines(assigns.data.specs))

    ~H"""
    <section class="mark-hero__layer">
      <div class="mark-hero__mark" aria-hidden="true"></div>

      <div class="mark-hero__content sw-grid">
        <h1 id={Layercaker.Anchors.id(@data.heading)} class="mark-hero__heading">
          {@data.heading}
        </h1>
        <p :if={@specs != []} class="mark-hero__specs">
          <%= for {spec, i} <- Enum.with_index(@specs) do %>
            <span :if={i > 0} aria-hidden="true"> / </span>{spec}
          <% end %>
        </p>
        <div class="mark-hero__side">
          <p :if={present?(@data.subtitle)} class="mark-hero__subtitle">{@data.subtitle}</p>
          <p :if={present?(@data.command)} class="mark-hero__command">
            <code>{@data.command}</code>
          </p>
          <a
            :if={present?(@data.button_label) and present?(@data.button_url)}
            href={@data.button_url}
            class="sw-button"
          >
            {@data.button_label}
          </a>
        </div>
      </div>
    </section>
    """
  end

  defp lines(text), do: text |> to_string() |> String.split("\n", trim: true)

  defp present?(value), do: is_binary(value) and String.trim(value) != ""
end
