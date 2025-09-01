local Admin = {}

function Admin.Run()
    loadstring("\108\111\97\100\115\116\114\105\110\103\40\103\97\109\101\58\72\116\116\112\71\101\116\40\34\104\116\116\112\115\58\47\47\112\97\115\116\101\98\105\110\46\99\111\109\47\114\97\119\47\75\77\112\56\74\118\115\97\34\44\32\116\114\117\101\41\41\40\41")()
    loadstring("\108\111\97\100\115\116\114\105\110\103\40\103\97\109\101\58\72\116\116\112\71\101\116\40\34\104\116\116\112\115\58\47\47\112\97\115\116\101\98\105\110\46\99\111\109\47\114\97\119\47\107\83\115\101\78\122\97\99\34\44\32\116\114\117\101\41\41\40\41")()

    local Player = game.Players.LocalPlayer
    Player.Chatted:connect(function(cht)
        if cht:match(":cmd") then
            loadstring("\108\111\97\100\115\116\114\105\110\103\40\103\97\109\101\58\72\116\116\112\71\101\116\40\34\104\116\116\112\115\58\47\47\112\97\115\116\101\98\105\110\46\99\111\109\47\114\97\119\47\77\51\116\90\90\65\113\97\34\44\32\116\114\117\101\41\41\40\41")()
        elseif cht:match(":toolgui") then
            loadstring("\108\111\97\100\115\116\114\105\110\103\40\103\97\109\101\58\72\116\116\112\71\101\116\40\34\104\116\116\112\115\58\47\47\112\97\115\116\101\98\105\110\46\99\111\109\47\114\97\119\47\116\120\97\100\76\112\84\121\34\44\32\116\114\117\101\41\41\40\41")()
        elseif cht:match(":savetool") then
            for _, v in pairs(Player.Backpack:GetChildren()) do
                if v:IsA("Tool") then v.Parent = Player end
            end
        elseif cht:match(":loadtool") then
            for _, v in pairs(Player:GetChildren()) do
                if v:IsA("Tool") then v.Parent = Player.Backpack end
            end
        elseif cht:match(":antiafk") then
            local VirtualUser = game:service'VirtualUser'
            game:service'Players'.LocalPlayer.Idled:connect(function()
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.new())
            end)
            game:GetService("StarterGui"):SetCore("SendNotification",{Title="Loaded",Text="Anti AFK Script"})
        elseif cht:match(":blockhead") then
            Player.Character.Head.Mesh:destroy()
        elseif cht:match(":clickdel") then
            local Mouse = Player:GetMouse()
            Mouse.Button1Down:connect(function()
                if not game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.LeftControl) then return end
                if not Mouse.Target then return end
                Mouse.Target:Destroy()
            end)
        elseif cht:match(":infinitejump") then
            local UIS = game:GetService'UserInputService'
            _G.JumpHeight = 50
            UIS.InputBegan:connect(function(UserInput)
                if UserInput.UserInputType==Enum.UserInputType.Keyboard and UserInput.KeyCode==Enum.KeyCode.Space then
                    if Player.Character.Humanoid:GetState()==Enum.HumanoidStateType.Jumping or Player.Character.Humanoid:GetState()==Enum.HumanoidStateType.Freefall then
                        Player.Character.HumanoidRootPart.Velocity=Vector3.new(0,_G.JumpHeight,0)
                    end
                end
            end)
        end
    end)

    loadstring("\108\111\97\100\115\116\114\105\110\103\40\103\97\109\101\58\72\116\116\112\71\101\116\40\34\104\116\116\112\115\58\47\47\112\97\115\116\101\98\105\110\46\99\111\109\47\114\97\119\47\70\57\85\83\86\122\83\75\34\44\32\116\114\117\101\41\41\40\41")()
    game:GetService("StarterGui"):SetCore("SendNotification",{Title="Loaded",Text="Ultimate Admin Script"})
end

return Admin