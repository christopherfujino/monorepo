#ifndef MONOREPO_SRC_C_RAYLIB_TILE_DEMO_JROATCH_TILESHEET_H
#define MONOREPO_SRC_C_RAYLIB_TILE_DEMO_JROATCH_TILESHEET_H

#include <stddef.h> // size_t

#include "raylib.h"

typedef struct {
  Texture2D texture;
  size_t tilemapWidth;
  size_t tilemapHeight;
} Map;

Map mapNew();

#endif // MONOREPO_SRC_C_RAYLIB_TILE_DEMO_JROATCH_TILESHEET_H
