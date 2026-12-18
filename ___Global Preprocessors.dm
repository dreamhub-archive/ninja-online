#define floor(x) round(x)
#define ceil(x) -floor(-(x))
#define inner(x) x<0 ? ceil(x) : floor(x)
#define outer(x) x<0 ? floor(x) : ceil(x)
#define TILE_SIZE 32
#define TICK 0.5

var
	list/Cardinal = list(NORTH, EAST, SOUTH, WEST)