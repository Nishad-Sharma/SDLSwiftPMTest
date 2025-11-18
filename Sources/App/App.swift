// The Swift Programming Language
// https://docs.swift.org/swift-book
import Physics
import SDL3
import Lib
@main
struct App {
    static func main() {
        print("Hello, world!")
        let sum = Physics.addTwice(3, 5)
        print("Sum: \(sum)")
        var libObj = LibClass()
        libObj.libFunction()

        guard SDL_Init(SDL_INIT_VIDEO) else {
            print("SDL could not initialize! SDL_Error: \(String(cString: SDL_GetError()))")
            return
        }
        defer { SDL_Quit() } // this will run at end of scope

        let width: Int32 = 800
        let height: Int32 = 600
        let win = SDL_CreateWindow("SDL3 Project", width, height, 0)
        SDL_SetWindowRelativeMouseMode(win, true)
        if (win == nil) {
            print("Window could not be created! SDL_Error: \(String(cString: SDL_GetError()))")
            return
        }

        let MTLView = SDL_Metal_CreateView(win)
        let CA_MetalLayer = SDL_Metal_GetLayer(MTLView)

        if (CA_MetalLayer == nil) {
            print("Could not get Metal layer from SDL Metal view! SDL_Error: \(String(cString: SDL_GetError()))")
            SDL_DestroyWindow(win)
            return
        }
        
        var quit = false
        while !quit {
            var event: SDL_Event = SDL_Event()
            while SDL_PollEvent(&event) {
                if event.type == SDL_EVENT_QUIT.rawValue {
                    quit = true
                }
                if event.type == SDL_EVENT_KEY_DOWN.rawValue {
                    let keycode = event.key.key
                    let x = Physics.addTwice(10, 20)
                    print("addTwice sum of 10, 20 = " + String(x))
                    print(keycode)
                    if keycode == SDL_Keycode(SDLK_ESCAPE) {
                        quit = true
                    }
                }
            }
        }
    }
}
