defmodule Rdmkit.Layers.TypeLesson do
  @moduledoc """
  A page that starts out badly set, and that the reader fixes a button at a time: space
  between the paragraphs, headings that look like headings, a shorter line, and at last
  the grid. A bar at the top counts the blocks of text that miss the grid, live.

  What each button fixes is its step's `action`. The page as it should be is plain CSS;
  what's wrong with it is in the same file under `@media (scripting: enabled)`, so without
  JavaScript, and in the editor's preview, the page is simply well set.
  `assets/js/type_lesson.js` does the rest.
  """
  use Layercaker.Layer,
    type: :type_lesson,
    title: "Type lesson",
    icon: "hero-cursor-arrow-rays",
    description: "A badly set page the reader fixes, a button at a time",
    fields: [
      steps: [
        item_label: "Step",
        max: 14,
        noun: "steps",
        fields: [
          heading: [placeholder: "Things are a tad better"],
          subheading: [label: "Second line (optional)"],
          before: [type: "markdown", label: "Text before the button"],
          alt: [
            label: "Alt text",
            placeholder: "What the image shows, for people who can't see it"
          ],
          action: [label: "What the button does"],
          button: [label: "Button text", placeholder: "Add some space"],
          after: [type: "markdown", label: "Text after the button"]
        ]
      ]
    ]

  @primary_key false

  embedded_schema do
    field :visibility, Ecto.Enum, values: [:hidden, :visible], default: :visible
    embeds_many :steps, Rdmkit.Layers.TypeLesson.Step, on_replace: :delete
  end

  def changeset(%__MODULE__{} = layer, params \\ %{}) do
    layer
    |> Ecto.Changeset.cast(params, [:visibility])
    |> Ecto.Changeset.validate_required([:visibility])
    |> Ecto.Changeset.cast_embed(:steps, sort_param: :steps_sort, drop_param: :steps_drop)
    |> Layercaker.Layer.validate_limit(__MODULE__, :steps)
  end

  # -- rendering ----------------------------------------------------------------

  attr :data, __MODULE__, required: true

  def render(assigns) do
    ~H"""
    <section class="type-lesson type-lesson__layer" data-type-lesson>
      <div class="type-lesson__bar" data-bln-skip>
        <span class="type-lesson__score" data-type-lesson-score role="status"></span>
        <button type="button" data-type-lesson-all>Fix everything</button>
      </div>
      <div class="type-lesson__body" data-type-lesson-body>
        <div :for={step <- @data.steps} class="type-lesson__step">
          <hgroup :if={present?(step.heading)} class="type-lesson__title">
            <h2 id={Layercaker.Anchors.id(step.heading)}>{step.heading}</h2>
            <p :if={present?(step.subheading)}>{step.subheading}</p>
          </hgroup>
          <div
            :if={present?(step.before)}
            class="type-lesson__prose"
            data-type-lesson-text={step.action}
          >
            {markdown(step.before)}
          </div>
          <figure :if={present?(step.image_path)} class="type-lesson__figure">
            <img src={step.image_path} alt={step.alt} />
          </figure>
          <div :if={step.action == :face} class="type-lesson__do">
            <button
              :for={{face, name} <- [sans: "Sans", serif: "Serif", mono: "Mono"]}
              type="button"
              class={"sw-button sw-#{face}"}
              data-type-lesson-face={face}
              aria-pressed={to_string(face == :sans)}
            >
              {name}
            </button>
          </div>
          <div
            :if={step.action not in [:none, :face] and present?(step.button)}
            class="type-lesson__do"
          >
            <button
              type="button"
              class="sw-button"
              data-type-lesson-action={step.action}
              aria-pressed="false"
            >
              {step.button}
            </button>
          </div>
          <div :if={present?(step.after)} class="type-lesson__prose">{markdown(step.after)}</div>
        </div>
      </div>
    </section>
    """
  end

  defp markdown(text), do: text |> Layercaker.Markdown.to_html() |> Phoenix.HTML.raw()

  defp present?(value), do: is_binary(value) and String.trim(value) != ""
end
