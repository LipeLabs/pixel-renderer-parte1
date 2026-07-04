package application
import sdl "vendor:sdl2"

process_input :: proc(app_state: ^AppState) {
	event: sdl.Event

	for sdl.PollEvent(&event) {
		#partial switch event.type {
		case .QUIT:
			app_state.is_running = false
		case .KEYDOWN:
			if event.key.keysym.sym == .ESCAPE {
				app_state.is_running = false
			}
		}
	}
}
