#include <3ds.h>
#include <stdio.h>

int main(void) {
   gfxInitDefault();
   consoleInit(GFX_TOP, NULL);
   printf("Homebrew Launcher Host (000400000D921E00)\n\n");
   printf("Luma3DS hb:ldr did not hijack this title.\n");
   printf("Check sdmc:/luma/config.ini:\n  hbldr_3dsx_titleid = 000400000d921e00\n\n");
   printf("Press START to exit.\n");
   while (aptMainLoop()) {
      hidScanInput();
      if (hidKeysDown() & KEY_START) break;
      gfxFlushBuffers(); gfxSwapBuffers(); gspWaitForVBlank();
   }
   gfxExit();
   return 0;
}
