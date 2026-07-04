package transform

import u "../utils"

Transform :: struct {
	position: u.Vec3,
	rotation: u.Vec3,
	scale:    u.Vec3,
}

point_to_world :: proc(point: u.Vec3, transform: Transform) -> u.Vec3 {
	p := point

	p *= transform.scale

	p = u.rotate3d_x(p, transform.rotation.x)
	p = u.rotate3d_y(p, transform.rotation.y)
	p = u.rotate3d_z(p, transform.rotation.z)

	p += transform.position

	return p
}