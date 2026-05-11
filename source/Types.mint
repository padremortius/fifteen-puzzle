type MenuItem {
  Link(icon : Html, label : String, href : String, title : String)
  Action(icon : Html, label : String, title : String, onClick : Function(Html.Event, Promise(Void)))
  Divider
}
