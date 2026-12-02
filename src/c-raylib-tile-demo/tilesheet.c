#include <assert.h> // assert()
#include <stdlib.h> // abort()

#include "tilesheet.h"

constexpr Color tint = {0xFF, 0xFF, 0xFF, 0xFF};

Map mapNew() {
  return (Map){
      .texture = LoadTexture("../../3p/game-assets/Jroatch-chr-sheet.chr.png"),
      .tilemapWidth = 128,
      .tilemapHeight = 128,
      .tileSize = {.x = 8, .y = 8},
  };
}

void mapDrawTile(Map map, size_t index, Vector2 pos) {
  size_t y = 0;
  // TODO: Use division & modulo
  size_t x = map.tileSize.x * index;
  while (x >= map.tilemapWidth) {
    x -= 128;
    y += map.tileSize.y;
    if (y >= map.tilemapHeight) {
      abort();
    }
  }
  const Rectangle rect = {
      .x = x, .y = y, .width = map.tileSize.x, .height = map.tileSize.y};
  DrawTextureRec(map.texture, rect, pos, tint);
}

void mapDrawString(Map map, const char *str, Vector2 pos) {
  char *ptr = (char *)str;
  size_t x = pos.x;
  while (*ptr) {
    char ch = *(ptr++);
    assert(ch >= 32 && ch <= 127);
    mapDrawTile(map, ch, (Vector2){.x = x, .y = pos.y});
    x += map.tileSize.x;
  }
}
