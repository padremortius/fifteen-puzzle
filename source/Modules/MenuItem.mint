module Modules.MenuItem {
  fun link (
    icon : Html,
    label : String,
    href : String,
    title : String
  ) : MenuItem {
    MenuItem.Link(icon: icon, label: label, href: href, title: title)
  }

  fun action (
    icon : Html,
    label : String,
    title : String,
    onClick : Function(Html.Event, Promise(Void))
  ) : MenuItem {
    MenuItem.Action(icon: icon, label: label, title: title, onClick: onClick)
  }
}
