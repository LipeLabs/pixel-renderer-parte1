package utils

import math "core:math"

Vec2 :: distinct [2]f32
Vec3 :: distinct [3]f32

rotate3d_x :: proc(v: Vec3, angle: f32) -> Vec3 {
	cos := math.cos_f32(angle)
	sin := math.sin_f32(angle)

	return Vec3{v.x, v.y * cos - v.z * sin, v.y * sin + v.z * cos}
}

rotate3d_y :: proc(v: Vec3, angle: f32) -> Vec3 {
	cos := math.cos_f32(angle)
	sin := math.sin_f32(angle)

	return Vec3{v.x * cos - v.z * sin, v.y, v.x * sin + v.z * cos}
}

rotate3d_z :: proc(v: Vec3, angle: f32) -> Vec3 {
	cos := math.cos_f32(angle)
	sin := math.sin_f32(angle)

	return Vec3{v.x * cos - v.y * sin, v.x * sin + v.y * cos, v.z}
}

@(private)
length3d :: proc(v: Vec3) -> f32 {
    return math.sqrt_f32(v.x * v.x + v.y * v.y + v.z * v.z)
}

@(private)
length2d :: proc(v: Vec2) -> f32 {
    return math.sqrt_f32(v.x * v.x + v.y * v.y)
}

length :: proc {length3d, length2d}