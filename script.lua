if getgenv().TC_LOADED then return warn("[TEAM_CHEATER] Ya cargado.") end
getgenv().TC_LOADED = true

local ok, Rayfield = pcall(function()
   return loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
end)
if not ok or not Rayfield then getgenv().TC_LOADED = false return end

local Window = Rayfield:CreateWindow({
   Name = "TEAM_CHEATER HUD",
   LoadingTitle = "Cargando Dominio...",
   LoadingSubtitle = "BY TEAM_CHEATER",
   ShowText = "Rayfield",
   Theme = "Default",
   ToggleUIKeybind = "K",
   ConfigurationSaving = { Enabled = false },
   Discord = { Enabled = true, Invite = "KzQqrqr6", RememberJoins = true },
   KeySystem = true,
   KeySettings = {
      Title = "HUD TEAM_CHEATER | Key",
      Subtitle = "Link In Discord Server",
      Note = "Join Server From Misc Tab",
      FileName = "HudKey",
      SaveKey = false,
      GrabKeyFromSite = true,
      Key = {"https://pastebin.com/raw/FtUzVK1i"}
   }
})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer

local function GetHR(char)
   if not char then return nil, nil end
   return char:FindFirstChildOfClass("Humanoid"), char:FindFirstChild("HumanoidRootPart")
end

local CreatedTabs = {}
local function GetOrCreateTab(name, buildFn)
   if CreatedTabs[name] then return CreatedTabs[name] end
   local tab = Window:CreateTab(name, nil)
   CreatedTabs[name] = tab
   if buildFn then buildFn(tab) end
   return tab
end

local DominioTab = Window:CreateTab("🌐 Dominio", nil)
DominioTab:CreateSection("Menú Principal - Elige una opción")
Rayfield:Notify({ Title = "TEAM_CHEATER", Content = "Dominio cargado correctamente ✅", Duration = 4 })

local function AttachAntiWeightSpeed(toggleName, sliderName, maxSpeed, increment, suffix)
   local enabled, speedVal = false, 16
   local mod = {}

   RunService.Heartbeat:Connect(function()
      if not enabled then return end
      local hum, root = GetHR(LP.Character)
      if hum and root then
         hum.WalkSpeed = speedVal
         if hum.MoveDirection.Magnitude > 0.05 then
            local d = hum.MoveDirection
            root.AssemblyLinearVelocity = Vector3.new(d.X * (speedVal * 0.85), root.AssemblyLinearVelocity.Y, d.Z * (speedVal * 0.85))
         end
      end
   end)

   LP.CharacterAdded:Connect(function(char)
      local hum = char:WaitForChild("Humanoid", 10)
      task.wait(0.2)
      if enabled and hum then hum.WalkSpeed = speedVal end
   end)

   function mod.Build(tab)
      tab:CreateToggle({
         Name = toggleName,
         CurrentValue = false,
         Callback = function(v)
            enabled = v
            if not v then
               local hum = GetHR(LP.Character)
               if hum then hum.WalkSpeed = 16 end
            end
         end
      })
      tab:CreateSlider({
         Name = sliderName,
         Range = {16, maxSpeed},
         Increment = increment,
         Suffix = suffix,
         CurrentValue = 16,
         Callback = function(v) speedVal = v end
      })
   end
   return mod
end

-- ====================== UTILIDAD ======================
DominioTab:CreateButton({
   Name = "⚙️ Abrir Utilidad",
   Callback = function()
      GetOrCreateTab("⚙️ Utilidad", function(Tab)
         Tab:CreateSection("Movement Cheats")
         local infJump, noclip, fly, flySpeed = false, false, false, 60

         UIS.JumpRequest:Connect(function()
            if infJump then
               local hum = GetHR(LP.Character)
               if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
            end
         end)

         RunService.Stepped:Connect(function()
            if noclip and LP.Character then
               for _, p in ipairs(LP.Character:GetDescendants()) do
                  if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end
               end
            end
         end)

         RunService.RenderStepped:Connect(function()
            if not fly then return end
            local hum, root = GetHR(LP.Character)
            local cam = workspace.CurrentCamera
            if root and hum and cam then
               hum.PlatformStand = true
               local mv = Vector3.zero
               if UIS:IsKeyDown(Enum.KeyCode.W) then mv += cam.CFrame.LookVector end
               if UIS:IsKeyDown(Enum.KeyCode.S) then mv -= cam.CFrame.LookVector end
               if UIS:IsKeyDown(Enum.KeyCode.A) then mv -= cam.CFrame.RightVector end
               if UIS:IsKeyDown(Enum.KeyCode.D) then mv += cam.CFrame.RightVector end
               if UIS:IsKeyDown(Enum.KeyCode.Space) then mv += Vector3.new(0, 1, 0) end
               if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then mv -= Vector3.new(0, 1, 0) end
               root.AssemblyLinearVelocity = mv.Magnitude > 0 and (mv.Unit * flySpeed) or Vector3.zero
            end
         end)

         Tab:CreateToggle({ Name = "Infinity Jump", CurrentValue = false, Callback = function(v) infJump = v end })
         Tab:CreateSlider({
            Name = "WalkSpeed", Range = {16, 500}, Increment = 1, CurrentValue = 16,
            Callback = function(v)
               local hum = GetHR(LP.Character)
               if hum then hum.WalkSpeed = v end
            end
         })
         Tab:CreateToggle({
            Name = "Fly (WASD + Space/Ctrl)", CurrentValue = false,
            Callback = function(v)
               fly = v
               if not v then
                  local hum, root = GetHR(LP.Character)
                  if hum then hum.PlatformStand = false end
                  if root then root.AssemblyLinearVelocity = Vector3.zero end
               end
            end
         })
         Tab:CreateToggle({ Name = "Noclip", CurrentValue = false, Callback = function(v) noclip = v end })
         Tab:CreateToggle({
            Name = "Godmode (Client Visual/Health)", CurrentValue = false,
            Callback = function(v)
               local hum = GetHR(LP.Character)
               if hum then
                  hum.MaxHealth = v and math.huge or 100
                  hum.Health = v and math.huge or 100
               end
            end
         })
      end)
      Rayfield:Notify({ Title = "Utilidad", Content = "Pestaña Utilidad lista ✅", Duration = 2 })
   end
})

-- ====================== SABER SIMULATOR ======================
DominioTab:CreateButton({
   Name = "⚔️ Abrir Saber Simulator",
   Callback = function()
      GetOrCreateTab("⚔️ Saber Simulator", function(Tab)
         Tab:CreateSection("Main")
         local function NotifyPending(n)
            Rayfield:Notify({ Title = n, Content = "Requiere RemoteEvent específico del juego", Duration = 2.5 })
         end
         for _, name in ipairs({"Auto Crown TP", "Auto Click", "Auto Sell", "Auto Buy All Weapons"}) do
            Tab:CreateToggle({ Name = name, CurrentValue = false, Callback = function(v) if v then NotifyPending(name) end end })
         end
         Tab:CreateSection("Prueba")
         for _, name in ipairs({"Coronas Infinity", "Monedas Infinity"}) do
            Tab:CreateToggle({ Name = name, CurrentValue = false, Callback = function(v) if v then NotifyPending(name) end end })
         end
      end)
      Rayfield:Notify({ Title = "Saber Simulator", Content = "Pestaña Saber Simulator lista ✅", Duration = 2 })
   end
})

-- ====================== JUEGOS DE VELOCIDAD ======================
local function CrearTabVelocidad(btnName, tabName, secText)
   local speedMod = AttachAntiWeightSpeed("⚡ Velocidad Anti-Peso", "🏃 Velocidad", 600, 5, " Anti-Weight Speed")
   DominioTab:CreateButton({
      Name = btnName,
      Callback = function()
         GetOrCreateTab(tabName, function(Tab)
            Tab:CreateSection(secText)
            speedMod.Build(Tab)
         end)
         Rayfield:Notify({ Title = tabName, Content = "Velocidad Anti-Peso cargada ✅", Duration = 3 })
      end
   })
end

CrearTabVelocidad("🐔 Steal a Chicken", "🐔 Steal a Chicken", "Movement Anti-Peso")
CrearTabVelocidad("🥚 Roba un Huevo", "🥚 Roba un Huevo", "Movement - ID: 107778070777162")

-- ====================== AIMBOT ARENA ======================
DominioTab:CreateButton({
   Name = "🎯 Aimbot Arena",
   Callback = function()
      GetOrCreateTab("🎯 Aimbot Arena", function(Tab)
         Tab:CreateSection("Movimiento - ID: 111144155822359")
         local arenaSpeed = AttachAntiWeightSpeed("⚡ Activar Velocidad", "🏃 Velocidad de Movimiento", 250, 2, " WalkSpeed")
         arenaSpeed.Build(Tab)

         local aimEnabled, teamCheck, useFOV, showFOV, stickyAim, predictAim = false, true, true, true, true, true
         local aimPart, maxDist, smoothness, fovRadius = "Head", 300, 0.45, 120
         local espEnabled, espHL, espBox, espInfo = false, true, true, true
         local lockedTarget = nil
         local ESPCache = {}
         local FOVCircle = nil

         pcall(function()
            if Drawing then
               FOVCircle = Drawing.new("Circle")
               FOVCircle.Visible = false
               FOVCircle.Radius = fovRadius
               FOVCircle.Thickness = 1.8
               FOVCircle.NumSides = 64
               FOVCircle.Filled = false
               FOVCircle.Color = Color3.fromRGB(255, 70, 70)
               FOVCircle.Transparency = 0.9
            end
         end)

         local function IsTeam(plr)
            return teamCheck and LP.Team and plr.Team and plr.Team == LP.Team
         end

         local function HideESP(e)
            if e.HL then e.HL.Enabled = false; e.HL.Adornee = nil end
            if e.Box then e.Box.Visible = false end
            if e.Lbl then e.Lbl.Visible = false end
         end

         local function ClearESP(plr)
            local e = ESPCache[plr]
            if not e then return end
            if e.HL then pcall(function() e.HL:Destroy() end) end
            if e.Box then pcall(function() e.Box:Remove() end) end
            if e.Lbl then pcall(function() e.Lbl:Remove() end) end
            ESPCache[plr] = nil
         end

         local function EnsureESP(plr)
            if plr == LP or ESPCache[plr] then return ESPCache[plr] end
            local e = {}
            pcall(function()
               local hl = Instance.new("Highlight")
               hl.FillColor = Color3.fromRGB(255, 65, 65)
               hl.OutlineColor = Color3.fromRGB(255, 255, 255)
               hl.FillTransparency = 0.55
               hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
               hl.Enabled = false
               hl.Parent = workspace:FindFirstChildOfClass("Folder") or workspace
               e.HL = hl
            end)
            pcall(function()
               if Drawing then
                  local box = Drawing.new("Square")
                  box.Thickness = 1.6
                  box.Filled = false
                  box.Color = Color3.fromRGB(255, 80, 80)
                  box.Visible = false
                  e.Box = box

                  local lbl = Drawing.new("Text")
                  lbl.Size = 14
                  lbl.Center = true
                  lbl.Outline = true
                  lbl.Color = Color3.fromRGB(255, 255, 255)
                  lbl.Visible = false
                  e.Lbl = lbl
               end
            end)
            ESPCache[plr] = e
            return e
         end

         for _, plr in ipairs(Players:GetPlayers()) do EnsureESP(plr) end
         Players.PlayerAdded:Connect(EnsureESP)
         Players.PlayerRemoving:Connect(ClearESP)

         local function IsTargetValid(plr, cam, center, myRoot)
            if not plr or plr == LP or not plr.Parent or IsTeam(plr) then return nil, nil end
            local hum, root = GetHR(plr.Character)
            local part = plr.Character and (plr.Character:FindFirstChild(aimPart) or root)
            if not (hum and hum.Health > 0 and part and root and myRoot) then return nil, nil end

            local dist3D = (root.Position - myRoot.Position).Magnitude
            if dist3D > maxDist then return nil, nil end

            local pos, onScreen = cam:WorldToViewportPoint(part.Position)
            if not onScreen or pos.Z <= 0 then return nil, nil end

            local d2 = (Vector2.new(pos.X, pos.Y) - center).Magnitude
            if useFOV and d2 > fovRadius * 1.15 then return nil, nil end

            return part, d2
         end

         local function GetAimPoint(part, cam)
            if not predictAim then return part.Position end
            local vel = part.AssemblyLinearVelocity
            local dist = (part.Position - cam.CFrame.Position).Magnitude
            local travelTime = math.clamp(dist / 650, 0, 0.16)
            return part.Position + (vel * travelTime)
         end

         local function GetClosestTarget(cam, center)
            local _, myRoot = GetHR(LP.Character)
            if not myRoot or not cam then
               lockedTarget = nil
               return nil
            end

            if stickyAim and lockedTarget then
               local part = IsTargetValid(lockedTarget, cam, center, myRoot)
               if part then return part end
               lockedTarget = nil
            end

            local bestPlr, bestPart, bestDist = nil, nil, math.huge
            for _, plr in ipairs(Players:GetPlayers()) do
               local part, d2 = IsTargetValid(plr, cam, center, myRoot)
               if part and d2 and d2 < bestDist then
                  bestDist = d2
                  bestPlr = plr
                  bestPart = part
               end
            end

            lockedTarget = bestPlr
            return bestPart
         end

         local function UpdateESP(cam)
            local _, myRoot = GetHR(LP.Character)
            for plr, e in pairs(ESPCache) do
               local hum, root = GetHR(plr.Character)
               local head = plr.Character and plr.Character:FindFirstChild("Head")
               local valid = espEnabled and cam and myRoot and hum and hum.Health > 0 and root and not IsTeam(plr)
               local dist = valid and (root.Position - myRoot.Position).Magnitude or math.huge
               if valid and dist > maxDist then valid = false end

               if not valid then HideESP(e); continue end

               if e.HL then
                  if espHL then
                     if e.HL.Adornee ~= plr.Character then e.HL.Adornee = plr.Character end
                     e.HL.Enabled = true
                  else
                     e.HL.Enabled = false
                  end
               end

               local topPos, onTop = cam:WorldToViewportPoint((head and head.Position or root.Position) + Vector3.new(0, 0.9, 0))
               local botPos, onBot = cam:WorldToViewportPoint(root.Position - Vector3.new(0, 3.1, 0))
               local show2D = (onTop or onBot) and (topPos.Z > 0 or botPos.Z > 0)

               if not show2D then
                  if e.Box then e.Box.Visible = false end
                  if e.Lbl then e.Lbl.Visible = false end
                  continue
               end

               local cx = (topPos.X + botPos.X) * 0.5
               local ty = math.min(topPos.Y, botPos.Y)

               if e.Box then
                  if espBox then
                     local h = math.clamp(math.abs(botPos.Y - topPos.Y), 12, 400)
                     local w = math.clamp(h * 0.58, 8, 260)
                     e.Box.Size = Vector2.new(w, h)
                     e.Box.Position = Vector2.new(cx - w * 0.5, ty)
                     e.Box.Visible = true
                  else
                     e.Box.Visible = false
                  end
               end

               if e.Lbl then
                  if espInfo then
                     e.Lbl.Text = string.format("%s [%dm]", plr.DisplayName, math.floor(dist))
                     e.Lbl.Position = Vector2.new(cx, ty - 16)
                     e.Lbl.Visible = true
                  else
                     e.Lbl.Visible = false
                  end
               end
            end
         end

         RunService.RenderStepped:Connect(function(dt)
            local cam = workspace.CurrentCamera
            local center = cam and Vector2.new(cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5) or Vector2.zero

            if FOVCircle and cam then
               FOVCircle.Position = center
               FOVCircle.Radius = fovRadius
               FOVCircle.Visible = showFOV
            end

            if espEnabled then UpdateESP(cam) end

            if aimEnabled and cam then
               local target = GetClosestTarget(cam, center)
               if target then
                  local aimPos = GetAimPoint(target, cam)
                  local goalCF = CFrame.lookAt(cam.CFrame.Position, aimPos)
                  local alpha = math.clamp(smoothness * (dt * 60), 0.08, 1)
                  cam.CFrame = cam.CFrame:Lerp(goalCF, alpha)
               end
            else
               lockedTarget = nil
            end
         end)

         Tab:CreateSection("ESP")
         Tab:CreateToggle({
            Name = "👁️ Activar ESP", CurrentValue = false,
            Callback = function(v)
               espEnabled = v
               if not v then for _, e in pairs(ESPCache) do HideESP(e) end end
            end
         })
         Tab:CreateToggle({ Name = "✨ Contorno 3D (Highlight)", CurrentValue = true, Callback = function(v) espHL = v end })
         Tab:CreateToggle({ Name = "📦 Caja 2D (Box)", CurrentValue = true, Callback = function(v) espBox = v end })
         Tab:CreateToggle({ Name = "🏷️ Nombre y Distancia", CurrentValue = true, Callback = function(v) espInfo = v end })

         Tab:CreateSection("Aimbot & FOV")
         Tab:CreateToggle({
            Name = "🎯 Activar Aimbot", CurrentValue = false,
            Callback = function(v)
               aimEnabled = v
               if not v then lockedTarget = nil end
            end
         })
         Tab:CreateToggle({ Name = "🔒 Fijar Objetivo (Precisión)", CurrentValue = true, Callback = function(v) stickyAim = v end })
         Tab:CreateToggle({ Name = "⚡ Predicción de Movimiento", CurrentValue = true, Callback = function(v) predictAim = v end })
         Tab:CreateToggle({
            Name = "⭕ Mostrar Círculo FOV", CurrentValue = true,
            Callback = function(v) showFOV = v; if FOVCircle and not v then FOVCircle.Visible = false end end
         })
         Tab:CreateToggle({ Name = "🎯 Apuntar Solo Dentro del FOV", CurrentValue = true, Callback = function(v) useFOV = v end })
         Tab:CreateSlider({
            Name = "⚪ Tamaño del FOV", Range = {20, 500}, Increment = 5, Suffix = " px", CurrentValue = 120,
            Callback = function(v) fovRadius = v; if FOVCircle then FOVCircle.Radius = v end end
         })
         Tab:CreateToggle({ Name = "🛡️ Ignorar Mismo Equipo (Team Check)", CurrentValue = true, Callback = function(v) teamCheck = v end })
         Tab:CreateDropdown({
            Name = "📍 Parte Objetivo", Options = {"Head", "HumanoidRootPart"}, CurrentOption = {"Head"}, MultipleOptions = false,
            Callback = function(opt) aimPart = type(opt) == "table" and (opt[1] or "Head") or opt end
         })
         Tab:CreateSlider({ Name = "📏 Distancia Máxima", Range = {50, 1000}, Increment = 25, Suffix = " Studs", CurrentValue = 300, Callback = function(v) maxDist = v end })
         Tab:CreateSlider({ Name = "🎚️ Precisión / Suavidad", Range = {5, 100}, Increment = 5, Suffix = "%", CurrentValue = 45, Callback = function(v) smoothness = v / 100 end })
      end)
      Rayfield:Notify({ Title = "Aimbot Arena", Content = "Aimbot de alta precisión y ESP cargados ✅", Duration = 3 })
   end
})
