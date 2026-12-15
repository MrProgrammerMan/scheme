{ inputs, self, ... }: {
  perSystem = { system, pkgs, lib, self', ... }:
    let
      # Static server for the project dir. Adds an ETag built from the file's
      # mtime in nanoseconds + size, so the viewer catches every recompile
      # (Last-Modified alone has 1 s resolution).
      serve = pkgs.writeText "serve.py" ''
        import http.server, os, sys, threading, webbrowser

        PORT = int(os.environ.get("PORT", "7000"))
        OPEN = "NO_OPEN" not in os.environ

        class Handler(http.server.SimpleHTTPRequestHandler):
            def log_message(self, *args):
                pass

            def end_headers(self):
                path = self.translate_path(self.path)
                if os.path.isfile(path):
                    st = os.stat(path)
                    self.send_header("ETag", f'"{st.st_mtime_ns:x}-{st.st_size:x}"')
                self.send_header("Cache-Control", "no-store")
                super().end_headers()

        try:
            server = http.server.ThreadingHTTPServer(("localhost", PORT), Handler)
        except OSError as e:
            sys.exit(f"serve: can't bind localhost:{PORT}: {e.strerror}")

        url = f"http://localhost:{PORT}/viewer.html"
        print(f"  viewer: {url}", file=sys.stderr)
        if OPEN:
            threading.Timer(0.3, webbrowser.open, [url]).start()
        server.serve_forever()
      '';

      dev = pkgs.writeShellApplication {
        name = "dev";
        runtimeInputs = [ pkgs.python3 pkgs.xdg-utils ];
        text = ''
          if [ ! -f viewer.html ]; then
            echo "dev: no viewer.html in $PWD, run from the project root" >&2
            exit 1
          fi

          python3 ${serve} &
          serve_pid=$!

          cleanup() {
            kill "$serve_pid" 2>/dev/null || true
            wait "$serve_pid" 2>/dev/null || true
          }
          trap cleanup EXIT
          trap 'exit 130' INT
          trap 'exit 143' TERM HUP

          # bail out if the server died on startup (e.g. port already taken)
          sleep 0.3
          kill -0 "$serve_pid" 2>/dev/null || exit 1

          # foreground: typix watch owns the terminal; Ctrl+C ends everything
          ${self'.apps.watch.program}
        '';
      };
    in
    {
      apps.watch = {
        type = "app";
        program = lib.getExe (inputs.typix.lib.${system}.watchTypstProject self.typstargs);
      };

      apps.dev = {
        type = "app";
        program = lib.getExe dev;
        meta.description = "Serve viewer.html + main.pdf and run typix watch";
      };

      apps.default = self'.apps.dev;
    };
}
