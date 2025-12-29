-- Serviços
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- Estados
local menuAberto = false
local camlockAtivo = false
local alvoAtual = nil

-- ================= GUI =================

local gui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
gui.Name = "CamlockGUI"

-- Botão fora do menu
local botaoMenu = Instance.new("TextButton")
botaoMenu.Size = UDim2.new(0, 120, 0, 40)
botaoMenu.Position = UDim2.new(0, 20, 0.5, -20)
botaoMenu.Text = "MENU"
botaoMenu.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
botaoMenu.TextColor3 = Color3.new(1, 1, 1)
botaoMenu.Parent = gui

-- Menu
local menu = Instance.new("Frame")
menu.Size = UDim2.new(0, 200, 0, 120)
menu.Position = UDim2.new(0.5, -100, 0.5, -60)
menu.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
menu.Visible = false
menu.Parent = gui

-- Botão Camlock
local botaoCamlock = Instance.new("TextButton")
botaoCamlock.Size = UDim2.new(1, -20, 0, 40)
botaoCamlock.Position = UDim2.new(0, 10, 0, 40)
botaoCamlock.Text = "Camlock: OFF"
botaoCamlock.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
botaoCamlock.TextColor3 = Color3.new(1, 1, 1)
botaoCamlock.Parent = menu

-- ================= FUNÇÕES =================

-- Pega jogador mais próximo
local function pegarAlvo()
	local menorDistancia = math.huge
	local alvo = nil

	for _, plr in pairs(Players:GetPlayers()) do
		if plr ~= player and plr.Character and plr.Character:FindFirstChild("Head") then
			local head = plr.Character.Head
			local distancia = (camera.CFrame.Position - head.Position).Magnitude

			if distancia < menorDistancia then
				menorDistancia = distancia
				alvo = head
			end
		end
	end

	return alvo
end

-- Camlock
RunService.RenderStepped:Connect(function()
	if camlockAtivo and alvoAtual then
		camera.CFrame = CFrame.new(camera.CFrame.Position, alvoAtual.Position)
	end
end)

-- ================= BOTÕES =================

-- Abrir / fechar menu
botaoMenu.MouseButton1Click:Connect(function()
	menuAberto = not menuAberto
	menu.Visible = menuAberto
end)

-- Ativar / desativar camlock
botaoCamlock.MouseButton1Click:Connect(function()
	camlockAtivo = not camlockAtivo

	if camlockAtivo then
		alvoAtual = pegarAlvo()
		botaoCamlock.Text = "Camlock: ON"
		botaoCamlock.BackgroundColor3 = Color3.fromRGB(0, 120, 0)
	else
		alvoAtual = nil
		botaoCamlock.Text = "Camlock: OFF"
		botaoCamlock.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
	end
end)
