module Stores.Theme {
  fun bgGradientLight : String { "#e0e0e0" }
  fun bgGradientDark : String { "#121212" }
  fun containerBgLight : String { "white" }
  fun containerBgDark : String { "#121212" }
  fun boardBgLight : String { "#555" }
  fun boardBgDark : String { "#3a3a4e" }
  fun buttonBgLight : String { "#999" }
  fun buttonBgDark : String { "#3a3a4e" }
  fun textColorLight : String { "#555" }
  fun textColorDark : String { "#e0e0e0" }
  fun linkColorLight : String { "#1a73e8" }
  fun linkColorDark : String { "#66b3ff" }
  fun footerLineColorLight : String { "rgba(0, 0, 0, 0.15)" }
  fun footerLineColorDark : String { "rgba(255, 255, 255, 0.2)" }

  fun fontFamily : String { "'Noto Sans', sans-serif" }
  fun titleSize : String { "2rem" }
  fun bodySize : String { "1rem" }
  fun buttonSize : String { "1rem" }
  fun footerSize : String { "0.8rem" }
  fun boardGap : String { "6px" }
  fun boardPadding : String { "10px" }
  fun boardWidth : String { "min(90vmin, 340px)" }
  fun tileSize : String { "2rem" }
  fun gridCols : String { "4" }
  fun gridRows : String { "4" }

  fun base : String {
    ";--font-family:#{fontFamily()};--title-size:#{titleSize()};--body-size:#{bodySize()};--button-size:#{buttonSize()};--footer-size:#{footerSize()};--board-gap:#{boardGap()};--board-padding:#{boardPadding()};--board-width:#{boardWidth()};--tile-size:#{tileSize()};--grid-cols:#{gridCols()};--grid-rows:#{gridRows()}"
  }

  fun themedLight : String {
    "--bg-gradient:#{bgGradientLight()};--container-bg:#{containerBgLight()};--board-bg:#{boardBgLight()};--button-bg:#{buttonBgLight()};--text-color:#{textColorLight()};--link-color:#{linkColorLight()};--footer-line-color:#{footerLineColorLight()}"
  }

  fun themedDark : String {
    "--bg-gradient:#{bgGradientDark()};--container-bg:#{containerBgDark()};--board-bg:#{boardBgDark()};--button-bg:#{buttonBgDark()};--text-color:#{textColorDark()};--link-color:#{linkColorDark()};--footer-line-color:#{footerLineColorDark()}"
  }

  fun style (isDarkMode : Bool) : String {
    if (isDarkMode) {
      "#{themedDark()}#{base()}"
    } else {
      "#{themedLight()}#{base()}"
    }
  }
}
