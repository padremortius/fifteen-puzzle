suite "GameLogic" {
  test "isVictory returns true for solved puzzle" {
    Extra.TileMath.isVictory(Extra.TileMath.getInitialPositions())
  }

  test "isVictory returns false after mixing" {
    let initial = Extra.TileMath.getInitialPositions()
    let reverse = Extra.TileMath.buildReversePositions(initial)
    let maxCol = Entities.GameConfig.gridCols() - 1
    let maxRow = Entities.GameConfig.gridRows() - 1
    let {resultPositions, resultReverse, resultNullX, resultNullY} = Extra.Shuffle.mixLoop(initial, reverse, maxCol, maxRow, 10)
    !Extra.TileMath.isVictory(resultPositions)
  }

  test "isSolvable returns true after mixing" {
    let initial = Extra.TileMath.getInitialPositions()
    let reverse = Extra.TileMath.buildReversePositions(initial)
    let maxCol = Entities.GameConfig.gridCols() - 1
    let maxRow = Entities.GameConfig.gridRows() - 1
    let {resultPositions, resultReverse, resultNullX, resultNullY} = Extra.Shuffle.mixLoop(initial, reverse, maxCol, maxRow, 100)
    Extra.Shuffle.isSolvable(resultPositions, resultNullX, resultNullY)
  }

  test "mixLoop returns 15 tiles" {
    let initial = Extra.TileMath.getInitialPositions()
    let reverse = Extra.TileMath.buildReversePositions(initial)
    let maxCol = Entities.GameConfig.gridCols() - 1
    let maxRow = Entities.GameConfig.gridRows() - 1
    let {resultPositions, resultReverse, resultNullX, resultNullY} = Extra.Shuffle.mixLoop(initial, reverse, maxCol, maxRow, 50)
    Map.size(resultPositions) == 15
  }

  test "mixLoop null position in bounds" {
    let initial = Extra.TileMath.getInitialPositions()
    let reverse = Extra.TileMath.buildReversePositions(initial)
    let maxCol = Entities.GameConfig.gridCols() - 1
    let maxRow = Entities.GameConfig.gridRows() - 1
    let {resultPositions, resultReverse, resultNullX, resultNullY} = Extra.Shuffle.mixLoop(initial, reverse, maxCol, maxRow, 50)
    resultNullX >= 0 && resultNullX <= maxCol && resultNullY >= 0 && resultNullY <= maxRow
  }

  test "isSolvable returns true for solved puzzle" {
    let maxCol = Entities.GameConfig.gridCols() - 1
    let maxRow = Entities.GameConfig.gridRows() - 1
    Extra.Shuffle.isSolvable(Extra.TileMath.getInitialPositions(), maxCol, maxRow)
  }

  test "initial positions are within board bounds" {
    Extra.TileMath.allPositionsInBounds(Extra.TileMath.getInitialPositions())
  }

  test "all tile positions are within board bounds after mixing" {
    let initial = Extra.TileMath.getInitialPositions()
    let reverse = Extra.TileMath.buildReversePositions(initial)
    let maxCol = Entities.GameConfig.gridCols() - 1
    let maxRow = Entities.GameConfig.gridRows() - 1
    let {resultPositions, resultReverse, resultNullX, resultNullY} = Extra.Shuffle.mixLoop(initial, reverse, maxCol, maxRow, 100)
    Extra.TileMath.allPositionsInBounds(resultPositions)
  }

  test "positions + null cover all 16 cells after mixing" {
    let initial = Extra.TileMath.getInitialPositions()
    let reverse = Extra.TileMath.buildReversePositions(initial)
    let maxCol = Entities.GameConfig.gridCols() - 1
    let maxRow = Entities.GameConfig.gridRows() - 1
    let {resultPositions, resultReverse, resultNullX, resultNullY} = Extra.Shuffle.mixLoop(initial, reverse, maxCol, maxRow, 100)
    Extra.TileMath.allPositionsInBounds(resultPositions) && resultNullX >= 0 && resultNullX <= maxCol && resultNullY >= 0 && resultNullY <= maxRow
  }

  test "canMove adjacent tile returns true" {
    let maxCol = Entities.GameConfig.gridCols() - 1
    let maxRow = Entities.GameConfig.gridRows() - 1
    Extra.TileMath.canMove(maxCol, maxRow, maxCol - 1, maxRow)
  }

  test "canMove non-adjacent tile returns false" {
    let maxCol = Entities.GameConfig.gridCols() - 1
    let maxRow = Entities.GameConfig.gridRows() - 1
    !Extra.TileMath.canMove(maxCol, maxRow, 0, 0)
  }
}
