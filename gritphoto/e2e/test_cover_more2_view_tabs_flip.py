def test_reopen_closed_tab_brings_the_closed_document_back(page):
    page.evaluate("window.gritphoto.engine.newDocument(30, 20, 'ToClose', 'white')")
    names = lambda: page.evaluate("window.gritphoto.engine.projects.map((p) => p.name)")
    assert "ToClose" in names()
    page.evaluate("window.gritphoto.commands.run('close-document')")
    page.wait_for_function("!window.gritphoto.engine.projects.some((p) => p.name === 'ToClose')", timeout=10000)
    page.evaluate("window.gritphoto.commands.run('reopen-closed-tab')")
    page.wait_for_function("window.gritphoto.engine.current && window.gritphoto.engine.current.name === 'ToClose'", timeout=15000)
    assert page.evaluate("(() => { const c = window.gritphoto.engine.flattened(); return [c.width, c.height]; })()") == [30, 20]


def test_flip_view_mirrors_the_view_and_flips_back(page):
    page.evaluate("window.gritphoto.engine.newDocument(40, 40, 'F', 'white')")
    assert not page.evaluate("window.gritphoto.engine.current.viewport.flipped")
    page.evaluate("window.gritphoto.commands.run('flip-view-h')")
    assert page.evaluate("window.gritphoto.engine.current.viewport.flipped") is True
    page.evaluate("window.gritphoto.commands.run('flip-view-h')")
    assert not page.evaluate("window.gritphoto.engine.current.viewport.flipped")
