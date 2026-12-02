#include <stddef.h> // size_t
#include <stdio.h>  // printf()
#include <stdlib.h> // abort()

#include "raylib.h"
#include "tilesheet.h"

// NTSC NES
constexpr Vector2 resolution = {.x = 256, .y = 224};
constexpr float scalingFactor = 3;
constexpr Vector2 windowDims = {.x = resolution.x * scalingFactor,
                                .y = resolution.y * scalingFactor};
constexpr size_t fps = 60;

int main() {
  InitWindow(windowDims.x, windowDims.y, "NES-like");
  Camera2D camera = (Camera2D){
      .offset = {0, 0},
      .target = {0, 0},
      .rotation = 0.0,
      .zoom = scalingFactor,
  };
  Map map = mapNew();
  SetTargetFPS(fps);
  //float dt = 0;
  long index = 0;
  char indexString[5] = "";
  while (!WindowShouldClose()) {
    // dt += GetFrameTime();
    // constexpr float tileInterval = 0.125;
    // if (dt > tileInterval) {
    //   dt -= tileInterval;
    //   index += 1;
    // }
    int key = 0;
    while ((key = GetKeyPressed())) {
      switch (key) {
      case KEY_LEFT:
        index -= 1;
        if (index < 0) {
          index = 0;
        }
        break;
      case KEY_RIGHT:
        index += 1;
        break;
      default:
        printf("unidentified key = %d\n", key);
        break;
      }
    }
    BeginDrawing();
    {
      ClearBackground((Color){0, 0, 0, 0xFF});
      BeginMode2D(camera);
      {
        snprintf(indexString, sizeof(indexString), "%ld", index);
        DrawText(indexString, 0, 0, map.tileSize.y, WHITE);
        mapDrawTile(map, index, (Vector2){.x = 16, .y = 0});
        mapDrawString(map, "Hello, world!", (Vector2){.x = 0, .y = 32});
      }
      EndMode2D();

      // DrawFPS(10, 10);
    }
    EndDrawing();
  }
}
