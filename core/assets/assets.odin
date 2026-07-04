package assets
import u "../utils"
import "core:fmt"
import "core:os"
import "core:strconv"
import "core:strings"

Assets :: struct {
	meshes: [dynamic]Mesh,
}

init :: proc(assets: ^Assets) {
	assets.meshes = make([dynamic]Mesh)
}

destroy :: proc(assets: ^Assets) {
	for i in 0 ..< len(assets.meshes) {
		destroy_mesh(&assets.meshes[i])
	}

	if assets.meshes != nil {
		delete(assets.meshes)
		assets.meshes = nil
	}
}

add_mesh :: proc(assets: ^Assets, mesh: Mesh) -> int {
	append(&assets.meshes, mesh)
	return len(assets.meshes) - 1
}

get_mesh :: proc(assets: ^Assets, index: int) -> ^Mesh {
	return &assets.meshes[index]
}

load_mesh :: proc(assets: ^Assets, path: string) -> int{
	//reads current file
	data, err := os.read_entire_file(path, context.allocator)

	if err != nil {
		fmt.eprintln("Could not read file: ", path)
		return -1
	}
	defer delete(data, context.allocator)

	text := string(data)

	//makes dynamic mesh allocation
	mesh: Mesh
	mesh.vertices = make([dynamic]Vertex)
	mesh.faces = make([dynamic]Face)

	//iterates lines
	for line in strings.split_lines_iterator(&text) {
		//reads vertex line
		if strings.has_prefix(line, "v ") {
			//converts the "x xxx xxx xxx" string in the ["x", "xxx", "xxx", "xxx"] array
			coords := strings.fields(line)

			//checks if each line has 3 coordinates (x, y, z)
            if len(coords) < 4 {
                fmt.eprintln("Error reading vertex data")
                delete(coords)
                continue
            }
            
			//parses to f32
			v1, ok1 := strconv.parse_f32(coords[1])
			v2, ok2 := strconv.parse_f32(coords[2])
			v3, ok3 := strconv.parse_f32(coords[3])
            
            delete(coords)
			
			//if all ok, continue
            if !ok1 || !ok2 || !ok3 {
                fmt.eprintln("Error reading vertex data")
				continue
			}
            
			//appends to vertex array
			append(&mesh.vertices, Vertex{position = u.Vec3{v1, v2, v3}})
            continue
		}

		//reads face data
		if strings.has_prefix(line, "f ") {
			//converts the "x xxx xxx xxx" string in the ["x", "xxx", "xxx", "xxx"] array
			coords := strings.fields(line)

            face_indices := make([dynamic]int)

			//iterates through each coordinate
            for i := 1; i < len(coords); i +=1 {
				//splits by / to get the first one
                face_parts := strings.split(coords[i], "/")

                if len(face_parts) == 0 {
                    delete(face_parts)
                    continue
                }

                face_index, ok := strconv.parse_int(face_parts[0])
                delete(face_parts)
                
				//if all ok, append to the face indices
                if !ok {
                    fmt.eprintln("Error parsing face index: ", coords[i])
                    continue
                }

                append(&face_indices, face_index-1)
            }

            for i := 1; i < len(face_indices)-1; i += 1 {
				append(&mesh.faces, Face{
                    face_indices[0],
                    face_indices[i],
                    face_indices[i+1]
                })
            }
            
            delete(face_indices)
            delete(coords)
		}
	}

    return add_mesh(assets, mesh)
}
