component Components.VictoryDialog {
  connect Stores.Game exposing { clicks, newGame }
  connect Stores.Application exposing { locale }

  style overlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 1000;
    background: rgba(0, 0, 0, 0.4);
  }

  style dialog {
    text-align: center;
    background: var(--container-bg);
    color: var(--text-color);
    border-radius: 10px;
    padding: 30px;
    box-shadow: 0 10px 40px rgba(0,0,0,0.3);
    max-width: 90vw;
  }

  fun componentDidMount : Promise(Void) {
    case (ngbComp) {
      Nothing => Promise.never()
      Just(ngb) => ngb.focus()
    }
  }

  fun handleKeyDown (event : Html.Event) : Promise(Void) {
    if (event.keyCode == 9) {
      case (ngbComp) {
        Nothing => next {}
        Just(ngb) => ngb.focus()
      }
    } else {
      Promise.never()
    }
  }

  fun render : Html {
    <div::overlay onKeyDown={handleKeyDown} data-selector="victory-overlay">
      <div::dialog role="dialog">
        <p>
          { Modules.Translations.victoryPrefix(locale) } { clicks } { Modules.Translations.victorySuffix(locale) }
        </p>

        <Components.NewGameButton as ngbComp/>
      </div>
    </div>
  }
}
