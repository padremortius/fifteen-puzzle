component Components.GameTitle {
  connect Stores.Application exposing { locale }

  style title {
    color: var(--text-color);
    margin-bottom: 20px;
    font-size: var(--title-size);
  }

  fun render : Html {
    <h1::title>{ Modules.Translations.title(locale) }</h1>
  }
}
