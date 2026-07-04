package renderer

import app_pkg "../app"
import transform_pkg "../transform"
import u "../utils"

import math "core:math"
import sdl "vendor:sdl2"



clear_color_buffer :: proc(target: ^app_pkg.RenderTarget, color: u32) {
	for y := 0; y < int(target.height); y += 1 {
		for x := 0; x < int(target.width); x += 1 {
			target.buffer[u.get_buffer_index(target.width, x, y)] = color
		}
	}
}

render_color_buffer :: proc(app: ^app_pkg.AppState) {
	sdl.UpdateTexture(
		app.color_texture,
		nil,
		raw_data(app.target.buffer),
		app.target.width * size_of(u32),
	)
	sdl.RenderCopy(app.renderer, app.color_texture, nil, nil)
}

draw_uv :: proc(target: ^app_pkg.RenderTarget) {
	for y := 0; y < int(target.height); y += 1 {
		for x := 0; x < int(target.width); x += 1 {
			U := f32(x) / f32(target.width - 1)
			V := 1.0 - f32(y) / f32(target.height - 1)
			draw_pixel(target, x, y, u.pack_rgba(u8(U * 255), u8(V * 255), 0, 255))
		}
	}
}

draw_grid :: proc(target: ^app_pkg.RenderTarget, size: int) {
	for x := 0; x < int(target.width); x += 1 {
		for y := 0; y < int(target.height); y += 1 {
			is_x_multiple := (x % size == 0)
			is_y_multiple := (y % size == 0)

			if is_x_multiple && is_y_multiple {
				target.buffer[u.get_buffer_index(target.width, x, y)] = u.pack_rgba(
					100,
					100,
					100,
					255,
				)
			}
		}
	}
}

draw_rect :: proc(target: ^app_pkg.RenderTarget, x: int, y: int, w: int, h: int, color: u32) {
	start_x := clamp(x, 0, int(target.width))
	start_y := clamp(y, 0, int(target.height))

	end_x := clamp(x + w, 0, int(target.width))
	end_y := clamp(y + h, 0, int(target.height))

	if start_x >= end_x || start_y >= end_y {
		return
	}

	for px := start_x; px < end_x; px += 1 {
		for py := start_y; py < end_y; py += 1 {
			draw_pixel(target, px, py, color)
		}
	}
}

draw_pixel :: proc(target: ^app_pkg.RenderTarget, x: int, y: int, color: u32) {
	if !u.is_inside_buffer(target.width, target.height, x, y) {
		return
	}

	target.buffer[u.get_buffer_index(target.width, x, y)] = color
}

draw_vertex_point :: proc(
	app_state: ^app_pkg.AppState,
	camera: Camera,
	transform: transform_pkg.Transform,
	point: u.Vec3,
	color: u32,
) {

	//transforma o ponto 3D, para um ponto 2D em tela
	x, y, ok := project_to_screen(app_state, camera, transform, point)

	if !ok {
		return
	}

	draw_rect(&app_state.target, x, y, 5, 5, color)
}

draw_triangle_edges :: proc(
	app_state: ^app_pkg.AppState,
	camera: Camera,
	transform: transform_pkg.Transform,
	a: u.Vec3,
	b: u.Vec3,
	c: u.Vec3,
	color: u32,
) {
	x0, y0, ok0 := project_to_screen(app_state, camera, transform, a)
	x1, y1, ok1 := project_to_screen(app_state, camera, transform, b)
	x2, y2, ok2 := project_to_screen(app_state, camera, transform, c)

	if !ok0 || !ok1 || !ok2 {
		return
	}


	//desenha em tela
	draw_line(&app_state.target, x0, y0, x1, y1, color)
	draw_line(&app_state.target, x1, y1, x2, y2, color)
	draw_line(&app_state.target, x2, y2, x0, y0, color)
}


draw_line :: proc(target: ^app_pkg.RenderTarget, x0: int, y0: int, x1: int, y1: int, color: u32) {
	delta_x := x1 - x0
	delta_y := y1 - y0

	side_length := abs(delta_x) if abs(delta_x) > abs(delta_y) else abs(delta_y)

	if side_length == 0 {
		draw_pixel(target, x0, y0, color)
		return
	}

	x_inc := f32(delta_x) / f32(side_length)
	y_inc := f32(delta_y) / f32(side_length)

	current_x: f32 = f32(x0)
	current_y: f32 = f32(y0)

	for i := 0; i <= side_length; i += 1 {
		draw_pixel(target, int(math.round_f32(current_x)), int(math.round_f32(current_y)), color)
		current_x += x_inc
		current_y += y_inc
	}
}


