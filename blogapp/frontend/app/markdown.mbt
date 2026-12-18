///|
/// Render user-authored Markdown to HTML with moonmark's chat-safe
/// renderer: GFM extensions are on, but raw HTML in the input is
/// escaped rather than emitted, so untrusted content cannot inject
/// markup. This is the only HTML that may be fed to `inner_html`.
fn markdown_to_html(content : String) -> String {
  @moonmark.render_chat(content)
}

///|
/// Render user-authored Markdown content inside a styled `div`.
///
/// Safety: the string passed to `Attrs::inner_html` comes only from
/// `markdown_to_html` (moonmark `render_chat`, which escapes raw
/// HTML); raw user input is never passed to `inner_html` directly.
#warnings("-alert_xss_vulnerable")
fn view_markdown(content : String, style : Array[String]) -> @rabbita.Html {
  @html.div(
    style=style,
    attrs=@html.Attrs::build().inner_html(markdown_to_html(content)),
  ) <| ""
}
