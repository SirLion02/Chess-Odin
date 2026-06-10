package chess

import rl "vendor:raylib"

main :: proc() {
    rl.InitWindow(800, 600, "Chess")

    for !rl.WindowShouldClose() {
        rl.BeginDrawing()
            
            rl.ClearBackground(rl.DARKGREEN)

            for row in 0..<8 {
                for col in 0..<8 {
                    x := i32((col * 50) + 200)
                    y := i32((row * 50) + 100)

                    if (row + col) %2 == 0 {
                        color := rl.RAYWHITE
                        rl.DrawRectangle(x, y, 50, 50, color)
                    } else {
                        color := rl.DARKGRAY
                        rl.DrawRectangle(x, y, 50, 50, color)
                    }
                }
            }

        rl.EndDrawing()
    }
}
