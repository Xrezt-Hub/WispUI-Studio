-- WispEffects.client.lua
-- Drop this LocalScript inside your ScreenGui in StarterGui.
-- Automatically powers all WispUI / FrameWisp-style tags on descendant GuiObjects.

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local screenGui = script.Parent

local function parseTags(name: string): { [string]: string | boolean }
	local tags = {}
	for tag, val in string.gmatch(name, "_([%a]+):?([%w%._]*)") do
		tags[string.lower(tag)] = if val ~= "" then val else true
	end
	return tags
end

local panels: { [string]: GuiObject } = {}

local function openPanel(panel: GuiObject)
	panel.Visible = true
	local tags = parseTags(panel.Name)
	local origSize = panel:GetAttribute("WispOrigSize") or panel.Size
	panel:SetAttribute("WispOrigSize", origSize)

	panel.Size = UDim2.new(
		origSize.X.Scale * 0.85, origSize.X.Offset * 0.85,
		origSize.Y.Scale * 0.85, origSize.Y.Offset * 0.85
	)
	TweenService:Create(
		panel,
		TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		{ Size = origSize }
	):Play()

	if tags.swing then
		panel.Rotation = -6
		TweenService:Create(
			panel,
			TweenInfo.new(0.45, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out),
			{ Rotation = 0 }
		):Play()
	end

	if tags.cascade then
		local idx = 0
		for _, child in ipairs(panel:GetChildren()) do
			if child:IsA("GuiObject") and child.Visible then
				idx += 1
				local childOrig = child:GetAttribute("WispOrigPos") or child.Position
				child:SetAttribute("WispOrigPos", childOrig)
				child.Position = childOrig + UDim2.fromScale(0, 0.04)
				task.delay(idx * 0.045, function()
					TweenService:Create(
						child,
						TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
						{ Position = childOrig }
					):Play()
				end)
			end
		end
	end
end

local function closePanel(panel: GuiObject)
	panel.Visible = false
end

local function attachGlint(gui: GuiObject, loop: boolean)
	if gui:FindFirstChild("WispGlint") then return end
	local glint = Instance.new("Frame")
	glint.Name = "WispGlint"
	glint.Size = UDim2.fromScale(0.35, 2.2)
	glint.Position = UDim2.fromScale(-0.6, -0.6)
	glint.Rotation = 22
	glint.BackgroundColor3 = Color3.new(1, 1, 1)
	glint.BackgroundTransparency = 0.65
	glint.BorderSizePixel = 0
	glint.ZIndex = gui.ZIndex + 5
	glint.Parent = gui

	local grad = Instance.new("UIGradient")
	grad.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5, 0.25),
		NumberSequenceKeypoint.new(1, 1),
	})
	grad.Parent = glint

	local function play()
		glint.Position = UDim2.fromScale(-0.6, -0.6)
		TweenService:Create(
			glint,
			TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ Position = UDim2.fromScale(1.3, -0.6) }
		):Play()
	end

	if loop then
		task.spawn(function()
			while glint.Parent do
				play()
				task.wait(2.4)
			end
		end)
	end

	return play
end

local function setupGuiObject(obj: GuiObject)
	local tags = parseTags(obj.Name)
	local origSize = obj.Size
	local origPos = obj.Position
	local origRot = obj.Rotation

	if tags.panel then
		local cleanName = string.gsub(obj.Name, "_[%w:._]+", "")
		cleanName = string.gsub(cleanName, "^%s*(.-)%s*$", "%1")
		if cleanName ~= "" then
			panels[string.lower(cleanName)] = obj
		end
		panels[string.lower(obj.Name)] = obj
	end

	-- Live text bindings
	if obj:IsA("TextLabel") or obj:IsA("TextButton") then
		if string.find(obj.Text, "{PlayerName}") then
			obj.Text = string.gsub(obj.Text, "{PlayerName}", player.Name)
		end
	end

	local playGlint = nil
	if tags.glint then
		obj.ClipsDescendants = true
		playGlint = attachGlint(obj, false)
	elseif tags.gleam then
		obj.ClipsDescendants = true
		playGlint = attachGlint(obj, true)
	end

	if obj:IsA("GuiButton") then
		obj.MouseEnter:Connect(function()
			if tags.smooth then
				TweenService:Create(obj, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = UDim2.new(origSize.X.Scale * 1.05, origSize.X.Offset * 1.05, origSize.Y.Scale * 1.05, origSize.Y.Offset * 1.05)
				}):Play()
			end
			if tags.lean then
				TweenService:Create(obj, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Rotation = origRot + 3.5
				}):Play()
			end
			if tags.jump then
				TweenService:Create(obj, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
					Position = origPos - UDim2.fromScale(0, 0.015)
				}):Play()
			end
			if playGlint then
				playGlint()
			end
		end)

		obj.MouseLeave:Connect(function()
			if tags.smooth then
				TweenService:Create(obj, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = origSize
				}):Play()
			end
			if tags.lean then
				TweenService:Create(obj, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Rotation = origRot
				}):Play()
			end
			if tags.jump then
				TweenService:Create(obj, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Position = origPos
				}):Play()
			end
		end)

		obj.MouseButton1Down:Connect(function()
			if tags.smooth then
				TweenService:Create(obj, TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Size = UDim2.new(origSize.X.Scale * 0.94, origSize.X.Offset * 0.94, origSize.Y.Scale * 0.94, origSize.Y.Offset * 0.94)
				}):Play()
			end
		end)

		obj.MouseButton1Up:Connect(function()
			if tags.smooth then
				TweenService:Create(obj, TweenInfo.new(0.14, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
					Size = origSize
				}):Play()
			end
		end)

		obj.Activated:Connect(function()
			if typeof(tags.open) == "string" then
				local target = panels[string.lower(tags.open)]
				if target then openPanel(target) end
			elseif typeof(tags.toggle) == "string" then
				local target = panels[string.lower(tags.toggle)]
				if target then
					if target.Visible then closePanel(target) else openPanel(target) end
				end
			elseif tags.close then
				local p = obj.Parent
				while p and p ~= screenGui do
					if p:IsA("GuiObject") and parseTags(p.Name).panel then
						closePanel(p)
						break
					end
					p = p.Parent
				end
			end
		end)
	end
end

for _, desc in ipairs(screenGui:GetDescendants()) do
	if desc:IsA("GuiObject") then
		setupGuiObject(desc)
	end
end
