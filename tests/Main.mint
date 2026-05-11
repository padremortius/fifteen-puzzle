suite "Main" {
  test "renders title" {
    let _ = Locale.set("ru")
    <Components.GameTitle/>
    |> Test.Html.start()
    |> Test.Html.assertTextOf("h1", "Пятнашки")
  }
}
