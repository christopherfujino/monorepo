#include <assert.h> // assert()
#include <stdlib.h> // abort()

#include "tilesheet.h"

constexpr Color tint = {0xFF, 0xFF, 0xFF, 0xFF};

void avatarUpdate(Avatar *avatar, float dt) {
  constexpr float distancePerFrame = 4;
  constexpr float secondsPerFrame = 0.125;
  unsigned char framesPerAnimation = 0;
  avatar->dt += dt;
  switch (avatar->tag) {
  case avatarGirl:
    // TODO: lift these to static
    framesPerAnimation = 2;
    break;
  case avatarBoy:
    framesPerAnimation = 2;
    break;
  }
  // Linearly interpolate motion
  avatar->pos.x += distancePerFrame * dt / secondsPerFrame;
  if (avatar->dt > secondsPerFrame) {
    avatar->dt -= secondsPerFrame;
    avatar->animationIdx += 1;
    if (avatar->animationIdx >= framesPerAnimation) {
      avatar->animationIdx = 0;
    }
  }
}

Map mapNew(Window *) {
  return (Map){
      .texture = LoadTexture("../../3p/game-assets/Jroatch-chr-sheet.chr.png"),
      .tilemapWidth = 128,
      .tilemapHeight = 128,
      .tileSize = {.x = 8, .y = 8},
  };
}

// TODO: Make inline, use division & modulo, all ints
void mapDrawTile(Map map, size_t index, Vector2 pos) {
  size_t y = 0;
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

void mapDrawAvatar(Map map, Avatar avatar) {
  switch (avatar.tag) {
  case avatarGirl:
    mapDrawTile(map, 186, avatar.pos);
    mapDrawTile(map, 187,
                (Vector2){
                    .x = avatar.pos.x + map.tileSize.x,
                    .y = avatar.pos.y,
                });
    mapDrawTile(map, 188 + avatar.animationIdx * 2,
                (Vector2){
                    .x = avatar.pos.x,
                    .y = avatar.pos.y + map.tileSize.y,
                });
    mapDrawTile(map, 189 + avatar.animationIdx * 2,
                (Vector2){
                    .x = avatar.pos.x + map.tileSize.x,
                    .y = avatar.pos.y + map.tileSize.y,
                });
    break;
  case avatarBoy:
    mapDrawTile(map, 216 + avatar.animationIdx * 4,
        avatar.pos);
    mapDrawTile(map, 217 + avatar.animationIdx * 4,
                (Vector2){
                    .x = avatar.pos.x + map.tileSize.x,
                    .y = avatar.pos.y,
                });
    mapDrawTile(map, 218 + avatar.animationIdx * 4,
                (Vector2){
                    .x = avatar.pos.x,
                    .y = avatar.pos.y + map.tileSize.y,
                });
    mapDrawTile(map, 219 + avatar.animationIdx * 4,
                (Vector2){
                    .x = avatar.pos.x + map.tileSize.x,
                    .y = avatar.pos.y + map.tileSize.y,
                });
    break;
  }
}
