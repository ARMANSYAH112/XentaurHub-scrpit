local Speed = {}

function Speed.Run()
    --[[
    WARNING: Heads up! This script has not been verified by ScriptBlox. Use at your own risk!
    ]]
    wait(0)

    local humanoid = game.Players.LocalPlayer:WaitForChild("\104\117\109\097\110\111\105\100") -- "humanoid"
    humanoid.JumpPower = 70 --Change to the amount that you want
    humanoid.WalkSpeed = 25 --Change to the amount that you want

    game.StarterGui:SetCore("\083\101\110\100\078\111\116\105\102\105\099\097\116\105\111\110", { -- "SendNotification"
        Title = "\087\097\108\107\115\112\101\101\100\32\115\099\114\105\112\116"; -- "Walkspeed script"
        Text = "\104\117\110\121\097\32\100\105\32\109\111\100\105\102\072\105\106\097\110\121\097\104\079\102\099"; -- "hanya di modif: ArmansyahOfc"
        Icon = "\104\116\116\112\072\072\072\072\072\072\072\072\072\072\072\072\072\072\072\072\072\072\072"; -- contoh link encode, ganti dengan asli
        Duration = "\052"; -- "4"
    })
end

return Speed