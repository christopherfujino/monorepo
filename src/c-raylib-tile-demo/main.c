#include <stddef.h> // size_t
#include <stdlib.h> // abort()

#include "tilesheet.h"
#include "raylib.h"

// NTSC NES
constexpr Vector2 resolution = {.x = 256, .y = 224};
constexpr float scalingFactor = 3;
constexpr Vector2 windowDims = {.x = resolution.x * scalingFactor,
                                .y = resolution.y * scalingFactor};
constexpr Color tint = {0xFF, 0xFF, 0xFF, 0xFF};
constexpr Vector2 tile = {.x = 8, .y = 8};
constexpr size_t fps = 60;

void drawTile(Map map, size_t index) {
  constexpr Vector2 pos = {0, 0};
  size_t y = 0;
  size_t x = tile.x * index;
  while (x >= map.tilemapWidth) {
    x -= 128;
    y += tile.y;
    if (y >= map.tilemapHeight) {
      abort();
    }
  }
  const Rectangle rect = {
      .x = x, .y = y, .width = tile.x, .height = tile.y};
  DrawTextureRec(map.texture, rect, pos, tint);
}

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
  float dt = 0;
  size_t index = 0;
  while (!WindowShouldClose()) {
    dt += GetFrameTime();
    constexpr float tileInterval = 0.125;
    if (dt > tileInterval) {
      dt -= tileInterval;
      index += 1;
    }
    BeginDrawing();
    {
      ClearBackground((Color){0, 0, 0, 0xFF});
      BeginMode2D(camera);
      {
        drawTile(map, index);
      }
      EndMode2D();

      //DrawFPS(10, 10);
    }
    EndDrawing();
  }
}
