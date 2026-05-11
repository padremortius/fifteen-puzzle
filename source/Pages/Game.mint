component Pages.Game {
  connect Stores.Game exposing { newGame, tilePositions, initialPositions }

  state isReady : Bool = false

  style wrapper {
    text-align: center;
  }

  style container {
    background: var(--container-bg);
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.3);
    text-align: center;
  }

  style board {
    padding: var(--board-padding);
    width: var(--board-width);
    height: var(--board-width);
    background: var(--board-bg);
    border-radius: 8px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.3);
    box-sizing: border-box;
  }

  fun componentDidMount : Promise(Void) {
    next { isReady: true }
    newGame()
  }

  fun isVictory : Bool {
    Extra.TileMath.isVictoryFast(tilePositions, initialPositions)
  }

  fun render : Html {
    <div::wrapper>
      <Components.GameTitle/>

      { if (isReady) {
          <div::container>
            <div::board>
              <Components.Tiles/>
            </div>

            <Components.MoveCounter/>

            <Components.NewGameButton/>
          </div>
        }
      }

      { if (isReady && isVictory()) {
          <Components.VictoryDialog/>
        }
      }
    </div>
  }
}
