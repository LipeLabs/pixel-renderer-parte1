package renderer

import u "../utils"

Camera :: struct {
    near: f32,
    far: f32,
    position: u.Vec3
}

world_to_camera :: proc (point: u.Vec3, camera: Camera) -> u.Vec3 {
    return point - camera.position
}