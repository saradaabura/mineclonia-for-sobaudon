-- Bundled LifelessAI music discs (sounds: mcl_jukebox_kayos_<slug>.ogg).
-- See LICENSE-kayos-music.txt for attribution / rights note.

local record_textures = {
	"mcl_jukebox_record_13.png",
	"mcl_jukebox_record_wait.png",
	"mcl_jukebox_record_blocks.png",
	"mcl_jukebox_record_far.png",
	"mcl_jukebox_record_chirp.png",
	"mcl_jukebox_record_strad.png",
	"mcl_jukebox_record_mellohi.png",
	"mcl_jukebox_record_mall.png",
}

-- slug, human-readable title, comparator output (1–15 like vanilla discs)
local tracks = {
	{ "void", "Void", 2 },
	{ "static", "Static", 3 },
	{ "rust", "Rust", 4 },
	{ "ruin", "Ruin", 5 },
	{ "flicker", "Flicker", 6 },
	{ "fracture", "Fracture", 7 },
	{ "chaos", "Chaos", 8 },
	{ "shards", "Shards", 9 },
	{ "echoes", "Echoes", 10 },
	{ "storm", "Storm", 11 },
	{ "abyss", "Abyss", 12 },
	{ "drift", "Drift", 13 },
	{ "hollow", "Hollow", 14 },
	{ "primal", "Primal", 15 },
}

for i, row in ipairs(tracks) do
	local slug, title, comp = row[1], row[2], row[3]
	mcl_jukebox.register_record_definition({
		title = title,
		author = "LifelessAI",
		id = "k_" .. slug,
		texture = record_textures[(i - 1) % #record_textures + 1],
		sound = "mcl_jukebox_kayos_" .. slug,
		exclude_from_creeperdrop = true,
		comparator_signal = comp,
	})
end
