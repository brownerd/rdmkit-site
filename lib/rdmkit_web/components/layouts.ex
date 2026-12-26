defmodule RdmkitWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use RdmkitWeb, :html

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"

  @doc """
  A public page: the site's nav and footer (the admin's Settings) around it, and rdmkit's
  tools for visitors to try on it.

      <Layouts.site conn={@conn}>
        {layerify_layers(@page, @conn)}
      </Layouts.site>

  The `:aside` slot goes beside the page on wide screens (the docs' list).
  """
  attr :conn, Plug.Conn, required: true
  slot :aside
  slot :inner_block, required: true

  def site(assigns) do
    ~H"""
    <Layercaker.Components.SiteFrame.site_frame current={@conn.request_path}>
      <%!-- rdm: everything inside sits on rdmkit's vertical grid. The h1 is the page's
           title layer --%>
      <main id="main-content" class={["rdm sw-page", @aside != [] && "sw-with-aside"]}>
        {render_slot(@aside)}
        {render_slot(@inner_block)}
      </main>
    </Layercaker.Components.SiteFrame.site_frame>

    <div id="rdm-tools" class="sw-tools" role="region" aria-label="Check this page with rdmkit">
      <button type="button" id="rdm-tool-grid" data-rdm-tool="grid" aria-pressed="false">
        Grid <kbd>,,</kbd>
      </button>
      <button type="button" id="rdm-tool-measure" data-rdm-tool="measure" aria-pressed="false">
        Measure <kbd>\\</kbd>
      </button>
      <button type="button" id="rdm-tool-check" data-rdm-tool="check" aria-pressed="false">
        <span data-rdm-tool-label aria-live="polite">Check</span>
      </button>
    </div>
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />

      <.flash
        id="client-error"
        kind={:error}
        title={gettext("We can't find the internet")}
        phx-disconnected={
          show(".phx-client-error #client-error")
          |> JS.remove_attribute("hidden", to: ".phx-client-error #client-error")
        }
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>

      <.flash
        id="server-error"
        kind={:error}
        title={gettext("Something went wrong!")}
        phx-disconnected={
          show(".phx-server-error #server-error")
          |> JS.remove_attribute("hidden", to: ".phx-server-error #server-error")
        }
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end
end
