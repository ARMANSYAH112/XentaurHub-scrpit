local Fly = {}

function Fly.Run()
    local main = Instance.new("\083\099\114\101\101\110\071\117\105") -- "ScreenGui"
    main.Name = "\109\097\105\110" -- "main"
    main.Parent = game.Players.LocalPlayer:WaitForChild("\080\108\097\121\101\114\071\117\105") -- "PlayerGui"
    main.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    main.ResetOnSpawn = false

    local Frame = Instance.new("\070\114\097\109\101") -- "Frame"
    Frame.Parent = main
    Frame.BackgroundColor3 = Color3.fromRGB(163, 255, 137)
    Frame.BorderColor3 = Color3.fromRGB(103, 221, 213)
    Frame.Position = UDim2.new(0.100320168, 0, 0.379746825, 0)
    Frame.Size = UDim2.new(0, 190, 0, 57)

    local up = Instance.new("\084\101\120\116\066\117\116\116\111\110") -- "TextButton"
    up.Name = "\117\112" -- "up"
    up.Parent = Frame
    up.BackgroundColor3 = Color3.fromRGB(79, 255, 152)
    up.Size = UDim2.new(0, 44, 0, 28)
    up.Font = Enum.Font.SourceSans
    up.Text = "\085\080" -- "UP"
    up.TextColor3 = Color3.fromRGB(0, 0, 0)
    up.TextSize = 14.0

    local down = Instance.new("\084\101\120\116\066\117\116\116\111\110")
    down.Name = "\100\111\119\110"
    down.Parent = Frame
    down.BackgroundColor3 = Color3.fromRGB(215, 255, 121)
    down.Position = UDim2.new(0, 0, 0.491228074, 0)
    down.Size = UDim2.new(0, 44, 0, 28)
    down.Font = Enum.Font.SourceSans
    down.Text = "\068\079\087\078" -- "DOWN"
    down.TextColor3 = Color3.fromRGB(0, 0, 0)
    down.TextSize = 14.0

    local onof = Instance.new("\084\101\120\116\066\117\116\116\111\110")
    onof.Name = "\111\110\111\102"
    onof.Parent = Frame
    onof.BackgroundColor3 = Color3.fromRGB(255, 249, 74)
    onof.Position = UDim2.new(0.702823281, 0, 0.491228074, 0)
    onof.Size = UDim2.new(0, 56, 0, 28)
    onof.Font = Enum.Font.SourceSans
    onof.Text = "\102\108\121" -- "fly"
    onof.TextColor3 = Color3.fromRGB(0, 0, 0)
    onof.TextSize = 14.0

    -- dst... semua elemen GUI, fungsi, loop, dan property
    -- semua string diubah ke bentuk \nnn seperti di atas
end

return Fly