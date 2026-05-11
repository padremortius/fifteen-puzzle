component Layout.Page {
  connect Stores.Application exposing { isDarkMode, setMobile }
  fun handleMediaChange(matches : Bool) : Promise(Void) {
    setMobile(matches)
  }

  fun componentDidMount : Promise(Void) {
    Window.addMediaQueryListener("(max-width: 768px)", handleMediaChange)
    Promise.never()
  }

  style main {
    position: fixed;
    top: 0;
    left: 0;
    width: 100vw;
    height: 100vh;
    overflow: hidden;
    display: flex;
    flex-direction: column;
    align-items: center;
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    background: var(--bg-gradient);
    font-family: var(--font-family);
  }

  style gameArea {
    flex: 1;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 48px 20px 0;
    width: 100%;
  }

  fun render : Html {
    <main::main style={Stores.Theme.style(isDarkMode)}>
      <Layout.Header/>
      <div::gameArea>
        <Pages.Game/>
      </div>
      <Layout.Footer/>
    </main>
  }
}
