package renderer

import u "../utils"
import app_pkg "../app"
import transform_pkg "../transform"

// Recebe um ponto em 3D, e retorna um ponto em 2D na tela
// Projeção Ortográfica
project_orthographic :: proc(point: u.Vec3) -> u.Vec2 {
	projected_point: u.Vec2 = u.Vec2{point.x, point.y}
	return projected_point
}


// Coordenadas Right-Hand (Ex.: OpenGL --> -Z para dentro da tela)
project_perspective :: proc(point: u.Vec3) -> u.Vec2 {
	projected_point: u.Vec2 = u.Vec2{point.x / -point.z, point.y / -point.z}
	return projected_point
}

project_to_screen :: proc(
	app_state: ^app_pkg.AppState,
	camera: Camera,
	transform: transform_pkg.Transform,
	position: u.Vec3,
) -> (
	x: int,
	y: int,
	ok: bool,
) {
	p_world := transform_pkg.point_to_world(position, transform)
	p_camera := world_to_camera(p_world, camera)

	if p_camera.z >= camera.near {
		return 0, 0, false
	}

	if p_camera.z <= camera.far {
		return 0, 0, false
	}

	p_projected := project_perspective(p_camera)
	screen_x := int(p_projected.x * 512 + f32(app_state.target.width) * 0.5)
	screen_y := int(-p_projected.y * 512 + f32(app_state.target.height) * 0.5)

	return screen_x, screen_y, true

}