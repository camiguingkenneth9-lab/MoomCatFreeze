local moonCat=workspace:WaitForChild("MoonCat7")
local triceratops=workspace:WaitForChild("Triceratops")
local middle=Vector3.new(0,5,0)
local frozen=false

local function freeze()
    moonCat.Position=middle
    moonCat.Anchored=true
    frozen=true
    print("MoonCat frozen in middle.")
end

local function unfreeze()
    moonCat.Anchored=true
    frozen=false
    print("MoonCat unfrozen but stays in middle.")
end

game:GetService("RunService").Heartbeat:Connect(function()
    if triceratops:FindFirstChild("Clock") then
        local t=triceratops.Clock.Value
        if frozen and t=="1:15" then
            unfreeze()
        end
    end
end)

freeze()
