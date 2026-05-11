store Stores.Application {
  state isMobile : Bool = Window.matchesMediaQuery("(max-width: 768px)")

  state isDarkMode : Bool =
    case Storage.Local.get("dark-mode") {
      Err => Window.matchesMediaQuery("(prefers-color-scheme: dark)")
      Ok(value) => value == "true"
    }

  state locale : String =
    case Storage.Local.get("locale") {
      Err => Maybe.withDefault(Locale.get(), "en")
      Ok(value) => value
    }

  fun setDarkMode (value : Bool) : Promise(Void) {
    next { isDarkMode: value }
  }

  fun setMobile (value : Bool) : Promise(Void) {
    next { isMobile: value }
  }

  fun setLocale (value : String) : Promise(Void) {
    Locale.set(value)
    case Storage.Local.set("locale", value) {
      Err => "Could not save locale setting to LocalStorage!"
      Ok => "true"
    }
    next { locale: value }
  }
}
