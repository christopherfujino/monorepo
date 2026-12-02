#include "tilesheet.h"

Map mapNew() {
  return (Map){
      .texture = LoadTexture("../../3p/game-assets/Jroatch-chr-sheet.chr.png"),
      .tilemapWidth = 128,
      .tilemapHeight = 128,
  };
}
