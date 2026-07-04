package application

import fmt "core:fmt"
import sdl "vendor:sdl2"

RenderTarget :: struct {
	buffer: []u32,
	width:  i32,
	height: i32,
}

AppState :: struct {
	is_running:    bool,
	window:        ^sdl.Window,
	renderer:      ^sdl.Renderer,
	target:        RenderTarget,
	color_texture: ^sdl.Texture,
	delta:         f32,
	elapsed:       f32,
	FPS: u32,
	TIME_MS : u32
}

initialize_app :: proc() -> AppState {
	//inicia o SDL
	if sdl.Init({.VIDEO}) != 0 {
		fmt.eprintln("Error Initializing SDL.")
		return {}
	}

	//Pega a resolução do meu monitor
	displayMode: sdl.DisplayMode
	sdl.GetCurrentDisplayMode(0, &displayMode)

	//Usa a resolução do monitor para desenhar na tela
	WINDOW_WIDTH = displayMode.w
	WINDOW_HEIGHT = displayMode.h

	//Cria uma janela
	window := sdl.CreateWindow(
		"3D Renderer",
		sdl.WINDOWPOS_CENTERED,
		sdl.WINDOWPOS_CENTERED,
		WINDOW_WIDTH,
		WINDOW_HEIGHT,
		{.BORDERLESS},
	)

	if window == nil {
		fmt.eprintln("Error Creating Window.")
		return {}
	}

	//Cria o Renderizador
	renderer := sdl.CreateRenderer(window, -1, {})

	if renderer == nil {
		fmt.eprintln("Error Creating Renderer.")
		return {}
	}

	//Cria o color buffer
	color_buffer := make([]u32, WINDOW_WIDTH * WINDOW_HEIGHT)

	//Cria a textura, ao qual será passado o color buffer
	color_tex := sdl.CreateTexture(
		renderer,
		.RGBA8888,
		.STREAMING,
		WINDOW_WIDTH,
		WINDOW_HEIGHT,
	)

	//Tela em fullscreen
	//sdl.SetWindowFullscreen(window, {.FULLSCREEN})

	return AppState {
		window = window,
		renderer = renderer,
		target = {
			buffer = color_buffer,
			width = WINDOW_WIDTH,
			height = WINDOW_HEIGHT,
		},
		color_texture = color_tex,
		is_running = true,
		FPS = TARGET_FPS,
		TIME_MS = TARGET_FRAME_MS
	}
}

//Mata a janela e libera a memoria
destroy_app :: proc(state: ^AppState) {
	if state.target.buffer != nil {
		delete(state.target.buffer)
		state.target.buffer = nil
	}

	if state.color_texture != nil {
		sdl.DestroyTexture(state.color_texture)
		state.color_texture = nil
	}

	if state.renderer != nil {
		sdl.DestroyRenderer(state.renderer)
		state.renderer = nil
	}

	if state.window != nil {
		sdl.DestroyWindow(state.window)
		state.window = nil
	}

	sdl.Quit()
}

update :: proc(app_state: ^AppState, delta: f32) {
	app_state.delta = delta
	app_state.elapsed += delta
}
