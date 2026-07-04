package world

import app_pkg "../../core/app"
import assets_pkg "../../core/assets"
import renderer_pkg "../../core/renderer"
import u "../../core/utils"

World :: struct {
	elapsed: f32,
	camera:  renderer_pkg.Camera,
	objects: [dynamic]Object3D,
}

init :: proc(world: ^World) {
	world.camera = renderer_pkg.Camera {
		position = {0, 0, 5},
		near     = -0.1,
		far      = -100,
	}

	world.objects = make([dynamic]Object3D)
}

update :: proc(world: ^World, delta: f32) {
	world.elapsed += delta

	for i in 0 ..< len(world.objects) {
		//world.objects[i].rotation.x += delta * 0.5
		world.objects[i].transform.rotation.y += delta * 0.1
		//world.objects[i].rotation.z += delta * 0.5
	}
}

destroy :: proc(world: ^World) {
	if world.objects != nil {
		delete(world.objects)
		world.objects = nil
	}
}

add :: proc(world: ^World, mesh_index: int, position: u.Vec3, rotation: u.Vec3, scale: u.Vec3) {
	append(
		&world.objects,
		Object3D {
			mesh_index = mesh_index,
			transform = {position = position, rotation = rotation, scale = scale},
		},
	)
}

draw :: proc(app_state: ^app_pkg.AppState, world: ^World, assets: ^assets_pkg.Assets) {
	//Renderização dos pixels
	//draw_grid(&app_state.target, 32)

	for object in world.objects {
		mesh := assets_pkg.get_mesh(assets, object.mesh_index)

		//Renderiza os vertices de cada face
		for face in mesh.faces {
			vertex_a := mesh.vertices[face.a]
			vertex_b := mesh.vertices[face.b]
			vertex_c := mesh.vertices[face.c]

			//draw_vertex_point(app_state, world, object, vertex_a.position, 0xff0000ff)
			//draw_vertex_point(app_state, world, object, vertex_b.position, 0xff0000ff)
			//draw_vertex_point(app_state, world, object, vertex_c.position, 0xff0000ff)

			renderer_pkg.draw_triangle_edges(
				app_state,
				world.camera,
				object.transform,
				vertex_a.position,
				vertex_b.position,
				vertex_c.position,
				0xffffffff,
			)
		}
	}
}
