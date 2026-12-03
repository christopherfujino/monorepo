#ifndef MONOREPO_SRC_C_RAYLIB_TILE_DEMO_WINDOW_H
#define MONOREPO_SRC_C_RAYLIB_TILE_DEMO_WINDOW_H

#include <stdio.h>  // printf()
#include <stdlib.h> // abort()

#include "raylib.h"

typedef struct {
  Vector2 resolution;
  float scalingFactor;
  Vector2 windowDims;
  unsigned int fps;
  Camera2D camera;
} Window;

static inline Window windowNew() {
  // NTSC NES
  constexpr int resolutionX = 256;
  constexpr int resolutionY = 224;
  constexpr int scalingFactor = 3;
  auto window = (Window){
      .resolution = {.x = resolutionX, .y = resolutionY},
      .scalingFactor = scalingFactor,
      .windowDims =
          (Vector2){
              .x = resolutionX * scalingFactor,
              .y = resolutionY * scalingFactor,
          },
      .fps = 60,
      .camera =
          (Camera2D){
              .offset = {0, 0},
              .target = {0, 0},
              .rotation = 0.0,
              .zoom = scalingFactor,
          },
  };
  InitWindow(window.windowDims.x, window.windowDims.y, "NES-like");
  printf("%f X %f\n", window.windowDims.x, window.windowDims.y);
  SetTargetFPS(window.fps);
  return window;
}

void windowDispose(Window *window);

#endif // MONOREPO_SRC_C_RAYLIB_TILE_DEMO_WINDOW_H
