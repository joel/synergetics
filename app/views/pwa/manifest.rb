# frozen_string_literal: true

module Views
  module Pwa
    class Manifest < Views::Base
      def view_template
        plain <<~JSON
          {
            "name": "Synergetics",
            "icons": [
              {
                "src": "/icon.png",
                "type": "image/png",
                "sizes": "512x512"
              },
              {
                "src": "/icon.png",
                "type": "image/png",
                "sizes": "512x512",
                "purpose": "maskable"
              }
            ],
            "start_url": "/",
            "display": "standalone",
            "scope": "/",
            "description": "Synergetics.",
            "theme_color": "red",
            "background_color": "red"
          }
        JSON
      end
    end
  end
end
