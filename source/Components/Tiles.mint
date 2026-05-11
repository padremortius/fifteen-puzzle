component Components.Tiles {
  connect Stores.Game exposing { tilePositions, nullX, nullY, doMove, doSwipe }

  state touchStartX : Number = 0
  state touchStartY : Number = 0

  fun tileNumbers : Array(Number) {
    Array.range(1, Map.size(tilePositions))
  }

  fun handleTileKeyDown(event : Html.Event, col : Number, row : Number) : Promise(Void) {
    if (event.keyCode == 13 || event.keyCode == 32) {
      doMove(col, row)
    } else if (event.keyCode == 37) {
      doMove(col + 1, row)
    } else if (event.keyCode == 38) {
      doMove(col, row + 1)
    } else if (event.keyCode == 39) {
      doMove(col - 1, row)
    } else if (event.keyCode == 40) {
      doMove(col, row - 1)
    } else {
      Promise.never()
    }
  }

  fun handleTouchStart(event : Html.Event) : Promise(Void) {
    next { touchStartX: event.clientX, touchStartY: event.clientY }
  }

  fun handleTouchEnd(event : Html.Event) : Promise(Void) {
    let {dx, dy} = Extra.TileMath.resolveSwipe(touchStartX, touchStartY, event.clientX, event.clientY)
    if (dx != 0 || dy != 0) {
      doSwipe(dx, dy)
    } else {
      Promise.never()
    }
  }

  fun renderTile(tileNumber : Number) : Html {
    let pos = Maybe.withDefault(Map.get(tilePositions, tileNumber), { 0, 0 })
    let {col, row} = pos
    let s = "grid-column:1;grid-row:1;transform:translate(calc(#{col} * (100% + var(--board-gap))), calc(#{row} * (100% + var(--board-gap))))"

    <div::base style={s} tabIndex="0" role="button" data-selector="tile" onClick={(event : Html.Event) : Promise(Void) { doMove(col, row) }} onKeyDown={(event : Html.Event) : Promise(Void) { handleTileKeyDown(event, col, row) }}>
      "#{tileNumber}"
    </div>
  }

  style wrapper {
    display: grid;
    grid-template-columns: repeat(var(--grid-cols), 1fr);
    grid-template-rows: repeat(var(--grid-rows), 1fr);
    gap: var(--board-gap);
    width: 100%;
    height: 100%;
  }

  fun render : Html {
    <div::wrapper onTouchStart={handleTouchStart} onTouchEnd={handleTouchEnd} data-selector="tiles-grid">
      { Array.map(tileNumbers(), renderTile) }
    </div>
  }

  style base {
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: var(--tile-size);
    font-weight: bold;
    color: #222;
    background: #FFB93B;
    border-radius: 10px;
    cursor: pointer;
    user-select: none;
    box-shadow: 2px 2px 6px rgba(0,0,0,0.3);
    transition: transform 0.2s ease;

    &:focus-visible {
      outline: 3px solid #FFD700;
      outline-offset: 2px;
    }
  }
}
