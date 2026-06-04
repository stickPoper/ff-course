# Template completo: Side-Scroller 2D no Roblox

Use este template como base no Roblox Studio para montar um jogo 2D estilo plataforma (camera fixa, movimento em um eixo, moedas e checkpoint).

## 1) Estrutura de pastas/objetos no Roblox Studio

Crie os objetos abaixo:

- **ReplicatedStorage**
  - `RemoteEvent` chamado **CoinCollected**
- **ServerScriptService**
  - `Script` chamado **Leaderstats.server.lua**
  - `Script` chamado **Checkpoint.server.lua**
- **StarterPlayer**
  - **StarterPlayerScripts**
    - `LocalScript` chamado **SideCamera.client.lua**
    - `LocalScript` chamado **AxisLock.client.lua**
- **Workspace**
  - `Folder` chamado **Coins** (coloque suas moedas aqui)
  - `Folder` chamado **Checkpoints** (coloque suas bandeiras/checkpoints aqui)

Para cada moeda:
- Um `Part` (Anchored = true, CanCollide = false), com script de coleta.

Para cada checkpoint:
- Um `Part` (Anchored = true, CanCollide = false), com atributo/string de ID (ex.: `CheckpointId = "CP1"`).

---

## 2) Script de leaderstats (moedas + fase)

**Arquivo:** `ServerScriptService/Leaderstats.server.lua`

```lua
local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Value = 0
	coins.Parent = leaderstats

	local checkpoint = Instance.new("StringValue")
	checkpoint.Name = "Checkpoint"
	checkpoint.Value = "START"
	checkpoint.Parent = player
end)
```

---

## 3) Câmera fixa lateral (efeito 2D)

**Arquivo:** `StarterPlayer/StarterPlayerScripts/SideCamera.client.lua`

```lua
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local CAMERA_OFFSET = Vector3.new(0, 8, 30) -- ajuste para zoom/altura
local LOOK_OFFSET = Vector3.new(0, 3, 0)

camera.CameraType = Enum.CameraType.Scriptable

local function getHRP()
	local char = player.Character or player.CharacterAdded:Wait()
	return char:WaitForChild("HumanoidRootPart")
end

local hrp = getHRP()
player.CharacterAdded:Connect(function()
	hrp = getHRP()
end)

RunService.RenderStepped:Connect(function()
	if not hrp or not hrp.Parent then return end
	local target = hrp.Position + LOOK_OFFSET
	local camPos = hrp.Position + CAMERA_OFFSET
	camera.CFrame = CFrame.new(camPos, target)
end)
```

---

## 4) Travar personagem em um eixo (plano 2D)

**Arquivo:** `StarterPlayer/StarterPlayerScripts/AxisLock.client.lua`

```lua
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local FIXED_Z = 0 -- mude se seu mapa estiver em outro plano

local function setupCharacter(character)
	local hrp = character:WaitForChild("HumanoidRootPart")

	RunService.RenderStepped:Connect(function()
		if not hrp or not hrp.Parent then return end

		-- Mantém o personagem no plano Z fixo
		local pos = hrp.Position
		hrp.CFrame = CFrame.new(pos.X, pos.Y, FIXED_Z) * CFrame.Angles(0, 0, 0)

		-- Remove velocidade no eixo travado (evita "escorregar" pra frente/tras)
		local vel = hrp.AssemblyLinearVelocity
		hrp.AssemblyLinearVelocity = Vector3.new(vel.X, vel.Y, 0)
	end)
end

if player.Character then
	setupCharacter(player.Character)
end

player.CharacterAdded:Connect(setupCharacter)
```

> Se notar tremor, podemos migrar para constraints no servidor. Este script e um template rapido para prototipo.

---

## 5) Coleta de moedas

Para cada moeda, adicione este script dentro do `Part` da moeda.

**Arquivo sugerido (script em cada moeda):** `Workspace/Coins/CoinScript.lua`

```lua
local coin = script.Parent
local debounce = false

coin.Touched:Connect(function(hit)
	if debounce then return end

	local character = hit.Parent
	if not character then return end

	local player = game.Players:GetPlayerFromCharacter(character)
	if not player then return end

	debounce = true

	local stats = player:FindFirstChild("leaderstats")
	if stats then
		local coins = stats:FindFirstChild("Coins")
		if coins then
			coins.Value += 1
		end
	end

	coin:Destroy()
end)
```

---

## 6) Checkpoint + respawn

### 6.1 Script de servidor para registrar ultimo checkpoint

**Arquivo:** `ServerScriptService/Checkpoint.server.lua`

```lua
local Players = game:GetService("Players")
local checkpointsFolder = workspace:WaitForChild("Checkpoints")

local checkpointMap = {}

for _, cp in ipairs(checkpointsFolder:GetChildren()) do
	if cp:IsA("BasePart") then
		local id = cp:GetAttribute("CheckpointId")
		if id then
			checkpointMap[id] = cp

			cp.Touched:Connect(function(hit)
				local character = hit.Parent
				local player = Players:GetPlayerFromCharacter(character)
				if not player then return end

				local cpValue = player:FindFirstChild("Checkpoint")
				if cpValue then
					cpValue.Value = id
				end
			end)
		end
	end
end

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character)
		local hrp = character:WaitForChild("HumanoidRootPart")
		task.wait(0.1)

		local cpValue = player:FindFirstChild("Checkpoint")
		if cpValue and cpValue.Value ~= "START" then
			local cpPart = checkpointMap[cpValue.Value]
			if cpPart then
				hrp.CFrame = cpPart.CFrame + Vector3.new(0, 3, 0)
			end
		end
	end)
end)
```

### 6.2 Configuração dos checkpoints

Em cada `Part` dentro de `Workspace/Checkpoints`:
- Adicione atributo **CheckpointId** (String), exemplo:
  - primeiro checkpoint: `CP1`
  - segundo checkpoint: `CP2`

---

## 7) Configuração recomendada do personagem (plataforma)

No `StarterPlayer`:
- `CharacterWalkSpeed` = 16 (padrao)
- `CharacterJumpHeight` = 7.2 (ajuste conforme fase)
- `AutoJumpEnabled` = false

No mapa:
- Chao principal com `Anchored = true`
- Plataformas com boa margem para pulo
- Obstaculos com dano (script simples de `Humanoid:TakeDamage()`)

---

## 8) HUD basica de moedas (opcional)

1. Em `StarterGui`, crie um `ScreenGui` chamado `HUD`.
2. Adicione um `TextLabel` chamado `CoinsLabel`.
3. LocalScript em `HUD`:

```lua
local player = game.Players.LocalPlayer
local label = script.Parent:WaitForChild("CoinsLabel")

local stats = player:WaitForChild("leaderstats")
local coins = stats:WaitForChild("Coins")

local function update()
	label.Text = "Moedas: " .. coins.Value
end

coins.Changed:Connect(update)
update()
```

---

## 9) Checklist para testar rapido

- Entrar no Play e verificar:
  - Camera lateral fixa acompanhando personagem.
  - Personagem preso no plano (sem sair no eixo Z).
  - Moeda aumenta contador e some.
  - Ao tocar checkpoint, respawn ocorre nele apos morrer/reset.

---

## 10) Proximos upgrades

- Inimigos com patrulha (TweenService ou Path simples).
- Sistema de vidas.
- Fim de fase (portal).
- Salvar moedas/checkpoint com DataStore.
- Efeitos sonoros e particulas.

Se quiser, no proximo passo eu te entrego a **versao 2** com:
1) inimigo patrulhando,
2) dano por espinho,
3) tela de vitoria ao pegar uma chave.
