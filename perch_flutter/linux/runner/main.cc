#include <gdk/gdk.h>

#include "my_application.h"

int main(int argc, char** argv) {
  // Prefer X11 (Xwayland) over native Wayland: under niri the Flutter GTK
  // window never maps on the Wayland backend (first frame never arrives), so
  // the app runs invisibly. Falls back to Wayland where there's no X server.
  // GDK_BACKEND in the environment still overrides this.
  gdk_set_allowed_backends("x11,wayland");

  g_autoptr(MyApplication) app = my_application_new();
  return g_application_run(G_APPLICATION(app), argc, argv);
}
