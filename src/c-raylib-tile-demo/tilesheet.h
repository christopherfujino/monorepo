#ifndef MONOREPO_SRC_C_RAYLIB_TILE_DEMO_JROATCH_TILESHEET_H
#define MONOREPO_SRC_C_RAYLIB_TILE_DEMO_JROATCH_TILESHEET_H

#include <stddef.h> // size_t

#include "raylib.h"

typedef struct {
  Texture2D texture;
  size_t tilemapWidth;
  size_t tilemapHeight;
  Vector2 tileSize;
} Map;

Map mapNew();

void mapDrawTile(Map map, size_t index, Vector2 pos);
void mapDrawString(Map map, const char *str, Vector2 pos);

#endif // MONOREPO_SRC_C_RAYLIB_TILE_DEMO_JROATCH_TILESHEET_H
