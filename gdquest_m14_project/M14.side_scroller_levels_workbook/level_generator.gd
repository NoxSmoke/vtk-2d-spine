extends Node2D

# We'll build this up step by step
var tile_map_layer: TileMapLayer

func _ready():
	print("=== STEP 1: Creating the foundation ===")
	step_1_create_tilemap_layer()
	
	print("=== STEP 2: Setting up the tileset ===") 
	step_2_create_basic_tileset()
	
	print("=== STEP 3: Placing our first tile ===")
	step_3_place_one_tile()
	
	print("=== Ready! Press keys 1-5 to see more examples ===")

func step_1_create_tilemap_layer():
	"""
	WHAT WE'RE DOING: Creating the TileMapLayer node
	
	Think of TileMapLayer as a canvas where we'll paint tiles.
	In Godot 4, each layer is its own node (unlike Godot 3 where
	one TileMap had multiple layers inside it).
	"""
	tile_map_layer = TileMapLayer.new()
	tile_map_layer.name = "MyLevelLayer"
	add_child(tile_map_layer)
	
	print("✓ Created TileMapLayer - this is our canvas")

func step_2_create_basic_tileset():
	"""
	WHAT WE'RE DOING: Teaching Godot about our tile images
	
	A TileSet is like a palette of tiles we can use. We need to:
	1. Load our tile image
	2. Tell Godot how big each tile is 
	3. Define which parts of the image are tiles
	"""
	
	# Create the TileSet resource
	var my_tileset = TileSet.new()
	
	# Create an AtlasSource (this connects our image to the tileset)
	var atlas_source = TileSetAtlasSource.new()
	
	# Load our tile image - CHANGE THIS PATH TO YOUR IMAGE!
	# For now, I'll use Godot's built-in icon so it definitely works
	var tile_texture = load("res://icon.svg") as Texture2D
	
	if not tile_texture:
		print("✗ ERROR: Couldn't load tile image!")
		print("  Make sure you change the path to your actual tileset image")
		return
	
	print("✓ Loaded tile image: ", tile_texture.get_size(), " pixels")
	
	# Set up the atlas source
	atlas_source.texture = tile_texture
	
	# IMPORTANT: Tell Godot how big each tile is
	# The icon is 128x128, so each "tile" is 128x128 pixels
	# CHANGE THIS to match your actual tile size (probably 16x16, 32x32, etc.)
	atlas_source.texture_region_size = Vector2i(128, 128)
	
	# Create tiles in the atlas
	# Since our icon is 128x128 and each tile is 128x128, we have exactly 1 tile at (0,0)
	atlas_source.create_tile(Vector2i(0, 0))
	
	print("✓ Created 1 tile at atlas position (0,0)")
	
	# Add the atlas source to our tileset
	# The "0" is the source ID - we can have multiple sources, but we'll use just one
	my_tileset.add_source(atlas_source, 0)
	
	# Assign this tileset to our TileMapLayer
	tile_map_layer.tile_set = my_tileset
	
	print("✓ TileSet created and assigned to layer")

func step_3_place_one_tile():
	"""
	WHAT WE'RE DOING: Actually placing a tile on the map
	
	set_cell() takes 4 parameters:
	1. position: WHERE on the grid (Vector2i)
	2. source_id: WHICH tileset source (usually 0)
	3. atlas_coords: WHICH tile from that source (Vector2i) 
	4. alternative_tile: WHICH variant of that tile (usually 0)
	"""
	
	var grid_position = Vector2i(5, 5)  # Row 5, Column 5
	var source_id = 0                   # Our main (and only) tileset source
	var atlas_coords = Vector2i(0, 0)   # The tile at position (0,0) in our image
	var alternative = 0                 # Basic version of the tile
	
	tile_map_layer.set_cell(grid_position, source_id, atlas_coords, alternative)
	
	print("✓ Placed 1 tile at grid position (5,5)")
	print("  This should appear as one Godot icon on screen")

# =================================================================
# NOW LET'S BUILD UP - Press keys 1-5 to try these examples
# =================================================================

func _input(event):
	if event is InputEventKey and event.pressed:
		match event.keycode:
			KEY_1:
				example_1_place_multiple_tiles()
			KEY_2: 
				example_2_create_border()
			KEY_3:
				example_3_create_room()
			KEY_4:
				example_4_load_from_array()
			KEY_5:
				example_5_clear_everything()

func example_1_place_multiple_tiles():
	"""
	WHAT WE'RE DOING: Placing several tiles to make a line
	
	This shows you the basic building block - calling set_cell() 
	multiple times to place tiles wherever you want.
	"""
	print("\n--- EXAMPLE 1: Multiple tiles ---")
	
	# Clear existing tiles first
	tile_map_layer.clear()
	
	# Place tiles in a horizontal line
	for x in range(3, 8):  # x goes from 3 to 7
		tile_map_layer.set_cell(Vector2i(x, 3), 0, Vector2i(0, 0), 0)
	
	print("✓ Placed 5 tiles in a horizontal line")

func example_2_create_border():
	"""
	WHAT WE'RE DOING: Using loops to create patterns
	
	This is where it gets useful for level design - instead of placing
	tiles one by one, we use loops to create shapes and patterns.
	"""
	print("\n--- EXAMPLE 2: Border ---")
	
	tile_map_layer.clear()
	
	var width = 10
	var height = 8
	
	# Create border by placing tiles on the edges
	for x in range(width):
		for y in range(height):
			# Only place tiles on the border
			if x == 0 or x == width-1 or y == 0 or y == height-1:
				tile_map_layer.set_cell(Vector2i(x, y), 0, Vector2i(0, 0), 0)
	
	print("✓ Created a ", width, "x", height, " border")

func example_3_create_room():
	"""
	WHAT WE'RE DOING: Building level "spine" - basic room shapes
	
	This is exactly what you wanted - automated creation of basic
	level structures that you can then detail by hand.
	"""
	print("\n--- EXAMPLE 3: Basic room ---")
	
	tile_map_layer.clear()
	
	# Room dimensions
	var room_x = 2
	var room_y = 2  
	var room_width = 12
	var room_height = 8
	
	# Fill the room with floor tiles (we only have one tile type for now)
	for x in range(room_x, room_x + room_width):
		for y in range(room_y, room_y + room_height):
			# Create walls on the border, floor inside
			if x == room_x or x == room_x + room_width - 1 or y == room_y or y == room_y + room_height - 1:
				# This would be a wall tile if we had different tile types
				tile_map_layer.set_cell(Vector2i(x, y), 0, Vector2i(0, 0), 0)
			# For now, we'll skip the floor since we only have one tile type
	
	# Add a door gap
	tile_map_layer.erase_cell(Vector2i(room_x + room_width // 2, room_y + room_height - 1))
	
	print("✓ Created basic room with door")

func example_4_load_from_array():
	"""
	WHAT WE'RE DOING: Level design with data
	
	This is SUPER useful for level design. You can design levels
	as simple 2D arrays where each number represents a tile type.
	
	Even with just one tile type, this shows the concept.
	"""
	print("\n--- EXAMPLE 4: Level from data array ---")
	
	tile_map_layer.clear()
	
	# Design your level as a 2D array
	# 1 = tile, 0 = empty space
	var level_data = [
		[1,1,1,1,1,1,1,1,1,1],
		[1,0,0,0,1,0,0,0,0,1],
		[1,0,1,0,1,0,1,1,0,1], 
		[1,0,1,0,0,0,1,0,0,1],
		[1,0,1,1,1,1,1,0,1,1],
		[1,0,0,0,0,0,0,0,0,1],
		[1,1,1,1,0,0,1,1,1,1],
		[1,0,0,0,0,0,0,0,0,1],
		[1,1,1,1,1,1,1,1,1,1]
	]
	
	# Convert array to tiles
	for y in range(level_data.size()):
		for x in range(level_data[y].size()):
			if level_data[y][x] == 1:  # 1 means "place a tile"
				tile_map_layer.set_cell(Vector2i(x, y), 0, Vector2i(0, 0), 0)
	
	print("✓ Created level from data array")
	print("  This is your 'spine' - the basic structure you can then detail!")

func example_5_clear_everything():
	"""
	WHAT WE'RE DOING: Cleaning up
	
	Sometimes you need to start over!
	"""
	print("\n--- EXAMPLE 5: Clear all ---")
	tile_map_layer.clear()
	print("✓ Cleared all tiles")

# =================================================================
# EXPLANATION OF WHY THIS IS USEFUL FOR YOUR LEVEL DESIGN:
# =================================================================

"""
RIGHT NOW we're using just one tile (the Godot icon), but here's 
what this becomes when you have a real tileset:

1. SPEED: Instead of painting 100+ tiles by hand, write a few lines
   of code to generate room layouts, corridors, etc.

2. CONSISTENCY: All your rooms follow the same rules and patterns

3. DATA-DRIVEN: Design levels in text files, spreadsheets, or simple
   arrays. Non-programmers can contribute.

4. ITERATION: Change the generation rules and regenerate dozens of 
   rooms instantly.

NEXT STEPS for your actual level design:
1. Get your real tileset image working
2. Set up proper tile mapping (wall tile, floor tile, etc.)  
3. Create functions for common room shapes
4. Build up a library of level generation patterns

This foundation handles all the TileMapLayer technical stuff - you 
just focus on the level design logic!
"""