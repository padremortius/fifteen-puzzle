module Entities.GameConfig {
  fun mixCount : Number { 300 }
  fun gridCols : Number { 4 }
  fun gridRows : Number { 4 }
  fun tileCount : Number { gridCols() * gridRows() - 1 }
}
