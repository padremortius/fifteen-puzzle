component Layout.Header {
  connect Stores.Application exposing { isDarkMode, setDarkMode, locale, setLocale }

  style root {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    display: flex;
    justify-content: flex-end;
    align-items: center;
    padding: 12px 20px;
    z-index: 100;
    box-sizing: border-box;
  }

  fun themeIcon : Html {
    if (isDarkMode) { TablerIcons.SUN } else { TablerIcons.MOON_STARS }
  }

  fun handleToggle(event : Html.Event) : Promise(Void) {
    let newVal = !isDarkMode
    case Storage.Local.set("dark-mode", Bool.toString(newVal)) {
      Err => "Could not save dark mode setting to LocalStorage!"
      Ok => "true"
    }
    setDarkMode(newVal)
  }

  fun handleLocaleToggle(event : Html.Event) : Promise(Void) {
    let nextLocale = if (locale == "ru") { "en" } else { "ru" }
    setLocale(nextLocale)
  }

  fun render : Html {
    let themeLabel = if (isDarkMode) { Modules.Translations.lightModeLabel(locale) } else { Modules.Translations.darkModeLabel(locale) }
    <div::root>
      <Components.Menu items={
        [
          Modules.MenuItem.link(
            icon: TablerIcons.BRAND_GITHUB,
            label: "",
            href: Config.githubUrl(),
            title: "GitHub"),
          MenuItem.Divider,
          Modules.MenuItem.action(
            icon: <></>,
            label: Modules.Translations.localeLabel(locale),
            title: Modules.Translations.localeTitle(locale),
            onClick: handleLocaleToggle),
          MenuItem.Divider,
          Modules.MenuItem.action(
            icon: themeIcon(),
            label: "",
            title: themeLabel,
            onClick: handleToggle),
        ]
      }/>
    </div>
  }
}
