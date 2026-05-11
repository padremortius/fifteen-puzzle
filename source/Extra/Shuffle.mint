module Extra.Shuffle {
  fun mixLoop(positions : Map(Number, Tuple(Number, Number)), reverse : Map(Number, Number), x : Number, y : Number, count : Number) : Tuple(Map(Number, Tuple(Number, Number)), Map(Number, Number), Number, Number) {
    if (count <= 0) {
      { positions, reverse, x, y }
    } else {
      let moves = Extra.TileMath.getMoves(x, y)
      let size = Array.size(moves)
      if (size == 0) {
        { positions, reverse, x, y }
      } else {
        let rndIdx = Math.floor(Math.random() * size)
        let move = Maybe.withDefault(Array.at(moves, rndIdx), { 0, 0 })
        let {mx, my} = move
        let value = Extra.TileMath.getValueAtPositionFast(reverse, mx, my)
        let newPositions = Map.set(positions, value, { x, y })
        let key = Extra.TileMath.reverseKey(x, y)
        let newReverse = Map.set(reverse, key, value)
        mixLoop(newPositions, newReverse, mx, my, count - 1)
      }
    }
  }

  fun isSolvableFast(positions : Map(Number, Tuple(Number, Number)), reverse : Map(Number, Number), nullX : Number, nullY : Number) : Bool {
    let cols = Entities.GameConfig.gridCols()
    let rows = Entities.GameConfig.gridRows()
    let flat = buildFlat(positions, reverse, nullX, nullY, cols, rows)
    let inv = countInversions(flat)
    let blankRowFromBottom = rows - nullY
    (inv + blankRowFromBottom) % 2 == 1
  }

  fun isSolvable(positions : Map(Number, Tuple(Number, Number)), nullX : Number, nullY : Number) : Bool {
    isSolvableFast(positions, Extra.TileMath.buildReversePositions(positions), nullX, nullY)
  }

  fun buildFlat(positions : Map(Number, Tuple(Number, Number)), reverse : Map(Number, Number), nullX : Number, nullY : Number, cols : Number, rows : Number) : Array(Number) {
    buildFlatLoop(positions, reverse, nullX, nullY, cols, rows, 0, 0, [])
  }

  fun buildFlatLoop(positions : Map(Number, Tuple(Number, Number)), reverse : Map(Number, Number), nullX : Number, nullY : Number, cols : Number, rows : Number, row : Number, col : Number, acc : Array(Number)) : Array(Number) {
    if (row >= rows) {
      acc
    } else if (col >= cols) {
      buildFlatLoop(positions, reverse, nullX, nullY, cols, rows, row + 1, 0, acc)
    } else {
      let value = if (col == nullX && row == nullY) {
        Entities.GameConfig.tileCount() + 1
      } else {
        Extra.TileMath.getValueAtPositionFast(reverse, col, row)
      }
      buildFlatLoop(positions, reverse, nullX, nullY, cols, rows, row, col + 1, Array.push(acc, value))
    }
  }

  fun countInversions(arr : Array(Number)) : Number {
    countInvLoop(arr, 0, 0)
  }

  fun countInvLoop(arr : Array(Number), i : Number, count : Number) : Number {
    let size = Array.size(arr)
    if (i >= size - 1) {
      count
    } else {
      countInvJLoop(arr, i, i + 1, count)
    }
  }

  fun countInvJLoop(arr : Array(Number), i : Number, j : Number, count : Number) : Number {
    let size = Array.size(arr)
    if (j >= size) {
      countInvLoop(arr, i + 1, count)
    } else {
      let vi = Maybe.withDefault(Array.at(arr, i), 0)
      let vj = Maybe.withDefault(Array.at(arr, j), 0)
      let newCount = if (vi > vj) { count + 1 } else { count }
      countInvJLoop(arr, i, j + 1, newCount)
    }
  }
}
