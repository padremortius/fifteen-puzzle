component Components.Menu {
  property items : Array(MenuItem) = []

  style root {
    justify-content: flex-end;
    flex-wrap: wrap;
    display: flex;
    gap: 8px;
  }

  style item (label : String) {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    background: transparent;
    border: 1px solid transparent;
    color: var(--text-color);
    cursor: pointer;
    border-radius: 8px;
    text-decoration: none;
    font-family: inherit;
    font-weight: normal;
    line-height: 1;
    font-size: 1rem;
    transition: background 0.2s, border 0.2s;

    if String.isBlank(label) {
      padding: 8px;
    } else {
      padding: 6px 10px;
    }

    &:hover {
      background: rgba(0, 0, 0, 0.06);
      border-color: var(--board-bg);
    }

    svg {
      width: 20px;
      height: 20px;
      display: block;
    }
  }

  style divider {
    width: 1px;
    height: 24px;
    background: var(--board-bg);
    opacity: 0.25;
    align-self: center;
  }

  fun renderItem (item : MenuItem) : Html {
    case (item) {
      MenuItem.Link(icon, label, href, title) =>
        <a::item(label) href={href} target="_blank" title={title}>
          { icon }
          { label }
        </a>
      MenuItem.Action(icon, label, title, onClick) =>
        <button::item(label) onClick={onClick} title={title}>
          { icon }
          { label }
        </button>
      MenuItem.Divider =>
        <div::divider/>
    }
  }

  fun render : Html {
    <div::root>
      { Array.map(items, renderItem) }
    </div>
  }
}
