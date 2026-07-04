package main

import sdl "vendor:sdl2"

import app "core/app"
import assets_pkg "core/assets"
import renderer_pkg "core/renderer"
import world_pkg "game/world"

main :: proc() {
	app_state := app.initialize_app()
	defer app.destroy_app(&app_state)

	// Inicializa malhas e modelos
	assets: assets_pkg.Assets
	assets_pkg.init(&assets)

	fox : int = assets_pkg.load_mesh(&assets, "assets/models/fox.obj")
	suzanne : int = assets_pkg.load_mesh(&assets, "assets/models/suzanne.obj")
	
	defer assets_pkg.destroy(&assets)

	//Adiciona modelos ao mundo
	world: world_pkg.World
	world_pkg.init(&world)
	world_pkg.add(&world, fox, {0, -1, 0}, {}, {0.3, 0.3, 0.3})
	world_pkg.add(&world, suzanne, {0, 3, 0}, {}, {1, 1, 1})
	defer world_pkg.destroy(&world)

	last_ticks := sdl.GetTicks()

	for app_state.is_running {
		frame_start := sdl.GetTicks()
		delta := f32(frame_start - last_ticks) * 0.001
		last_ticks = frame_start

		//input
		app.process_input(&app_state)

		//update
		app.update(&app_state, delta)
		world_pkg.update(&world, delta)

		// DRAW
		renderer_pkg.clear_color_buffer(&app_state.target, 0x111111ff)
		world_pkg.draw(&app_state, &world, &assets)
		renderer_pkg.render_color_buffer(&app_state)
		sdl.RenderPresent(app_state.renderer)

		elapsed := sdl.GetTicks() - frame_start
		if elapsed < app.TARGET_FRAME_MS {
			sdl.Delay(app.TARGET_FRAME_MS - elapsed)
		}
	}
}
