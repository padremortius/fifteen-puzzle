module Modules.Translations {
  fun title (locale : String) : String {
    case (locale) {
      "ru" => "Пятнашки"
      _ => "15 puzzle"
    }
  }

  fun movesLabel (locale : String) : String {
    case (locale) {
      "ru" => "Ходов: "
      _ => "Moves: "
    }
  }

  fun newGame (locale : String) : String {
    case (locale) {
      "ru" => "Новая игра"
      _ => "New Game"
    }
  }

  fun victoryPrefix (locale : String) : String {
    case (locale) {
      "ru" => "Поздравляем! Вы собрали пятнашки за "
      _ => "Congratulations! You solved the puzzle in "
    }
  }

  fun victorySuffix (locale : String) : String {
    case (locale) {
      "ru" => " ходов!"
      _ => " moves!"
    }
  }

  fun footerMsg1 (locale : String) : String {
    case (locale) {
      "ru" => "Реализация игры Пятнашки на mint-lang."
      _ => "Implementation of 15 puzzle in the Mint language."
    }
  }

  fun footerMsg2 (locale : String) : String {
    case (locale) {
      "ru" => "Исходный код доступен на "
      _ => "Check out the source on "
    }
  }

  fun localeLabel (locale : String) : String {
    case (locale) {
      "ru" => "EN"
      _ => "RU"
    }
  }

  fun localeTitle (locale : String) : String {
    case (locale) {
      "ru" => "Switch to English"
      _ => "Переключить на русский"
    }
  }

  fun lightModeLabel (locale : String) : String {
    case (locale) {
      "ru" => "Светлая тема"
      _ => "Light Mode"
    }
  }

  fun darkModeLabel (locale : String) : String {
    case (locale) {
      "ru" => "Темная тема"
      _ => "Dark Mode"
    }
  }
}
