defmodule Rdmkit.Layers.GridLab do
  @moduledoc """
  The same article set twice, on the same grid: once in ordinary CSS, once in rdmkit. The
  page counts how many blocks miss the grid in each, with rdmkit's own checker (bln), as
  the visitor's browser laid them out.

  The "before" is in a shadow root (`<template shadowrootmode="open">`), so the site's
  own CSS, rdmkit's included, doesn't reach it. `assets/js/grid_lab.js` does the counting.
  """
  use Layercaker.Layer,
    type: :grid_lab,
    title: "Grid lab",
    icon: "hero-beaker",
    description: "One article set twice, with and without rdmkit, and checked live",
    heading: [level: 2, field: :heading],
    fields: [
      intro: [type: "textarea", rows: 3, label: "Intro (optional)"],
      title: [label: "The article's title"],
      body: [type: "markdown", label: "The article (shown twice)"]
    ]

  @primary_key false

  embedded_schema do
    field :visibility, Ecto.Enum, values: [:hidden, :visible], default: :visible
    field :heading, :string
    field :intro, :string
    field :title, :string
    field :body, :string
  end

  # what most sites start with: 1.5 line height, margins in em, a border or two
  @before_css """
  :host { display: block; line-height: 1.5; }
  h3 { font-size: 2.2em; line-height: 1.2; margin: 0 0 .5em; font-weight: 700; letter-spacing: -.02em; }
  h4 { font-size: 1.3em; line-height: 1.3; margin: 1.4em 0 .4em; }
  p, ul, blockquote { margin: 0 0 1em; }
  ul { padding-left: 1.2em; }
  li { margin-bottom: .3em; }
  blockquote { font-size: 1.2em; line-height: 1.4; border-left: 3px solid; padding-left: .8em; }
  small { font-size: .8em; }
  code { font-family: "IBM Plex Mono", monospace; font-size: .9em; padding: .2em .3em; background: rgb(0 0 0 / .08); }
  """

  def changeset(%__MODULE__{} = layer, params \\ %{}) do
    layer
    |> Ecto.Changeset.cast(params, [:visibility, :heading, :intro, :title, :body])
    |> Ecto.Changeset.validate_required([:visibility])
  end

  # -- rendering ----------------------------------------------------------------

  attr :data, __MODULE__, required: true

  def render(assigns) do
    assigns = assign(assigns, css: @before_css)

    ~H"""
    <section class="grid-lab__layer" data-grid-lab>
      <div class="grid-lab__content">
        <header class="sw-grid">
          <h2
            :if={present?(@data.heading)}
            id={Layercaker.Anchors.id(@data.heading)}
            class="sw-display grid-lab__heading"
          >
            {@data.heading}
          </h2>
          <p :if={present?(@data.intro)} class="grid-lab__intro">{@data.intro}</p>
        </header>
        <div class="grid-lab__sheets">
          <div class="grid-lab__sheet">
            <p class="grid-lab__label">
              <span>Ordinary CSS</span>
              <output class="grid-lab__score" data-grid-lab-score="before"></output>
            </p>
            <%!-- rdm-snap: rounded up to whole rows, so what it holds can't push the page off --%>
            <div
              class="grid-lab__page rdm-snap"
              data-grid-lab-page="before"
              data-rdm="up"
              data-bln-skip
            >
              <template shadowrootmode="open">
                <style>
                  <%= Phoenix.HTML.raw(@css) %>
                </style>
                <h3>{@data.title}</h3>
                {markdown(@data.body)}
              </template>
            </div>
          </div>
          <div class="grid-lab__sheet">
            <p class="grid-lab__label">
              <span>With rdmkit</span>
              <output class="grid-lab__score" data-grid-lab-score="after"></output>
            </p>
            <div class="grid-lab__page" data-grid-lab-page="after" data-rdm-lists="indented">
              <h3>{@data.title}</h3>
              {markdown(@data.body)}
            </div>
          </div>
        </div>
      </div>
    </section>
    """
  end

  defp markdown(text), do: text |> Layercaker.Markdown.to_html() |> Phoenix.HTML.raw()

  defp present?(value), do: is_binary(value) and String.trim(value) != ""
end
