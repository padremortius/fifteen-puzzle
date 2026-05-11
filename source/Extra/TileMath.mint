module Extra.TileMath {
  fun getInitialPositions : Map(Number, Tuple(Number, Number)) {
    let m = Map.empty()
    let m1 = Map.set(m, 1, { 0, 0 })
    let m2 = Map.set(m1, 2, { 1, 0 })
    let m3 = Map.set(m2, 3, { 2, 0 })
    let m4 = Map.set(m3, 4, { 3, 0 })
    let m5 = Map.set(m4, 5, { 0, 1 })
    let m6 = Map.set(m5, 6, { 1, 1 })
    let m7 = Map.set(m6, 7, { 2, 1 })
    let m8 = Map.set(m7, 8, { 3, 1 })
    let m9 = Map.set(m8, 9, { 0, 2 })
    let m10 = Map.set(m9, 10, { 1, 2 })
    let m11 = Map.set(m10, 11, { 2, 2 })
    let m12 = Map.set(m11, 12, { 3, 2 })
    let m13 = Map.set(m12, 13, { 0, 3 })
    let m14 = Map.set(m13, 14, { 1, 3 })
    Map.set(m14, 15, { 2, 3 })
  }

  fun getMoves(x : Number, y : Number) : Array(Tuple(Number, Number)) {
    let maxX = Entities.GameConfig.gridCols() - 1
    let maxY = Entities.GameConfig.gridRows() - 1
    let acc = if (x > 0) { [{ x - 1, y }] } else { [] }
    let acc2 = if (x < maxX) { Array.push(acc, { x + 1, y }) } else { acc }
    let acc3 = if (y > 0) { Array.push(acc2, { x, y - 1 }) } else { acc2 }
    if (y < maxY) { Array.push(acc3, { x, y + 1 }) } else { acc3 }
  }
   fun reverseKey(col : Number, row : Number) : Number {
    row * Entities.GameConfig.gridCols() + col
  }

  fun buildReversePositions(positions : Map(Number, Tuple(Number, Number))) : Map(Number, Number) {
    buildReverseLoop(positions, 1, Map.empty())
  }

  fun buildReverseLoop(positions : Map(Number, Tuple(Number, Number)), tileNumber : Number, acc : Map(Number, Number)) : Map(Number, Number) {
    if (tileNumber > Entities.GameConfig.tileCount()) {
      acc
    } else {
      let pos = Maybe.withDefault(Map.get(positions, tileNumber), { 0, 0 })
      let {col, row} = pos
      buildReverseLoop(positions, tileNumber + 1, Map.set(acc, reverseKey(col, row), tileNumber))
    }
  }

  fun getValueAtPositionFast(reverse : Map(Number, Number), col : Number, row : Number) : Number {
    Maybe.withDefault(Map.get(reverse, reverseKey(col, row)), 0)
  }

  fun isVictory(positions : Map(Number, Tuple(Number, Number))) : Bool {
    isVictoryLoop(positions, getInitialPositions(), 1)
  }

  fun isVictoryFast(positions : Map(Number, Tuple(Number, Number)), initial : Map(Number, Tuple(Number, Number))) : Bool {
    isVictoryLoop(positions, initial, 1)
  }

  fun isVictoryLoop(positions : Map(Number, Tuple(Number, Number)), initial : Map(Number, Tuple(Number, Number)), tileNumber : Number) : Bool {
    if (tileNumber > Entities.GameConfig.tileCount()) {
      true
    } else {
      let pos = Maybe.withDefault(Map.get(positions, tileNumber), { 0, 0 })
      let expected = Maybe.withDefault(Map.get(initial, tileNumber), { 0, 0 })
      let {col, row} = pos
      let {ex, ey} = expected
      col == ex && row == ey && isVictoryLoop(positions, initial, tileNumber + 1)
    }
  }

  fun allPositionsInBounds(positions : Map(Number, Tuple(Number, Number))) : Bool {
    allInBoundsLoop(positions, 1)
  }

  fun allInBoundsLoop(positions : Map(Number, Tuple(Number, Number)), tileNumber : Number) : Bool {
    if (tileNumber > Entities.GameConfig.tileCount()) {
      true
    } else {
      let pos = Maybe.withDefault(Map.get(positions, tileNumber), { -1, -1 })
      let {col, row} = pos
      let maxCol = Entities.GameConfig.gridCols() - 1
      let maxRow = Entities.GameConfig.gridRows() - 1
      col >= 0 && col <= maxCol && row >= 0 && row <= maxRow && allInBoundsLoop(positions, tileNumber + 1)
    }
  }

  fun canMove(nullX : Number, nullY : Number, col : Number, row : Number) : Bool {
    let vertical = (col - 1 == nullX || col + 1 == nullX) && row == nullY
    let horizontal = (row - 1 == nullY || row + 1 == nullY) && col == nullX
    vertical || horizontal
  }

  fun resolveSwipe(startX : Number, startY : Number, endX : Number, endY : Number) : Tuple(Number, Number) {
    let deltaX = endX - startX
    let deltaY = endY - startY
    let absDx = Math.abs(deltaX)
    let absDy = Math.abs(deltaY)
    if (absDx > 10 || absDy > 10) {
      if (absDx > absDy) {
        { if (deltaX > 0) { 1 } else { -1 }, 0 }
      } else {
        { 0, if (deltaY > 0) { 1 } else { -1 } }
      }
    } else {
      { 0, 0 }
    }
  }
}
