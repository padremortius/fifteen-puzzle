component Layout.Footer {
  connect Stores.Application exposing { locale }

  style footer {
    text-align: center;
    color: var(--text-color);
    font-size: var(--footer-size);
    padding: 8px 0 4px;

    &::before {
      content: "";
      display: block;
      width: 80%;
      height: 1px;
      margin: 0 auto 8px;
      background: var(--footer-line-color);
    }

    a {
      color: var(--link-color);
    }
  }

  fun render : Html {
    <div::footer>
        <div>
          <span>{ Modules.Translations.footerMsg1(locale) }</span>

          <br/>

          <span>{ Modules.Translations.footerMsg2(locale) } <a href={ Config.githubUrl() }>"Github"</a></span>
        </div>    
    </div>
  }
}
