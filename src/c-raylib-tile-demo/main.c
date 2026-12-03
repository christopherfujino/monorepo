#include <stddef.h> // size_t
#include <stdio.h>  // printf()

#include "raylib.h"
#include "tilesheet.h"
#include "window.h"

constexpr float indexVelCap = 4;
constexpr float velocityScale = 15.0;
constexpr float decelerationScale = velocityScale / 1.25;
static float index = 0;
static float indexVelocity = 0;
Avatar girl = (Avatar){
    .tag = avatarGirl,
    .animationIdx = 0,
    .pos = {.x = 10, .y = 75},
};

void update(double dt) {
  // TODO: https://x.com/rfleury/status/2125665837038391646
  if (indexVelocity > 0) {
    indexVelocity -= dt * decelerationScale;
    if (indexVelocity < 0) {
      indexVelocity = 0;
    }
  } else if (indexVelocity < 0) {
    indexVelocity += dt * decelerationScale;
    if (indexVelocity > 0) {
      indexVelocity = 0;
    }
  }
  if (IsKeyDown(KEY_LEFT)) {
    indexVelocity -= dt * velocityScale;
    if (indexVelocity < -indexVelCap) {
      indexVelocity = -indexVelCap;
    }
  }
  if (IsKeyDown(KEY_RIGHT)) {
    indexVelocity += dt * velocityScale;
    if (indexVelocity > indexVelCap) {
      indexVelocity = indexVelCap;
    }
  }
  index += indexVelocity;
  if (index < 0) {
    index = 0;
  } else if (index > 0xFF) {
    index = 0xFF;
  }
  printf("Acc = %f; Index = %f\n", indexVelocity, index);
  avatarUpdate(&girl, dt);
}

void render(Window window, Map map) {
  char indexString[7] = "";
  snprintf(indexString, sizeof(indexString), "%3.1f", index);
  BeginDrawing();
  {
    ClearBackground((Color){0, 0, 0, 0xFF});
    BeginMode2D(window.camera);
    {
      DrawText(indexString, 0, 0, map.tileSize.y, WHITE);
      mapDrawTile(map, (size_t)index, (Vector2){.x = 32, .y = 0});
      mapDrawString(map, "Hello, world!", (Vector2){.x = 0, .y = 32});
      mapDrawAvatar(map, girl);
    }
    EndMode2D();

    // DrawFPS(10, 10);
  }
  EndDrawing();
}

int main() {
  Window window = windowNew();
  Map map = mapNew(&window);
  while (!WindowShouldClose()) {
    float dt = GetFrameTime();
    update(dt);
    render(window, map);
  }

  windowDispose(&window);
}
