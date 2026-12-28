#ifndef MONOREPO_SRC_C_RAYLIB_TILE_DEMO_TILESHEET_H
#define MONOREPO_SRC_C_RAYLIB_TILE_DEMO_TILESHEET_H

#include <stddef.h> // size_t

#include "raylib.h"
#include "window.h"

typedef enum {
  arrowUp,
  arrowRight,
  arrowDown,
  arrowLeft,
} Arrow;

typedef struct {
  enum : unsigned char {
    avatarGirl,
    avatarBoy,
  } tag;
  enum : unsigned char {
    directionLeft,
    directionRight,
  } direction;
  unsigned char animationIdx;
  Vector2 pos;
  /// Keep track of time since animation frame changed.
  float dt;
} Avatar;

void avatarUpdate(Avatar *avatar, float dt);

typedef struct {
  Texture2D texture;
  size_t tilemapWidth;
  size_t tilemapHeight;
  Vector2 tileSize;
} Map;

Map mapNew(Window *);

void mapDrawTile(Map map, size_t index, Vector2 pos);
void mapDrawString(Map map, const char *str, Vector2 pos);
void mapDrawArrow(Map map, Arrow arrow, Vector2 pos);
void mapDrawAvatar(Map map, Avatar avatar);

#endif // MONOREPO_SRC_C_RAYLIB_TILE_DEMO_JROATCH_TILESHEET_H
