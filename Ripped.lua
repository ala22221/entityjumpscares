-- for anyone using this, this is only the static fron rippers jumpscare
local p = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui", p.PlayerGui)
gui.Name = "DeathStatic"
gui.IgnoreGuiInset = true

local img = Instance.new("ImageLabel", gui)
img.Size = UDim2.fromScale(1, 1)
img.BackgroundTransparency = 1
img.ImageTransparency = 1

local images = {8482795900, 236542974, 184251462, 236777652}
local running = true

local sound = Instance.new("Sound", workspace)
sound.SoundId = "rbxassetid://372770465"
sound.Volume = 0
sound.PlaybackSpeed = 0.7
sound:Play()

task.spawn(function()
    while running do
        img.Image = "rbxassetid://" .. images[math.random(#images)]
        task.wait()
    end
end)

game.TweenService:Create(img, TweenInfo.new(2), {ImageTransparency = 0}):Play()
game.TweenService:Create(sound, TweenInfo.new(2), {Volume = 10}):Play()

task.wait(2)
running = false

game.TweenService:Create(img, TweenInfo.new(1), {ImageTransparency = 1}):Play()
game.TweenService:Create(sound, TweenInfo.new(1), {Volume = 0}):Play()

task.wait(1)
gui:Destroy()
sound:Destroy()
