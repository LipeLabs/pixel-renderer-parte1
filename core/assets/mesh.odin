package assets
import u "../utils"

Vertex :: struct {
	position: u.Vec3,
}

Face :: struct {
	a: int,
	b: int,
	c: int,
}

Mesh :: struct {
	vertices: [dynamic]Vertex,
	faces:    [dynamic]Face,
}

destroy_mesh :: proc (mesh: ^Mesh) {
    if mesh.vertices != nil {
        delete(mesh.vertices)
    }

    if mesh.faces != nil {
        delete(mesh.faces)
    }
}