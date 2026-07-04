package utils

is_inside_buffer :: proc(w, h: i32, x, y: int) -> bool {
	return x >= 0 && y >= 0 && x < int(w) && y < int(h)
}

get_buffer_index :: proc(w: i32, x: int, y: int) -> int {
	return int(w) * y + x
}

pack_rgba :: proc(r, g, b, a: u8) -> u32 {
	return (u32(r) << 24) | (u32(g) << 16) | (u32(b) << 8) | u32(a)
}
