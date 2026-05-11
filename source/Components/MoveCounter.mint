component Components.MoveCounter {
  connect Stores.Game exposing { clicks }
  connect Stores.Application exposing { locale }

  style info {
    margin-top: 15px;
    text-align: center;
    color: var(--text-color);
    font-size: var(--body-size);
  }

  style moves {
    font-weight: bold;
    color: var(--text-color);
  }

  fun render : Html {
    <div::info data-selector="move-counter">
      { Modules.Translations.movesLabel(locale) }
      <span::moves data-selector="moves-count">
        "#{clicks}"
      </span>
    </div>
  }
}
