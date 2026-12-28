#ifndef __MONOREPO_SRC_FARM_SIM_INCLUDE_GLOBALS_H
#define __MONOREPO_SRC_FARM_SIM_INCLUDE_GLOBALS_H

#include <stddef.h> // size_t

constexpr int SCREEN_HEIGHT = 900;
constexpr int WORLD_HEIGHT = SCREEN_HEIGHT * 2;

constexpr int SCREEN_WIDTH = 1600;
constexpr int WORLD_WIDTH = SCREEN_WIDTH * 2;

constexpr int FPS = 60;
constexpr int LOADING_FPS = 15;

// pixels per second
constexpr float AVATAR_SPEED = 350;

// Tiles
// Size of tile (8x8 or 16x16), set in register 0x2105
// The map is a 2 dimensional array (32x32, 64x32, 32x64 or 64x64) of tile indexes.

constexpr size_t tileSizeX = 16;
constexpr size_t tileSizeY = 16;

/// matrix of tile indices
constexpr size_t mapSizeX = 32;
constexpr size_t mapSizeY = 32;

#endif // __MONOREPO_SRC_FARM_SIM_INCLUDE_GLOBALS_H
