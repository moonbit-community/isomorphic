///|
test "markdown renders bold as strong" {
  inspect(
    markdown_to_html("Hello **bold** world"),
    content=(
      #|<p>Hello <strong>bold</strong> world</p>
      #|
    ),
  )
}

///|
test "markdown escapes raw script HTML" {
  inspect(
    markdown_to_html("hi <script>alert(1)</script> bye"),
    content=(
      #|<p>hi &lt;script&gt;alert(1)&lt;/script&gt; bye</p>
      #|
    ),
  )
}

///|
test "markdown escapes raw HTML mixed with Markdown" {
  inspect(
    markdown_to_html("**bold** <img src=x onerror=alert(1)>"),
    content=(
      #|<p><strong>bold</strong> &lt;img src=x onerror=alert(1)&gt;</p>
      #|
    ),
  )
}

///|
test "markdown renders GFM strikethrough and autolink" {
  inspect(
    markdown_to_html("~~gone~~ https://example.com"),
    content=(
      #|<p><del>gone</del> <a href="https://example.com">https://example.com</a></p>
      #|
    ),
  )
}
