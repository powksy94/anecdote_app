/// True when the URL points to a Wikimedia PNG rendering of an SVG file
/// (e.g. ".../Aspartame.svg/500px-Aspartame.svg.png"). Those renders are
/// usually diagrams or logos drawn in black on a transparent background,
/// so they vanish on a dark card unless a light background is put behind them.
bool isSvgRender(String url) => url.toLowerCase().contains('.svg');
