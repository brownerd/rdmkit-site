defmodule Rdmkit.Layers.ElementSheet.Specimens do
  @moduledoc """
  The elements a `Rdmkit.Layers.ElementSheet` can show. Plain HTML on purpose: what it
  looks like is what rdmkit does with it.
  """
  use Phoenix.Component

  @names [
    :headings,
    :paragraphs,
    :quotes,
    :lists,
    :rule,
    :table,
    :code,
    :inline,
    :ruby,
    :gallery,
    :playback,
    :iframe,
    :drawing,
    :disclosure,
    :sections,
    :choices,
    :fields,
    :html5_fields,
    :buttons,
    :gauges,
    :index
  ]

  # every element in the HTML standard, and the two it borrows (svg and math)
  @elements ~w(a abbr address area article aside audio b base bdi bdo blockquote body br button
    canvas caption cite code col colgroup data datalist dd del details dfn dialog div dl dt em
    embed fieldset figcaption figure footer form h1 h2 h3 h4 h5 h6 head header hgroup hr html i
    iframe img input ins kbd label legend li link main map mark math menu meta meter nav noscript
    object ol optgroup option output p picture pre progress q rp rt ruby s samp script search
    section select slot small source span strong style sub summary sup svg table tbody td template
    textarea tfoot th thead time title tr track u ul var video wbr)

  @photos [
    {"trestle", "A wooden trestle and its cables against the sky"},
    {"arch", "Looking up at the Gateway Arch"},
    {"statue", "A statue of a rider on a horse, between trees"},
    {"clouds", "Piled up clouds"},
    {"tape", "Caution tape around a traffic post in the dark"},
    {"windows", "An empty building with its windows gone"},
    {"glass", "Shattered glass"},
    {"wall", "A brick warehouse behind a pale wall"},
    {"ruins", "Rubble in front of a half demolished building"}
  ]

  def names, do: @names
  def elements, do: @elements

  attr :name, :atom, required: true, values: @names

  def specimen(%{name: :headings} = assigns) do
    ~H"""
    <h2>Heading two</h2>
    <h3>Heading three</h3>
    <h4>Heading four</h4>
    <h5>Heading five</h5>
    <h6>Heading six</h6>
    <hgroup>
      <h3>A heading group</h3>
      <p>is a heading and the line that goes with it</p>
    </hgroup>
    """
  end

  def specimen(%{name: :paragraphs} = assigns) do
    ~H"""
    <p>
      A paragraph is a box with text in it. rdmkit trims the box to the top of the capitals
      and the line the letters stand on, then pads it back out to whole rows.
    </p>
    <p>
      The next one starts a row later. This line has a break<br />right there, and a very long
      word that may break where it's told to: typo<wbr />graphi<wbr />cally.
    </p>
    """
  end

  def specimen(%{name: :quotes} = assigns) do
    ~H"""
    <figure>
      <blockquote cite="https://ia.net/topics/the-web-is-all-about-typography-period">
        <p>
          95% of the information on the web is written language. It is only logical to say that a
          web designer should get good training in the main discipline of shaping written
          information, in other words: Typography.
        </p>
      </blockquote>
      <figcaption>
        Oliver Reichenstein,
        <cite><a href="https://ia.net/topics/the-web-is-all-about-typography-period">Web Design is 95% Typography</a></cite>
      </figcaption>
    </figure>
    """
  end

  def specimen(%{name: :lists} = assigns) do
    ~H"""
    <h3>Unordered</h3>
    <ul>
      <li>learn html</li>
      <li>
        learn css
        <ul>
          <li>no, really learn it</li>
          <li>and then the new parts</li>
        </ul>
      </li>
      <li>learn js</li>
      <li>learn git</li>
    </ul>
    <h3>Ordered</h3>
    <ol>
      <li><code>git status</code></li>
      <li><code>git add .</code></li>
      <li><code>git commit -m ":)"</code></li>
    </ol>
    <h3>Description</h3>
    <dl>
      <dt>Leading</dt>
      <dd>The space from one line to the next. It rhymes with bedding.</dd>
      <dt>Kerning</dt>
      <dd>The space between two letters.</dd>
      <dd>Also the thing you can't unsee.</dd>
    </dl>
    <h3>Menu</h3>
    <menu>
      <li><a href="#main-content">Top of the page</a></li>
      <li><a href="/docs">The docs</a></li>
    </menu>
    """
  end

  def specimen(%{name: :rule} = assigns) do
    ~H"""
    <p>Something ends here.</p>
    <hr />
    <p>And something else starts.</p>
    """
  end

  def specimen(%{name: :table} = assigns) do
    ~H"""
    <table>
      <caption>What a letter weighs</caption>
      <colgroup>
        <col style="width: 50%" />
        <col span="2" />
      </colgroup>
      <thead>
        <tr>
          <th scope="col">Name</th>
          <th scope="col">Weight</th>
          <th scope="col">Sample</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <th scope="row">Regular</th>
          <td>400</td>
          <td style="font-weight: 400">Rhythm</td>
        </tr>
        <tr>
          <th scope="row">Semibold</th>
          <td>600</td>
          <td style="font-weight: 600">Rhythm</td>
        </tr>
        <tr>
          <th scope="row">Bold</th>
          <td>700</td>
          <td style="font-weight: 700">Rhythm</td>
        </tr>
      </tbody>
      <tfoot>
        <tr>
          <th scope="row">Three weights</th>
          <td>1700</td>
          <td>:)</td>
        </tr>
      </tfoot>
    </table>
    """
  end

  def specimen(%{name: :code} = assigns) do
    ~H"""
    <pre phx-no-curly-interpolation tabindex="0"><code>// index.js
    const str = `
      P R E F O R M A T T E D  T E X T
      ! " # $ % &amp; ' ( ) * + , - . /
      0 1 2 3 4 5 6 7 8 9 : ; &lt; = > ?
      @ A B C D E F G H I J K L M N O
      P Q R S T U V W X Y Z [ \ ] ^ _
      a b c d e f g h i j k l m n o
      p q r s t u v w x y z { | } ~
    `</code></pre>
    <p>
      Type <kbd>npm</kbd> <kbd>Enter</kbd> and the computer says <samp>command not found</samp>.
      That's <code>code</code>, <code>kbd</code> and <code>samp</code>: what you write, what you
      press and what comes back.
    </p>
    """
  end

  def specimen(%{name: :inline} = assigns) do
    ~H"""
    <p>
      <code>a</code>
      There is a gang of <a href="https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements#inline_text_semantics">inline tags</a>.
      <code>strong</code>
      The strong tag is used to indicate <strong>strong importance</strong>. <code>em</code>
      The em tag is for <em>added emphasis</em>. <code>b</code>
      The <b>b element</b>
      is stylistically different text, without any special importance. <code>i</code>
      The <i>i element</i>
      is text that is offset from the normal text. <code>u</code>
      The <u>u element</u>
      is text with an unarticulated, though explicitly rendered, annotation. <code>del</code>
      <del>This text is deleted.</del>
      <code>ins</code> <ins>This text is inserted.</ins>
      <code>s</code> <s>This text isn't true anymore.</s>
      <code>sup</code>
      E = mc<sup>2</sup>. <code>sub</code>
      Water is H<sub>2</sub>O and sugar is C<sub>12</sub>H<sub>22</sub>O<sub>11</sub>.
      <code>small</code> <small>This text is small, for fine print.</small>
      <code>abbr</code> <abbr title="Characters per line">CPL</abbr>
      <code>q</code> <q>This is a short quotation.</q>
      <code>cite</code> <cite>The Elements of Typographic Style</cite>
      <code>dfn</code>
      A <dfn>measure</dfn>
      is the length of a line. <code>mark</code>
      The <mark>mark element</mark>
      indicates a highlight. <code>var</code>
      If <var>x</var>
      = <var>y</var>, so what? <code>time</code>
      It's <time datetime="2026-12-25">Christmas</time>. <code>data</code>
      That's <data value="27">twenty-seven pixels</data>. <code>span</code>
      And <span>this</span> is nothing at all.
    </p>
    """
  end

  def specimen(%{name: :ruby} = assigns) do
    ~H"""
    <p lang="ja" class="element-sheet__ruby">
      <ruby>活字<rp>(</rp><rt>かつじ</rt><rp>)</rp></ruby>
    </p>
    <p>
      That's <i lang="ja-Latn">katsuji</i>, movable type, with its reading above it.
    </p>
    <p>
      <code>bdi</code>
      keeps a name from turning the text around it: <bdi lang="ar" dir="auto">إيقاع</bdi>, 1st
      place. <code>bdo</code>
      turns it on purpose: <bdo dir="rtl">rhythm</bdo>.
    </p>
    """
  end

  def specimen(%{name: :gallery} = assigns) do
    assigns = assign(assigns, photos: @photos)

    ~H"""
    <div class="element-sheet__gallery">
      <figure
        :for={{file, alt} <- @photos}
        class="rdm-media"
        style="--rdm-ratio: 1"
      >
        <img src={"/images/#{file}.jpg"} alt={alt} loading="lazy" />
      </figure>
    </div>
    <figure>
      <picture class="rdm-media" style="--rdm-ratio: 16/9">
        <source media="(max-width: 40rem)" srcset="/images/arch.jpg" />
        <img src="/images/trestle.jpg" alt="Some steel or wood, holding something up" loading="lazy" />
      </picture>
      <figcaption>A picture: one photo on a phone, another on a wider screen.</figcaption>
    </figure>
    """
  end

  def specimen(%{name: :playback} = assigns) do
    ~H"""
    <figure>
      <div class="rdm-media" style="--rdm-ratio: 16/9">
        <video
          src="/images/clouds.mp4"
          poster="/images/clouds.jpg"
          controls
          muted
          loop
          playsinline
          preload="none"
          aria-label="Clouds, drifting slowly"
        >
          <track kind="captions" src="/images/clouds.vtt" srclang="en" label="English" />
        </video>
      </div>
      <figcaption>Clouds. No sound.</figcaption>
    </figure>
    <figure>
      <audio src="/images/metronome.mp3" controls loop preload="none" aria-label="A metronome"></audio>
      <figcaption>Sound. No clouds. It's a metronome, for the rhythm.</figcaption>
    </figure>
    """
  end

  def specimen(%{name: :iframe} = assigns) do
    ~H"""
    <div class="rdm-media" style="--rdm-ratio: 4/3">
      <iframe
        src="/blog/lets-set-some-type"
        title="Let's set some type, another page of this site"
        loading="lazy"
      ></iframe>
    </div>
    """
  end

  def specimen(%{name: :drawing} = assigns) do
    ~H"""
    <div class="rdm-media" style="--rdm-ratio: 2/1">
      <canvas
        width="1280"
        height="640"
        role="img"
        aria-label="An amber triangle standing on horizontal lines"
        data-element-sheet-canvas
      ></canvas>
    </div>
    <div class="rdm-media" style="--rdm-ratio: 2/1">
      <svg
        viewBox="0 0 200 100"
        preserveAspectRatio="xMidYMid slice"
        role="img"
        aria-label="A circle, a square and a line crossing"
      >
        <rect width="200" height="100" fill="#2f5d82" />
        <circle cx="70" cy="50" r="34" fill="#f3a002" />
        <rect x="96" y="16" width="68" height="68" fill="#151515" />
        <path d="M0 100 200 0" stroke="#fff" stroke-width="1.5" />
      </svg>
    </div>
    <div class="rdm-rows element-sheet__math" style="--rows: 4">
      <math display="block" aria-label="One row equals the font size times the line height">
        <mrow>
          <mi>row</mi><mo>=</mo><mn>18</mn><mo>×</mo>
          <mfrac>
            <mn>3</mn><mn>2</mn>
          </mfrac>
          <mo>=</mo><mn>27</mn>
        </mrow>
      </math>
    </div>
    <div class="element-sheet__logos">
      <object
        class="rdm-rows"
        style="--rows: 2"
        data="/images/rdmkit.svg"
        type="image/svg+xml"
        aria-label="The RDMKIT logo, in an object"
      ></object>
      <embed
        class="rdm-rows"
        style="--rows: 2"
        src="/images/rdmkit.svg"
        type="image/svg+xml"
        title="The RDMKIT logo, in an embed"
      />
    </div>
    """
  end

  def specimen(%{name: :disclosure} = assigns) do
    ~H"""
    <details>
      <summary>There's more in here</summary>
      <p>A row for the summary, and as many as it takes for the rest.</p>
    </details>
    <details open>
      <summary>This one is open already</summary>
      <p>Close it. What's below moves up by whole rows.</p>
    </details>
    <p><button type="button" data-element-sheet-dialog="el-dialog">Open a dialog</button></p>
    <dialog id="el-dialog" class="element-sheet__dialog" aria-labelledby="el-dialog-title">
      <h3 id="el-dialog-title">Hello.</h3>
      <p>A dialog has its own grid, wherever the browser puts it.</p>
      <form method="dialog"><button>Close it</button></form>
    </dialog>
    """
  end

  def specimen(%{name: :sections} = assigns) do
    ~H"""
    <article>
      <header>
        <h3>An article</h3>
        <p>By its header, <time datetime="2026-12-25">December 25</time></p>
      </header>
      <section aria-label="A section">
        <p>
          A section of the article, with a paragraph in it. None of these boxes look like much, and that's right: they're for the outline, not the eyes.
        </p>
      </section>
      <aside aria-label="An aside">
        <p><small>An aside: by the way, small text keeps to the rows as well.</small></p>
      </aside>
      <nav aria-label="Example">
        <p><a href="/docs">Docs</a> <a href="/blog">Blog</a> <a href="/extra-reading">Reading</a></p>
      </nav>
      <footer>
        <address>
          Find it at<br /><a href="https://github.com/brownerd/rdmkit">github.com/brownerd/rdmkit</a>
        </address>
      </footer>
    </article>
    <search>
      <form method="dialog">
        <label for="el-search">Search (it's only for show)</label>
        <input id="el-search" type="search" placeholder="Enter a search term" />
      </form>
    </search>
    """
  end

  def specimen(%{name: :choices} = assigns) do
    ~H"""
    <form method="dialog">
      <fieldset>
        <legend>Select menus</legend>
        <div class="rdm-fields">
          <div class="rdm-field">
            <label for="el-select">A typeface</label>
            <select id="el-select">
              <optgroup label="Plex">
                <option>IBM Plex Sans</option>
                <option>IBM Plex Serif</option>
                <option>IBM Plex Mono</option>
              </optgroup>
              <optgroup label="Not Plex">
                <option>Comic Sans</option>
              </optgroup>
            </select>
          </div>
          <div class="rdm-field">
            <label for="el-datalist">With suggestions</label>
            <input id="el-datalist" type="text" list="el-sizes" placeholder="A size" />
            <datalist id="el-sizes">
              <option value="16px"></option>
              <option value="18px"></option>
              <option value="20px"></option>
            </datalist>
          </div>
        </div>
      </fieldset>
      <fieldset>
        <legend>Checkboxes</legend>
        <ul class="rdm-choices">
          <li :for={{label, i} <- Enum.with_index(["Kerned", "Trimmed", "On the grid"])}>
            <label for={"el-check-#{i}"}>
              <input id={"el-check-#{i}"} type="checkbox" checked={i == 2} /> {label}
            </label>
          </li>
        </ul>
      </fieldset>
      <fieldset>
        <legend>Radio buttons</legend>
        <ul class="rdm-choices">
          <li :for={{label, i} <- Enum.with_index(["Flush left", "Centered", "Justified, sorry"])}>
            <label for={"el-radio-#{i}"}>
              <input id={"el-radio-#{i}"} type="radio" name="el-radio" checked={i == 0} /> {label}
            </label>
          </li>
        </ul>
      </fieldset>
      <fieldset>
        <legend>Textarea</legend>
        <div class="rdm-field">
          <label for="el-textarea">Your message</label>
          <textarea id="el-textarea" rows="5" placeholder="Every line in here is a row, too"></textarea>
        </div>
      </fieldset>
    </form>
    """
  end

  def specimen(%{name: :fields} = assigns) do
    assigns =
      assign(assigns,
        fields: [
          {"text", "Text", "Some text"},
          {"password", "Password", "Type a password"},
          {"url", "Web address", "https://yoursite.com"},
          {"email", "Email address", "name@example.com"},
          {"tel", "Phone number", "(999) 999-9999"},
          {"number", "Number", "27"}
        ]
      )

    ~H"""
    <form method="dialog">
      <fieldset>
        <legend>Input fields</legend>
        <div class="rdm-fields">
          <div :for={{type, label, placeholder} <- @fields} class="rdm-field">
            <label for={"el-#{type}"}>{label}</label>
            <input id={"el-#{type}"} type={type} placeholder={placeholder} autocomplete="off" />
          </div>
          <div class="rdm-field">
            <label for="el-readonly">Read only</label>
            <input id="el-readonly" type="text" value="Look, don't touch" readonly />
          </div>
          <div class="rdm-field">
            <label for="el-disabled">Disabled</label>
            <input id="el-disabled" type="text" value="Don't even look" disabled />
          </div>
        </div>
      </fieldset>
    </form>
    """
  end

  def specimen(%{name: :html5_fields} = assigns) do
    assigns =
      assign(assigns,
        fields: [
          {"date", "Date", "2026-12-25"},
          {"time", "Time", "12:00"},
          {"month", "Month", "2026-12"},
          {"week", "Week", "2026-W52"},
          {"datetime-local", "Date and time", "2026-12-25T12:00"},
          {"color", "Color", "#f3a002"},
          {"range", "Range", "66"},
          {"file", "File", nil}
        ]
      )

    ~H"""
    <form method="dialog">
      <fieldset>
        <legend>Fields with something to open</legend>
        <div class="rdm-fields">
          <div :for={{type, label, value} <- @fields} class="rdm-field">
            <label for={"el-#{type}"}>{label}</label>
            <input id={"el-#{type}"} type={type} value={value} />
          </div>
        </div>
      </fieldset>
    </form>
    """
  end

  def specimen(%{name: :buttons} = assigns) do
    ~H"""
    <form method="dialog">
      <div class="element-sheet__buttons">
        <button type="button">button</button>
        <input type="submit" value="input submit" />
        <input type="button" value="input button" />
        <input type="reset" value="input reset" />
        <button type="button" disabled>disabled</button>
      </div>
    </form>
    """
  end

  def specimen(%{name: :gauges} = assigns) do
    ~H"""
    <form method="dialog" data-element-sheet-gauges>
      <div class="rdm-field">
        <label for="el-measure">Characters per line</label>
        <input id="el-measure" type="range" min="0" max="100" value="66" />
      </div>
      <p>
        That's <output for="el-measure" name="measure">66</output>, and <span data-element-sheet-verdict>just right</span>.
      </p>
      <div class="rdm-field">
        <label for="el-meter">Meter: how good that is</label>
        <meter id="el-meter" min="0" max="100" low="45" high="75" optimum="60" value="66">66</meter>
      </div>
      <div class="rdm-field">
        <label for="el-progress">Progress: how far down this page you are</label>
        <progress id="el-progress" max="100" value="0"></progress>
      </div>
    </form>
    """
  end

  def specimen(%{name: :index} = assigns) do
    assigns = assign(assigns, elements: @elements)

    ~H"""
    <p class="element-sheet__count" data-element-sheet-count role="status">
      {length(@elements)} elements
    </p>
    <ul class="element-sheet__index" data-element-sheet-index>
      <li :for={element <- @elements} data-element={element}>{element}</li>
    </ul>
    """
  end
end
