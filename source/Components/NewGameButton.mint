component Components.NewGameButton {
  connect Stores.Game exposing { newGame }
  connect Stores.Application exposing { locale }

  style button {
    padding: 10px 30px;
    font-size: var(--button-size);
    background: var(--button-bg);
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    transition: background 0.3s;
    margin-top: 15px;
  }

  fun render : Html {
    <button::button as buttonRef data-selector="new-game" onClick={(event : Html.Event) : Promise(Void) { newGame() }}>
      { Modules.Translations.newGame(locale) }
    </button>
  }

  fun focus : Promise(Void) {
    case (buttonRef) {
      Nothing => Promise.never()
      Just(element) =>
        {
          await Dom.focusWhenVisible(element)
          next {}
        }
    }
  }
}
