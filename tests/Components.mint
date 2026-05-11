suite "MoveCounter" {
  test "renders 0 clicks initially" {
    let _ = Locale.set("ru")
    <Components.MoveCounter/>
    |> Test.Html.start()
    |> Test.Html.assertTextOf("div", "Ходов: 0")
  }
}
