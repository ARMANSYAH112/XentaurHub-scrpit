-- Encoded by ArmansyahOfc (obfuscate ringan)
local _a = {}
function _a['x1']()
    local _b,_c=nil,nil
    local function _d()
        _c=false
        local function _e()
            if _c==false and game.Players.LocalPlayer.Character~=nil then
                for _,_f in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                    if _f:IsA("\66\97\115\101\80\97\114\116") and _f.CanCollide and _f.Name~="floatName" then
                        _f.CanCollide=false
                    end
                end
            end
            wait(0.21)
        end
        _b=game:GetService("\82\117\110\83\101\114\118\105\99\101").Stepped:Connect(_e)
    end
    local function _g()
        if _b then _b:Disconnect() end
        _c=true
    end
    _d()
end
return _a 