store Stores.Game {
  state clicks : Number = 0
  state nullX : Number = Entities.GameConfig.gridCols() - 1
  state nullY : Number = Entities.GameConfig.gridRows() - 1
  state initialPositions : Map(Number, Tuple(Number, Number)) = Extra.TileMath.getInitialPositions()
  state tilePositions : Map(Number, Tuple(Number, Number)) = initialPositions
  state reversePositions : Map(Number, Number) = Extra.TileMath.buildReversePositions(initialPositions)

  fun doMix : Promise(Void) {
    let maxCol = Entities.GameConfig.gridCols() - 1
    let maxRow = Entities.GameConfig.gridRows() - 1
    let initial = initialPositions
    let initialReverse = Extra.TileMath.buildReversePositions(initial)
    tryMix(initial, initialReverse, maxCol, maxRow, 100)
  }

  fun tryMix(initial : Map(Number, Tuple(Number, Number)), initialReverse : Map(Number, Number), maxCol : Number, maxRow : Number, retriesLeft : Number) : Promise(Void) {
    let {resultPositions, resultReverse, resultNullX, resultNullY} = Extra.Shuffle.mixLoop(initial, initialReverse, maxCol, maxRow, Entities.GameConfig.mixCount())
    if (Extra.Shuffle.isSolvableFast(resultPositions, resultReverse, resultNullX, resultNullY) || retriesLeft <= 0) {
      next {
        tilePositions: resultPositions,
        reversePositions: resultReverse,
        nullX: resultNullX,
        nullY: resultNullY,
        clicks: 0
      }
    } else {
      tryMix(initial, initialReverse, maxCol, maxRow, retriesLeft - 1)
    }
  }

  fun doSwipe(dx : Number, dy : Number) : Promise(Void) {
    doMove(nullX - dx, nullY - dy)
  }

  fun doMove(col : Number, row : Number) : Promise(Void) {
    if (Extra.TileMath.canMove(nullX, nullY, col, row)) {
      let value = Extra.TileMath.getValueAtPositionFast(reversePositions, col, row)
      let newPositions = Map.set(tilePositions, value, { nullX, nullY })
      let newReverse = Map.set(reversePositions, Extra.TileMath.reverseKey(nullX, nullY), value)
      next {
        tilePositions: newPositions,
        reversePositions: newReverse,
        nullX: col,
        nullY: row,
        clicks: clicks + 1
      }
    } else {
      Promise.never()
    }
  }

  fun newGame : Promise(Void) {
    doMix()
  }
}
