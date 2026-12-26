{ caddy, sources, ... }:

caddy.withPlugins {
  plugins = [
    "github.com/mholt/caddy-l4@${sources.caddy-l4.version}"
  ];

  hash = "sha256-kQXG/LLA+PDQTq25U/h+aG02xvqRt/j+F1nNny7CRu8=";
}
