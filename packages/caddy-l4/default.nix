{ caddy, sources, ... }:

caddy.withPlugins {
  plugins = [
    "github.com/mholt/caddy-l4@${sources.caddy-l4.version}"
  ];

  hash = "sha256-twZqaTXvLUkywYEut5nYvFM3zoXa8AotXltz+gUZV30=";
}
