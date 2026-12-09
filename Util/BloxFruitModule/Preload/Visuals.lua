-- ----------------------------------------------------
-- Dеоbfuѕсatеԁ Wіtһ LеaκD
-- https://leakd.fr
-- ----------------------------------------------------

local players = game:GetService("Players")
local runService = game:GetService("RunService")
local replicatedStorage = game:GetService("ReplicatedStorage")
local userInputService = game:GetService("UserInputService")
local collectionService = game:GetService("CollectionService")
local tweenService = game:GetService("TweenService")
local lighting = game:GetService("Lighting")
local getService = not game and game.GetService and runService

local v1 = getService or game.ClassName ~= "DataModel"
  or typeof and typeof(players) ~= "Instance"
  or not (getmetatable and setmetatable and type and pcall and rawget and rawset)

if v1 then
  while true do
    task.wait()
    warn("stop skidding - flazhy")
  end
end

local function f1(p1)
  local v2 = getthreadidentity and setthreadidentity
  local v3

  if v2 then
    pcall(function()
      v3 = getthreadidentity()
      setthreadidentity(8)
    end)
  end

  local ok, result = pcall(function() return game:GetObjects(p1) end)

  if v3 and setthreadidentity then
    pcall(function() setthreadidentity(v3) end)
  end

  if ok and result and #result > 0 then
    return result
  end

  return nil, result
end

local visualsM = {}
local v4 = require(replicatedStorage.Notification)
local localPlayer = players.LocalPlayer

function visualsM.GiveDarkBlade(p2)
  v4.new("<Color=Purple>Quantum Onyx: Gifted you Triple Darkblade<Color=/>"):Display()
  local v5 = require(replicatedStorage.Effect.Container.Yoru2.SphereSlicesV2)
  local v6 = require(replicatedStorage.Effect.Container.WeaponReworks.DarkBladeHeld)
  local v7 = require(replicatedStorage.Effect.Container.Yoru2.SlashV2)
  local v8 = require(replicatedStorage.Effect.Container.Yoru2.InitialSlash)

  if not replicatedStorage:FindFirstChild("TEST SWORD") then
    local rbxassetid18631972861 = f1("rbxassetid://18631972861")
    local testSWORD = rbxassetid18631972861 and rbxassetid18631972861[1]

    if testSWORD then
      testSWORD.Name = "TEST SWORD"
      testSWORD.Parent = replicatedStorage
    end
  end

  local v9 = { 9897433972, 9897434364, 9897435270, 9897435626 }
  local testSWORD2 = replicatedStorage:FindFirstChild("TEST SWORD")

  local v10 = {
    comboStep = 1,
    lastAttack = 0,
    resetTimer = nil,
    equipped = false,
    canM1 = true,
    m1CD = 0.5,
    holdZ = false,
    holdX = false,
    currentAnim = nil,
    idleTrack = nil,
    holdZFlag = Instance.new("BoolValue"),
    holdXFlag = Instance.new("BoolValue"),
  }

  local function makeAnimator()
    if v10.equipped then
      local humanoid = localPlayer.Character
        and localPlayer.Character:FindFirstChildOfClass("Humanoid")

      if humanoid then
        local animator = humanoid:FindFirstChild("Animator")
          or Instance.new("Animator", humanoid)

        if not (v10.idleTrack and v10.idleTrack.IsPlaying) then
          if v10.currentAnim and v10.currentAnim.IsPlaying then
            v10.currentAnim:Stop()
          end

          local animation = Instance.new("Animation")
          animation.AnimationId = "rbxassetid://10432912847"

          local loadAnimation = animator:LoadAnimation(animation)
          loadAnimation.Looped = true
          loadAnimation:Play()

          v10.idleTrack = loadAnimation
        end
      end
    end
  end

  local function makeAnimator2()
    if v10.equipped and v10.canM1 and tick() - v10.lastAttack >= v10.m1CD then
      v10.canM1 = false
      v10.lastAttack = tick()

      if v10.idleTrack and v10.idleTrack.IsPlaying then
        v10.idleTrack:Stop()
        v10.idleTrack = nil
      end

      if v10.currentAnim and v10.currentAnim.IsPlaying then
        v10.currentAnim:Stop(0)
      end

      local humanoid2 = localPlayer.Character
        and localPlayer.Character:FindFirstChildOfClass("Humanoid")

      if humanoid2 then
        local animator2 = humanoid2:FindFirstChild("Animator")
          or Instance.new("Animator", humanoid2)

        local animation2 = Instance.new("Animation")
        animation2.AnimationId = "rbxassetid://" .. v9[v10.comboStep]

        local loadAnimation2 = animator2:LoadAnimation(animation2)
        loadAnimation2.Looped = false
        loadAnimation2:Play()

        v10.currentAnim = loadAnimation2
      end

      v10.comboStep = v10.comboStep % 4 + 1

      if v10.resetTimer then
        v10.resetTimer:Disconnect()
      end

      v10.resetTimer = runService.Stepped:Connect(function()
        if tick() - v10.lastAttack >= 1.5 then
          v10.comboStep = 1
          v10.resetTimer:Disconnect()
          v10.resetTimer = nil
        end
      end)

      task.delay(v10.m1CD, function()
        v10.canM1 = true

        if v10.equipped and (not v10.currentAnim or not v10.currentAnim.IsPlaying) then
          makeAnimator()
        end
      end)
    end
  end

  local function makeAnimator3()
    if v10.equipped and not v10.holdZ then
      local humanoidRootPart = localPlayer.Character
        and localPlayer.Character:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart then
        if v10.idleTrack and v10.idleTrack.IsPlaying then
          v10.idleTrack:Stop()
          v10.idleTrack = nil
        end

        if v10.currentAnim then
          v10.currentAnim:Stop()
        end

        v10.holdZ = true
        v10.holdZFlag.Value = true

        local humanoid3 = localPlayer.Character:FindFirstChildOfClass("Humanoid")

        if humanoid3 then
          local animator3 = humanoid3:FindFirstChild("Animator")
            or Instance.new("Animator", humanoid3)

          local animation3 = Instance.new("Animation")
          animation3.AnimationId = "rbxassetid://14413040313"

          local loadAnimation3 = animator3:LoadAnimation(animation3)
          loadAnimation3.Looped = false
          loadAnimation3:Play()

          v10.currentAnim = loadAnimation3

          loadAnimation3.Stopped:Connect(function()
            if v10.equipped and not v10.holdZ then
              makeAnimator()
            end
          end)
        end

        v5({
          player = localPlayer,
          hrp = humanoidRootPart,
          startSlicesPosition = humanoidRootPart.Position,
          endSlicesPosition = humanoidRootPart.Position
            + humanoidRootPart.CFrame.LookVector * 60,
          duration = 1,
        })
      end
    end
  end

  local function f2()
    if v10.equipped then
      v10.holdZ = false
      v10.holdZFlag.Value = false
      makeAnimator()
    end
  end

  local function makeAnimator4()
    local equipped = v10.equipped and not v10.holdX
    local humanoidRootPart2

    if equipped then
      humanoidRootPart2 = localPlayer.Character
        and localPlayer.Character:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart2 then
        if v10.idleTrack and v10.idleTrack.IsPlaying then
          v10.idleTrack:Stop()
          v10.idleTrack = nil
        end

        if v10.currentAnim then
          v10.currentAnim:Stop()
        end

        v10.holdX = true
        v10.holdXFlag.Value = true

        local humanoid4 = localPlayer.Character:FindFirstChildOfClass("Humanoid")

        if humanoid4 then
          local animator4 = humanoid4:FindFirstChild("Animator")
            or Instance.new("Animator", humanoid4)

          local animation4 = Instance.new("Animation")
          animation4.AnimationId = "rbxassetid://14468672805"

          local loadAnimation4 = animator4:LoadAnimation(animation4)
          loadAnimation4.Looped = false
          loadAnimation4:Play()

          v10.currentAnim = loadAnimation4

          loadAnimation4.Stopped:Connect(function()
            if v10.equipped and not v10.holdX then
              makeAnimator()
            end
          end)
        end

        task.spawn(function()
          v6({
            player = localPlayer,
            hrp = humanoidRootPart2,
            chargeTime = 1.5,
            special = false,
            skill1Held = v10.holdXFlag,
          })
        end)
      end
    end
  end

  local function f3()
    local holdX = v10.equipped and v10.holdX
    local humanoidRootPart3, position, getServerTimeNow

    if holdX then
      v10.holdX = false
      v10.holdXFlag.Value = false

      humanoidRootPart3 = localPlayer.Character
        and localPlayer.Character:FindFirstChild("HumanoidRootPart")

      if humanoidRootPart3 then
        position = humanoidRootPart3.Position
        local lookVector = humanoidRootPart3.CFrame.LookVector
        getServerTimeNow = workspace:GetServerTimeNow()

        for _, value in ipairs({
          lookVector,
          (CFrame.new(Vector3.zero, lookVector) * CFrame.Angles(0, math.rad(-35), 0)).LookVector,
          (CFrame.new(Vector3.zero, lookVector) * CFrame.Angles(0, math.rad(35), 0)).LookVector,
        }) do
          task.spawn(function()
            v8({
              player = localPlayer,
              hrp = humanoidRootPart3,
              origin = position,
              fireDir = value,
              Stage = 2,
            })

            v7({
              player = localPlayer,
              hrp = humanoidRootPart3,
              origin = position,
              fireDir = value,
              targetPos = position + value * 800,
              fliesFor = 2.5,
              ClockTime = getServerTimeNow,
              specialActivated = false,
            })
          end)
        end

        task.wait(0.2)

        if v10.equipped then
          makeAnimator()
        end
      end
    end
  end

  userInputService.InputBegan:Connect(function(input, p3)
    if userInputService:GetFocusedTextBox() then
      return
    end

    if v10.equipped then
      if input.KeyCode == Enum.KeyCode.Z then
        makeAnimator3()
      elseif input.KeyCode == Enum.KeyCode.X then
        makeAnimator4()
      elseif input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        makeAnimator2()
      end
    end
  end)

  userInputService.InputEnded:Connect(function(input2, p4)
    if v10.equipped then
      if input2.KeyCode == Enum.KeyCode.Z then
        f2()
      elseif input2.KeyCode == Enum.KeyCode.X and v10.holdX then
        f3()
      end
    end
  end)

  local function getClone(character, p5)
    for _, value2 in pairs({ "TDB_WEAR", "TDB_EQUIP" }) do
      local findFirstChild = character:FindFirstChild(value2)

      if findFirstChild then
        findFirstChild:Destroy()
      end
    end

    local testSWORD3 = replicatedStorage:FindFirstChild("TEST SWORD") or testSWORD2

    if not testSWORD3 then
      return
    end

    local name = p5 and "TDB_EQUIP" or "TDB_WEAR"
    local findFirstChild2 = testSWORD3:FindFirstChild(name)

    if not findFirstChild2 then
      return
    end

    local clone = findFirstChild2:Clone()
    local findFirstChild3 = character.FindFirstChild
    clone.Name = name
    local firstChild = findFirstChild3(character, "UpperTorso")

    local torso = firstChild
    torso = firstChild or character:FindFirstChild("Torso")

    local rightHand = character:FindFirstChild("RightHand")

    local rightArm = rightHand
    rightArm = rightHand or character:FindFirstChild("Right Arm")

    local leftHand = character:FindFirstChild("LeftHand")

    local leftArm = leftHand
    leftArm = leftHand or character:FindFirstChild("Left Arm")

    local head = character:FindFirstChild("Head")

    if p5 then
      for key, value3 in pairs({
        DarkBladeR = { dummy = clone:FindFirstChild("RightHand"), target = rightArm or torso },
        DarkBladeL = { dummy = clone:FindFirstChild("LeftHand"), target = leftArm or torso },
        DarkBladeH = { dummy = clone:FindFirstChild("Head"), target = head or torso },
      }) do
        local findFirstChild4 = clone:FindFirstChild(key)

        local findFirstChild5 = findFirstChild4
          and findFirstChild4:FindFirstChild("Handle", true)

        if findFirstChild4 and findFirstChild5 and value3.dummy and value3.target then
          local toObjectSpace = value3.dummy.CFrame:ToObjectSpace(findFirstChild5.CFrame)
          local cframe = findFirstChild5.CFrame
          local list = {}
          local v11 = value3.target.CFrame * toObjectSpace * cframe:Inverse()

          for _, value4 in pairs(findFirstChild4:GetDescendants()) do
            if value4:IsA("WeldConstraint") then
              value4.Enabled = false
              table.insert(list, value4)

              if value4.Parent.Name == "Handle" then
                value4.Part0 = value3.target
              end
            end
          end

          for _, value5 in pairs(findFirstChild4:GetDescendants()) do
            if value5:IsA("BasePart") then
              value5.CFrame = v11 * value5.CFrame
            end
          end

          for _, value6 in ipairs(list) do
            value6.Enabled = true
          end

          pcall(function()
            if findFirstChild4:FindFirstChild("Right")
              and findFirstChild4.Right:FindFirstChild("Hidden") then
              findFirstChild4.Right.Hidden:Destroy()
            end
          end)
        end
      end

      for _, value7 in pairs({ "RightHand", "LeftHand", "Head", "UpperTorso" }) do
        local findFirstChild6 = clone:FindFirstChild(value7)

        if findFirstChild6 then
          findFirstChild6:Destroy()
        end
      end
    else
      local upperTorso = clone:FindFirstChild("UpperTorso")

      if upperTorso and torso then
        for _, value8 in pairs({ "DarkBlade1", "DarkBlade2", "DarkBlade3" }) do
          local findFirstChild7 = clone:FindFirstChild(value8)

          local findFirstChild8 = findFirstChild7
          findFirstChild8 = findFirstChild7 and findFirstChild7:FindFirstChild("Handle", true)

          if findFirstChild7 and findFirstChild8 then
            local toObjectSpace2 = upperTorso.CFrame:ToObjectSpace(findFirstChild8.CFrame)
            local cframe2 = findFirstChild8.CFrame
            local list2 = {}
            local v12 = torso.CFrame * toObjectSpace2 * cframe2:Inverse()

            for _, value9 in pairs(findFirstChild7:GetDescendants()) do
              if value9:IsA("WeldConstraint") then
                value9.Enabled = false
                table.insert(list2, value9)

                if value9.Parent.Name == "Handle" then
                  value9.Part0 = torso
                end
              end
            end

            for _, value10 in pairs(findFirstChild7:GetDescendants()) do
              if value10:IsA("BasePart") then
                value10.CFrame = v12 * value10.CFrame
              end
            end

            for _, value11 in ipairs(list2) do
              value11.Enabled = true
            end
          end
        end

        upperTorso:Destroy()
      end
    end

    clone.Parent = character
    return clone
  end

  local function f4(tripleDarkBlade)
    if tripleDarkBlade.Name == "Triple Dark Blade" then
      tripleDarkBlade.Activated:Connect(function()
        if v10.equipped then
          makeAnimator2()
        end
      end)

      tripleDarkBlade.Equipped:Connect(function()
        v10.equipped = true
        getClone(localPlayer.Character or localPlayer.CharacterAdded:Wait(), true)
        v10.comboStep = 1

        if v10.resetTimer then
          v10.resetTimer:Disconnect()
          v10.resetTimer = nil
        end

        task.wait(0.2)
        makeAnimator()
      end)

      tripleDarkBlade.Unequipped:Connect(function()
        v10.equipped = false

        if v10.idleTrack and v10.idleTrack.IsPlaying then
          v10.idleTrack:Stop()
        end

        local animator5 = localPlayer.Character
          and localPlayer.Character:FindFirstChildOfClass("Humanoid")
          and localPlayer.Character:FindFirstChildOfClass("Humanoid"):FindFirstChild("Animator")

        if animator5 then
          for _, value12 in pairs(animator5:GetPlayingAnimationTracks()) do
            value12:Stop()
          end
        end

        v10.currentAnim = nil
        v10.idleTrack = nil

        getClone(localPlayer.Character or localPlayer.CharacterAdded:Wait(), false)

        v10.holdZ = false
        v10.holdZFlag.Value = false
        v10.holdX = false
        v10.holdXFlag.Value = false
      end)
    end
  end

  local tripleDarkBlade2 = localPlayer.Backpack:FindFirstChild("Triple Dark Blade")
    or localPlayer.Character and localPlayer.Character:FindFirstChild("Triple Dark Blade")

  if tripleDarkBlade2 then
    tripleDarkBlade2:Destroy()
  end

  local tripleDarkBlade3 = Instance.new("Tool")
  tripleDarkBlade3.Name = "Triple Dark Blade"
  tripleDarkBlade3.RequiresHandle = false
  tripleDarkBlade3:SetAttribute("ItemId", 1190)
  tripleDarkBlade3.ToolTip = "Sword"
  tripleDarkBlade3.Parent = localPlayer.Backpack

  f4(tripleDarkBlade3)
  getClone(localPlayer.Character or localPlayer.CharacterAdded:Wait(), false)

  for _, value13 in pairs(localPlayer.Backpack:GetChildren()) do
    f4(value13)
  end

  localPlayer.Backpack.ChildAdded:Connect(f4)
end

function visualsM.GiveDivineArt(p6)
  v4.new("<Color=Purple>Quantum Onyx: Gifted you Divine Art<Color=/>"):Display()
  local sound = require(replicatedStorage:WaitForChild("Util")).Sound

  local function f5(humanoidRootPart4)
    local enemies = workspace:FindFirstChild("Enemies")

    if not enemies then
      return nil
    end

    local v13
    local huge = math.huge

    for _, value14 in pairs(enemies:GetChildren()) do
      if value14:IsA("Model") and value14 ~= localPlayer.Character then
        local humanoidRootPart5 = value14:FindFirstChild("HumanoidRootPart")
        local humanoid5 = value14:FindFirstChildOfClass("Humanoid")

        if humanoidRootPart5 and humanoid5 and humanoid5.Health > 0 then
          local magnitude = (humanoidRootPart5.Position - humanoidRootPart4.Position).Magnitude

          if magnitude < huge and magnitude < 80 then
            v13 = humanoidRootPart5
            huge = magnitude
          end
        end
      end
    end

    return v13
  end

  local function f6(humanoidRootPart6, p7)
    local list3 = {}
    local enemies2 = workspace:FindFirstChild("Enemies")

    if not enemies2 then
      return list3
    end

    for _, value15 in pairs(enemies2:GetChildren()) do
      if value15:IsA("Model") and value15 ~= localPlayer.Character then
        local humanoid6 = value15:FindFirstChildOfClass("Humanoid")
        local humanoidRootPart7 = value15:FindFirstChild("HumanoidRootPart")

        if humanoid6 and humanoid6.Health > 0 and humanoidRootPart7 then
          if (humanoidRootPart7.Position - humanoidRootPart6.Position).Magnitude < p7 then
            table.insert(list3, { value15, humanoidRootPart7.Position })
          end
        end
      end
    end

    return list3
  end

  local v14 = require(replicatedStorage.Effect.Container.Angel.M1)
  local v15 = require(replicatedStorage.Effect.Container.Angel.Z)
  local v16 = require(replicatedStorage.Effect.Container.Angel.XCharge)
  local v17 = require(replicatedStorage.Effect.Container.Angel.XCharChains)
  local v18 = require(replicatedStorage.Effect.Container.Angel.XCameraChains)
  local v19 = require(replicatedStorage.Effect.Container.Angel.C)
  local v20 = 0
  local flag = true
  local flag2 = false
  local v21 = { 18699539486, 18699541378, 18699542775, 18699545564 }

  local v22 = {
    Z = 18637207623,
    Charge = 18686496907,
    Execute = 18637209873,
    Grab = 18637217215,
  }

  local flag3 = false
  local boolValue = Instance.new("BoolValue")
  local flag4 = false
  local boolValue2 = Instance.new("BoolValue")
  local flag5 = false
  local boolValue3 = Instance.new("BoolValue")
  local list4 = {}

  local animation5 = Instance.new("Animation")
  animation5.AnimationId = "rbxassetid://102742789963001"

  local divineArt = localPlayer.Backpack:FindFirstChild("Divine Art")
    or localPlayer.Character and localPlayer.Character:FindFirstChild("Divine Art")

  if divineArt then
    divineArt:Destroy()
  end

  local divineArt2 = Instance.new("Tool")
  divineArt2.Name = "Divine Art"
  divineArt2.RequiresHandle = false
  divineArt2:SetAttribute("ItemId", 1262)
  divineArt2.ToolTip = "Melee"
  divineArt2.TextureId = "rbxassetid://78665997727824"
  divineArt2.Parent = localPlayer.Backpack

  local function f7()
    for _, value16 in pairs(list4) do
      if value16 then
        value16:Stop()
      end
    end

    list4 = {}
  end

  local v23

  local function f8()
    v20 = 0

    if v23 then
      task.cancel(v23)
      v23 = nil
    end
  end

  local function f9()
    if v23 then
      task.cancel(v23)
    end

    v23 = task.delay(1.5, function()
      v20 = 0
      v23 = nil
    end)
  end

  local animator6

  local function makeAnimator5()
    if not animator6 or not animator6.Parent then
      local character2 = localPlayer.Character
      local humanoid7 = character2 and character2:FindFirstChildOfClass("Humanoid")

      if humanoid7 then
        animator6 = humanoid7:FindFirstChild("Animator") or Instance.new("Animator", humanoid7)
      end
    end

    return animator6
  end

  local loadAnimation5

  local function makeAnimation(p8, p9)
    local animator7 = makeAnimator5()

    if not animator7 then
      return nil
    end

    if loadAnimation5 then
      loadAnimation5:Stop()
    end

    local animation6 = Instance.new("Animation")
    animation6.AnimationId = "rbxassetid://" .. p8

    loadAnimation5 = animator7:LoadAnimation(animation6)
    loadAnimation5:Play()

    if p9 then
      loadAnimation5.Looped = true
    end

    return loadAnimation5
  end

  local loadAnimation6

  local function f10()
    local animator8 = makeAnimator5()

    if not animator8 then
      return
    end

    if loadAnimation6 then
      loadAnimation6:Stop()
    end

    loadAnimation6 = animator8:LoadAnimation(animation5)
    loadAnimation6:Play()
    loadAnimation6.Looped = true
  end

  local function f11()
    if loadAnimation6 then
      loadAnimation6:Stop()
      loadAnimation6 = nil
    end
  end

  local v24

  local function f12()
    if not flag2 or not flag then
      return
    end

    local character3 = localPlayer.Character

    if not character3 then
      return
    end

    local humanoidRootPart8 = character3:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart8 then
      return
    end

    if v23 then
      task.cancel(v23)
      v23 = nil
    end

    v20 = v20 + 1

    if v20 > 4 then
      v20 = 1
    end

    f11()
    flag = false

    if v24 then
      v24:Stop()
    end

    v24 = makeAnimation(v21[v20], false)
    v14({ hrp = humanoidRootPart8, index = v20 })

    if v24 then
      v24.Stopped:Connect(function()
        v24 = nil
        flag = true

        if flag2 and not flag3 and not flag4 and not flag5 then
          f10()
        end

        f9()
      end)
    else
      flag = true

      if flag2 and not flag3 and not flag4 and not flag5 then
        f10()
      end

      f9()
    end
  end

  local function f13()
    if not flag2 or flag3 then
      return
    end

    local character4 = localPlayer.Character

    if not character4 then
      return
    end

    local humanoidRootPart9 = character4:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart9 then
      return
    end

    flag3 = true
    boolValue.Value = true
    f11()

    if v24 then
      v24:Stop()
      v24 = nil
    end

    makeAnimation(v22.Z, false)
    sound:Play("Angel A- Angel Hold", humanoidRootPart9.Position, nil, 0.8, 1)

    task.spawn(function()
      while flag3 and flag2 do
        local character5 = localPlayer.Character

        if not character5 then
          break
        end

        local humanoidRootPart10 = character5:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart10 then
          break
        end

        v15({ Root = humanoidRootPart10, Holding = boolValue })
        task.wait()
      end
    end)

    task.spawn(function()
      task.wait(0.5)

      if flag3 and flag2 then
        makeAnimation(v22.Charge, true)
        sound:Play("AngelZChains", humanoidRootPart9.Position, nil, 0.7, 0.5)
      end
    end)
  end

  local function f14()
    if not flag2 or not flag3 then
      return
    end

    flag3 = false
    boolValue.Value = false
    local character6 = localPlayer.Character

    if not character6 then
      return
    end

    local humanoidRootPart11 = character6:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart11 then
      return
    end

    local v25 = f5(humanoidRootPart11)
    f11()
    makeAnimation(v22.Execute, false)

    sound:Play("Angel A- Angel Release", humanoidRootPart11.Position, nil, 0.75, 1)
    sound:Play("Angel A- Angel Release_2", humanoidRootPart11.Position, nil, 0.7, 1.2)

    task.delay(0.3, function()
      sound:Play(
        "Angel A- Explosion", v25 and v25.Position or humanoidRootPart11.Position, nil, 0.8, 1
      )

      sound:Play(
        "AngelZExplosion", v25 and v25.Position or humanoidRootPart11.Position, nil, 0.75, 1.1
      )
    end)

    task.delay(0.5, function()
      sound:Play("AngelZDisappear2", humanoidRootPart11.Position, nil, 0.6, 1)
      sound:Play("Angel A- Body Disappear", humanoidRootPart11.Position, nil, 0.65, 1)
      sound:Play("Angel A- Body Disappear_2", humanoidRootPart11.Position, nil, 0.6, 1.1)
    end)

    v15({
      Root = humanoidRootPart11,
      CFrame = humanoidRootPart11.CFrame * CFrame.new(0, 0, -5),
      EnemyRoot = v25,
      Holding = nil,
      Hakai = true,
      ExplosionPos = v25 and v25.Position
        or humanoidRootPart11.Position + humanoidRootPart11.CFrame.LookVector * 10,
    })

    task.delay(0.3, function()
      if flag2 and not flag3 and not flag4 and not flag5 then
        makeAnimation(v22.Grab, false)
      end
    end)

    task.delay(0.8, function()
      if flag2 and not flag3 and not flag4 and not flag5 then
        f10()
      end
    end)
  end

  local function f15()
    if not flag2 or flag4 then
      return
    end

    local character7 = localPlayer.Character

    if not character7 then
      return
    end

    if not character7:FindFirstChild("HumanoidRootPart") then
      return
    end

    flag4 = true
    boolValue2.Value = true
    f11()

    if v24 then
      v24:Stop()
      v24 = nil
    end

    makeAnimation(18686500373, true)

    task.spawn(function()
      if v16 then
        v16({ Character = character7, Holding = boolValue2 })
      end
    end)
  end

  local function f16()
    if not flag2 or not flag4 then
      return
    end

    flag4 = false
    boolValue2.Value = false
    local character8 = localPlayer.Character

    if not character8 then
      return
    end

    local humanoidRootPart12 = character8:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart12 then
      return
    end

    f11()
    makeAnimation(18686502223, false)
    sound:Play("Angel B- Attack", humanoidRootPart12.Position, nil, 0.8, 1)

    task.delay(0.2, function()
      sound:Play("Angel B- Explosion", humanoidRootPart12.Position, nil, 0.75, 1)
    end)

    task.delay(0.5, function()
      sound:Play("Angel B- Enemy Chains", humanoidRootPart12.Position, nil, 0.7, 0.5)
    end)

    local map = f6(humanoidRootPart12, 120)

    if #map > 0 then
      for _, value17 in pairs(map) do
        local humanoidRootPart13 = value17[1]:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart13 then
          task.spawn(function()
            if v17 then
              v17({ hrp = humanoidRootPart13, lastsFor = 3 })
            end
          end)
        end
      end
    end

    if v17 then
      v17({ hrp = humanoidRootPart12, lastsFor = 2 })
    end

    if v18 then
      v18({ hrp = humanoidRootPart12, lastsFor = 2 })
    end

    task.delay(0.5, function()
      if flag2 and not flag3 and not flag4 and not flag5 then
        f10()
      end
    end)
  end

  local v26

  local function f17()
    if not flag2 or flag5 then
      return
    end

    local character9 = localPlayer.Character

    if not character9 then
      return
    end

    local humanoidRootPart14 = character9:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart14 then
      return
    end

    f7()
    flag5 = true
    boolValue3.Value = true
    f11()

    if v24 then
      v24:Stop()
      v24 = nil
    end

    if v26 then
      v26:Stop()
      v26 = nil
    end

    v26 = makeAnimation(18637218777, false)

    table.insert(list4, sound:Play(
      "Angel C- Angel Flames", humanoidRootPart14.Position + Vector3.new(0, 160, 0), nil, 0.65,
      1.5
    ))

    table.insert(
      list4, sound:Play("Angel C- Circle Hold", humanoidRootPart14.Position, nil, 0.7, 1)
    )

    task.wait(0.5)

    if flag5 and flag2 then
      v26 = makeAnimation(18637214138, true)

      table.insert(
        list4, sound:Play("Angel C- Arrow Fire", humanoidRootPart14.Position, nil, 0.8, 1)
      )
    end

    task.spawn(function()
      v19({
        Root = humanoidRootPart14,
        Holding = boolValue3,
        Victims = nil,
        Scale = 1,
      })
    end)
  end

  local function makeBoolValue()
    if not flag2 or not flag5 then
      return
    end

    flag5 = false
    boolValue3.Value = false
    local character10 = localPlayer.Character

    if not character10 then
      return
    end

    local humanoidRootPart15 = character10:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart15 then
      return
    end

    f11()

    if v26 then
      v26:Stop()
      v26 = nil
    end

    f7()
    local map2 = f6(humanoidRootPart15, 120)
    local atLeastOneVictim

    if #map2 > 0 then
      makeAnimation(v22.Execute, false)

      atLeastOneVictim = Instance.new("BoolValue")
      atLeastOneVictim.Name = "atLeastOneVictim"
      atLeastOneVictim.Value = true
      atLeastOneVictim.Parent = humanoidRootPart15

      task.delay(10, function()
        if atLeastOneVictim then
          atLeastOneVictim:Destroy()
        end
      end)

      sound:Play("Angel C-Release", humanoidRootPart15.Position, nil, 0.75, 1)
      sound:Play("Angel C- Time Stop", humanoidRootPart15.Position, nil, 0.7, 1.2)
      sound:Play("Angel C- Time Ball Break", humanoidRootPart15.Position, nil, 0.65, 1)

      task.delay(2.5, function()
        for _, value18 in pairs(map2) do
          local humanoidRootPart16 = value18[1]:FindFirstChild("HumanoidRootPart")

          if humanoidRootPart16 then
            sound:Play("Angel B- Enemy Chains", humanoidRootPart16.Position, nil, 1.1, 1)
          end
        end
      end)

      v19({
        Root = humanoidRootPart15,
        Holding = nil,
        Victims = map2,
        Scale = 1.5,
        Character = character10,
        player = localPlayer,
        HoldDuration = 3,
      })

      task.delay(0.5, function()
        if flag2 and not flag3 and not flag4 and not flag5 then
          f10()
        end
      end)
    else
      v26 = makeAnimation(18637218777, false)

      if v26 then
        v26.Stopped:Connect(function()
          if flag2 and not flag3 and not flag4 and not flag5 then
            f10()
          end
        end)
      end

      v19({
        Root = humanoidRootPart15,
        Holding = nil,
        Victims = nil,
        Scale = 1,
        Character = character10,
        player = localPlayer,
        HoldDuration = 0,
      })
    end
  end

  divineArt2.Activated:Connect(function()
    if flag2 then
      f12()
    end
  end)

  local connect

  divineArt2.Equipped:Connect(function()
    flag2 = true
    local character11 = localPlayer.Character

    if character11 then
      local humanoid8 = character11:FindFirstChild("Humanoid")

      if humanoid8 then
        animator6 = humanoid8:FindFirstChild("Animator") or Instance.new("Animator", humanoid8)
      end
    end

    f10()
    f8()
    local getMouse = localPlayer:GetMouse()

    if connect then
      connect:Disconnect()
    end

    connect = getMouse.Button1Down:Connect(function() f12() end)
  end)

  divineArt2.Unequipped:Connect(function()
    flag2 = false
    f11()

    if loadAnimation5 then
      loadAnimation5:Stop()
      loadAnimation5 = nil
    end

    if v24 then
      v24:Stop()
      v24 = nil
    end

    if v26 then
      v26:Stop()
      v26 = nil
    end

    f7()
    f8()
    flag = true

    if connect then
      connect:Disconnect()
      connect = nil
    end

    flag3 = false
    boolValue.Value = false
    flag4 = false
    boolValue2.Value = false
    flag5 = false
    boolValue3.Value = false
  end)

  userInputService.InputBegan:Connect(function(input3, p10)
    if userInputService:GetFocusedTextBox() then
      return
    end

    if not flag2 then
      return
    end

    if input3.KeyCode == Enum.KeyCode.Z then
      f13()
    end

    if input3.KeyCode == Enum.KeyCode.X then
      f15()
    end

    if input3.KeyCode == Enum.KeyCode.C then
      f17()
    end

    if input3.UserInputType == Enum.UserInputType.MouseButton1
      or input3.UserInputType == Enum.UserInputType.Touch then
      f12()
    end
  end)

  userInputService.InputEnded:Connect(function(input4, p11)
    if not flag2 then
      return
    end

    if input4.KeyCode == Enum.KeyCode.Z then
      f14()
    end

    if input4.KeyCode == Enum.KeyCode.X then
      f16()
    end

    if input4.KeyCode == Enum.KeyCode.C then
      makeBoolValue()
    end
  end)
end

function visualsM.GiveCelestialArt(p12)
  v4.new("<Color=Purple>Quantum Onyx: Gifted you Celestial Art<Color=/>"):Display()
  local sound2 = require(replicatedStorage:WaitForChild("Util")).Sound

  local function f18(humanoidRootPart17)
    local enemies3 = workspace:FindFirstChild("Enemies")

    if not enemies3 then
      return nil
    end

    local v27
    local huge2 = math.huge

    for _, value19 in pairs(enemies3:GetChildren()) do
      if value19:IsA("Model") and value19 ~= localPlayer.Character then
        local humanoidRootPart18 = value19:FindFirstChild("HumanoidRootPart")
        local humanoid9 = value19:FindFirstChildOfClass("Humanoid")

        if humanoidRootPart18 and humanoid9 and humanoid9.Health > 0 then
          local magnitude2 = (humanoidRootPart18.Position - humanoidRootPart17.Position).Magnitude

          if magnitude2 < huge2 and magnitude2 < 80 then
            huge2 = magnitude2
            v27 = humanoidRootPart18
          end
        end
      end
    end

    return v27
  end

  local function f19(humanoidRootPart19, p13)
    local list5 = {}
    local enemies4 = workspace:FindFirstChild("Enemies")

    if not enemies4 then
      return list5
    end

    for _, value20 in pairs(enemies4:GetChildren()) do
      if value20:IsA("Model") and value20 ~= localPlayer.Character then
        local humanoid10 = value20:FindFirstChildOfClass("Humanoid")
        local humanoidRootPart20 = value20:FindFirstChild("HumanoidRootPart")

        if humanoid10 and humanoid10.Health > 0 and humanoidRootPart20 then
          if (humanoidRootPart20.Position - humanoidRootPart19.Position).Magnitude < p13 then
            table.insert(list5, { value20, humanoidRootPart20.Position })
          end
        end
      end
    end

    return list5
  end

  local v28 = require(replicatedStorage.Effect.Container.Angel2.M1)
  local v29 = require(replicatedStorage.Effect.Container.Angel2.Z)
  local v30 = require(replicatedStorage.Effect.Container.Angel2.XCharge)
  local v31 = require(replicatedStorage.Effect.Container.Angel2.XCharChains)
  local v32 = require(replicatedStorage.Effect.Container.Angel2.XCameraChains)
  local v33 = require(replicatedStorage.Effect.Container.Angel2.C)
  local v34 = 0
  local flag6 = true
  local flag7 = false
  local v35 = { 18699539486, 18699541378, 18699542775, 18699545564 }

  local v36 = {
    Z = 18637207623,
    Charge = 18686496907,
    Execute = 18637209873,
    Grab = 18637217215,
  }

  local flag8 = false
  local boolValue4 = Instance.new("BoolValue")
  local flag9 = false
  local boolValue5 = Instance.new("BoolValue")
  local flag10 = false
  local boolValue6 = Instance.new("BoolValue")
  local list6 = {}

  local animation7 = Instance.new("Animation")
  animation7.AnimationId = "rbxassetid://102742789963001"

  local celestialArt = localPlayer.Backpack:FindFirstChild("Celestial Art")
    or localPlayer.Character and localPlayer.Character:FindFirstChild("Celestial Art")

  if celestialArt then
    celestialArt:Destroy()
  end

  local celestialArt2 = Instance.new("Tool")
  celestialArt2.Name = "Celestial Art"
  celestialArt2.RequiresHandle = false
  celestialArt2:SetAttribute("ItemId", 603)
  celestialArt2.ToolTip = "Melee"
  celestialArt2.TextureId = "rbxassetid://138845532669661"
  celestialArt2.Parent = localPlayer.Backpack

  local function f20()
    for _, value21 in pairs(list6) do
      if value21 then
        value21:Stop()
      end
    end

    list6 = {}
  end

  local v37

  local function f21()
    v34 = 0

    if v37 then
      task.cancel(v37)
      v37 = nil
    end
  end

  local function f22()
    if v37 then
      task.cancel(v37)
    end

    v37 = task.delay(1.5, function()
      v34 = 0
      v37 = nil
    end)
  end

  local animator9

  local function makeAnimator6()
    if not animator9 or not animator9.Parent then
      local character12 = localPlayer.Character
      local humanoid11 = character12 and character12:FindFirstChildOfClass("Humanoid")

      if humanoid11 then
        animator9 = humanoid11:FindFirstChild("Animator")
          or Instance.new("Animator", humanoid11)
      end
    end

    return animator9
  end

  local loadAnimation7

  local function makeAnimation2(p14, p15)
    local animator10 = makeAnimator6()

    if not animator10 then
      return nil
    end

    if loadAnimation7 then
      loadAnimation7:Stop()
    end

    local animation8 = Instance.new("Animation")
    animation8.AnimationId = "rbxassetid://" .. p14

    loadAnimation7 = animator10:LoadAnimation(animation8)
    loadAnimation7:Play()

    if p15 then
      loadAnimation7.Looped = true
    end

    return loadAnimation7
  end

  local loadAnimation8

  local function f23()
    local animator11 = makeAnimator6()

    if not animator11 then
      return
    end

    if loadAnimation8 then
      loadAnimation8:Stop()
    end

    loadAnimation8 = animator11:LoadAnimation(animation7)
    loadAnimation8:Play()
    loadAnimation8.Looped = true
  end

  local function f24()
    if loadAnimation8 then
      loadAnimation8:Stop()
      loadAnimation8 = nil
    end
  end

  local v38

  local function f25()
    if not flag7 or not flag6 then
      return
    end

    local character13 = localPlayer.Character

    if not character13 then
      return
    end

    local humanoidRootPart21 = character13:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart21 then
      return
    end

    if v37 then
      task.cancel(v37)
      v37 = nil
    end

    v34 = v34 + 1

    if v34 > 4 then
      v34 = 1
    end

    f24()
    flag6 = false

    if v38 then
      v38:Stop()
    end

    v38 = makeAnimation2(v35[v34], false)
    v28({ hrp = humanoidRootPart21, index = v34 })

    if v38 then
      v38.Stopped:Connect(function()
        v38 = nil
        flag6 = true

        if flag7 and not flag8 and not flag9 and not flag10 then
          f23()
        end

        f22()
      end)
    else
      flag6 = true

      if flag7 and not flag8 and not flag9 and not flag10 then
        f23()
      end

      f22()
    end
  end

  local function f26()
    if not flag7 or flag8 then
      return
    end

    local character14 = localPlayer.Character

    if not character14 then
      return
    end

    local humanoidRootPart22 = character14:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart22 then
      return
    end

    flag8 = true
    boolValue4.Value = true
    f24()

    if v38 then
      v38:Stop()
      v38 = nil
    end

    makeAnimation2(v36.Z, false)
    sound2:Play("Angel A- Angel Hold", humanoidRootPart22.Position, nil, 0.8, 1)

    task.spawn(function()
      while flag8 and flag7 do
        local character15 = localPlayer.Character

        if not character15 then
          break
        end

        local humanoidRootPart23 = character15:FindFirstChild("HumanoidRootPart")

        if not humanoidRootPart23 then
          break
        end

        v29({ Root = humanoidRootPart23, Holding = boolValue4 })
        task.wait()
      end
    end)

    task.spawn(function()
      task.wait(0.5)

      if flag8 and flag7 then
        makeAnimation2(v36.Charge, true)
        sound2:Play("AngelZChains", humanoidRootPart22.Position, nil, 0.7, 0.5)
      end
    end)
  end

  local function f27()
    if not flag7 or not flag8 then
      return
    end

    flag8 = false
    boolValue4.Value = false
    local character16 = localPlayer.Character

    if not character16 then
      return
    end

    local humanoidRootPart24 = character16:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart24 then
      return
    end

    local v39 = f18(humanoidRootPart24)
    f24()
    makeAnimation2(v36.Execute, false)

    sound2:Play("Angel A- Angel Release", humanoidRootPart24.Position, nil, 0.75, 1)
    sound2:Play("Angel A- Angel Release_2", humanoidRootPart24.Position, nil, 0.7, 1.2)

    task.delay(0.3, function()
      sound2:Play(
        "Angel A- Explosion", v39 and v39.Position or humanoidRootPart24.Position, nil, 0.8, 1
      )

      sound2:Play(
        "AngelZExplosion", v39 and v39.Position or humanoidRootPart24.Position, nil, 0.75, 1.1
      )
    end)

    task.delay(0.5, function()
      sound2:Play("AngelZDisappear2", humanoidRootPart24.Position, nil, 0.6, 1)
      sound2:Play("Angel A- Body Disappear", humanoidRootPart24.Position, nil, 0.65, 1)
      sound2:Play("Angel A- Body Disappear_2", humanoidRootPart24.Position, nil, 0.6, 1.1)
    end)

    v29({
      Root = humanoidRootPart24,
      CFrame = humanoidRootPart24.CFrame * CFrame.new(0, 0, -5),
      EnemyRoot = v39,
      Holding = nil,
      Hakai = true,
      ExplosionPos = v39 and v39.Position
        or humanoidRootPart24.Position + humanoidRootPart24.CFrame.LookVector * 10,
    })

    task.delay(0.3, function()
      if flag7 and not flag8 and not flag9 and not flag10 then
        makeAnimation2(v36.Grab, false)
      end
    end)

    task.delay(0.8, function()
      if flag7 and not flag8 and not flag9 and not flag10 then
        f23()
      end
    end)
  end

  local function f28()
    if not flag7 or flag9 then
      return
    end

    local character17 = localPlayer.Character

    if not character17 then
      return
    end

    if not character17:FindFirstChild("HumanoidRootPart") then
      return
    end

    flag9 = true
    boolValue5.Value = true
    f24()

    if v38 then
      v38:Stop()
      v38 = nil
    end

    makeAnimation2(18686500373, true)

    task.spawn(function()
      if v30 then
        v30({ Character = character17, Holding = boolValue5 })
      end
    end)
  end

  local function f29()
    if not flag7 or not flag9 then
      return
    end

    flag9 = false
    boolValue5.Value = false
    local character18 = localPlayer.Character

    if not character18 then
      return
    end

    local humanoidRootPart25 = character18:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart25 then
      return
    end

    f24()
    makeAnimation2(18686502223, false)
    sound2:Play("Angel B- Attack", humanoidRootPart25.Position, nil, 0.8, 1)

    task.delay(0.2, function()
      sound2:Play("Angel B- Explosion", humanoidRootPart25.Position, nil, 0.75, 1)
    end)

    task.delay(0.5, function()
      sound2:Play("Angel B- Enemy Chains", humanoidRootPart25.Position, nil, 0.7, 0.5)
    end)

    local map3 = f19(humanoidRootPart25, 120)

    if #map3 > 0 then
      for _, value22 in pairs(map3) do
        local humanoidRootPart26 = value22[1]:FindFirstChild("HumanoidRootPart")

        if humanoidRootPart26 then
          task.spawn(function()
            if v31 then
              v31({ hrp = humanoidRootPart26, lastsFor = 3 })
            end
          end)
        end
      end
    end

    if v31 then
      v31({ hrp = humanoidRootPart25, lastsFor = 2 })
    end

-- https://leakd.fr
    if v32 then
      v32({ hrp = humanoidRootPart25, lastsFor = 2 })
    end

    task.delay(0.5, function()
      if flag7 and not flag8 and not flag9 and not flag10 then
        f23()
      end
    end)
  end

  local v40

  local function f30()
    if not flag7 or flag10 then
      return
    end

    local character19 = localPlayer.Character

    if not character19 then
      return
    end

    local humanoidRootPart27 = character19:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart27 then
      return
    end

    f20()
    flag10 = true
    boolValue6.Value = true
    f24()

    if v38 then
      v38:Stop()
      v38 = nil
    end

    if v40 then
      v40:Stop()
      v40 = nil
    end

    v40 = makeAnimation2(18637218777, false)

    table.insert(list6, sound2:Play(
      "Angel C- Angel Flames", humanoidRootPart27.Position + Vector3.new(0, 160, 0), nil, 0.65,
      1.5
    ))

    table.insert(
      list6, sound2:Play("Angel C- Circle Hold", humanoidRootPart27.Position, nil, 0.7, 1)
    )

    task.wait(0.5)

    if flag10 and flag7 then
      v40 = makeAnimation2(18637214138, true)

      table.insert(
        list6, sound2:Play("Angel C- Arrow Fire", humanoidRootPart27.Position, nil, 0.8, 1)
      )
    end

    task.spawn(function()
      v33({
        Root = humanoidRootPart27,
        Holding = boolValue6,
        Victims = nil,
        Scale = 1,
      })
    end)
  end

  local function makeBoolValue2()
    if not flag7 or not flag10 then
      return
    end

    flag10 = false
    boolValue6.Value = false
    local character20 = localPlayer.Character

    if not character20 then
      return
    end

    local humanoidRootPart28 = character20:FindFirstChild("HumanoidRootPart")

    if not humanoidRootPart28 then
      return
    end

    f24()

    if v40 then
      v40:Stop()
      v40 = nil
    end

    f20()
    local map4 = f19(humanoidRootPart28, 120)
    local atLeastOneVictim2

    if #map4 > 0 then
      makeAnimation2(v36.Execute, false)

      atLeastOneVictim2 = Instance.new("BoolValue")
      atLeastOneVictim2.Name = "atLeastOneVictim"
      atLeastOneVictim2.Value = true
      atLeastOneVictim2.Parent = humanoidRootPart28

      task.delay(10, function()
        if atLeastOneVictim2 then
          atLeastOneVictim2:Destroy()
        end
      end)

      sound2:Play("Angel C-Release", humanoidRootPart28.Position, nil, 0.75, 1)
      sound2:Play("Angel C- Time Stop", humanoidRootPart28.Position, nil, 0.7, 1.2)
      sound2:Play("Angel C- Time Ball Break", humanoidRootPart28.Position, nil, 0.65, 1)

      task.delay(2.5, function()
        for _, value23 in pairs(map4) do
          local humanoidRootPart29 = value23[1]:FindFirstChild("HumanoidRootPart")

          if humanoidRootPart29 then
            sound2:Play("Angel B- Enemy Chains", humanoidRootPart29.Position, nil, 1.1, 1)
          end
        end
      end)

      v33({
        Root = humanoidRootPart28,
        Holding = nil,
        Victims = map4,
        Scale = 1.5,
        Character = character20,
        player = localPlayer,
        HoldDuration = 3,
      })

      task.delay(0.5, function()
        if flag7 and not flag8 and not flag9 and not flag10 then
          f23()
        end
      end)
    else
      v40 = makeAnimation2(18637218777, false)

      if v40 then
        v40.Stopped:Connect(function()
          if flag7 and not flag8 and not flag9 and not flag10 then
            f23()
          end
        end)
      end

      v33({
        Root = humanoidRootPart28,
        Holding = nil,
        Victims = nil,
        Scale = 1,
        Character = character20,
        player = localPlayer,
        HoldDuration = 0,
      })
    end
  end

  celestialArt2.Activated:Connect(function()
    if flag7 then
      f25()
    end
  end)

  local connect2

  celestialArt2.Equipped:Connect(function()
    flag7 = true
    local character21 = localPlayer.Character

    if character21 then
      local humanoid12 = character21:FindFirstChild("Humanoid")

      if humanoid12 then
        animator9 = humanoid12:FindFirstChild("Animator")
          or Instance.new("Animator", humanoid12)
      end
    end

    f23()
    f21()
    local getMouse2 = localPlayer:GetMouse()

    if connect2 then
      connect2:Disconnect()
    end

    connect2 = getMouse2.Button1Down:Connect(function() f25() end)
  end)

  celestialArt2.Unequipped:Connect(function()
    flag7 = false
    f24()

    if loadAnimation7 then
      loadAnimation7:Stop()
      loadAnimation7 = nil
    end

    if v38 then
      v38:Stop()
      v38 = nil
    end

    if v40 then
      v40:Stop()
      v40 = nil
    end

    f20()
    f21()
    flag6 = true

    if connect2 then
      connect2:Disconnect()
      connect2 = nil
    end

    flag8 = false
    boolValue4.Value = false
    flag9 = false
    boolValue5.Value = false
    flag10 = false
    boolValue6.Value = false
  end)

  userInputService.InputBegan:Connect(function(input5, p16)
    if userInputService:GetFocusedTextBox() then
      return
    end

    if not flag7 then
      return
    end

    if input5.KeyCode == Enum.KeyCode.Z then
      f26()
    end

    if input5.KeyCode == Enum.KeyCode.X then
      f28()
    end

    if input5.KeyCode == Enum.KeyCode.C then
      f30()
    end

    if input5.UserInputType == Enum.UserInputType.MouseButton1
      or input5.UserInputType == Enum.UserInputType.Touch then
      f25()
    end
  end)

  userInputService.InputEnded:Connect(function(input6, p17)
    if not flag7 then
      return
    end

    if input6.KeyCode == Enum.KeyCode.Z then
      f27()
    end

    if input6.KeyCode == Enum.KeyCode.X then
      f29()
    end

    if input6.KeyCode == Enum.KeyCode.C then
      makeBoolValue2()
    end
  end)
end

function visualsM.GiveFruitRain(p18)
  v4.new("<Color=Purple>Quantum Onyx: Rain Fruits<Color=/>"):Display()

  task.spawn(function()
    local character22 = localPlayer.Character or localPlayer.CharacterAdded:Wait()
    local humanoidRootPart30 = character22:WaitForChild("HumanoidRootPart")
    local humanoid13 = character22:WaitForChild("Humanoid")
    local backpack = localPlayer:WaitForChild("Backpack")
    local getMouse3 = localPlayer:GetMouse()
    local rbxassetid96375671161494 = f1("rbxassetid://96375671161494")

    if not rbxassetid96375671161494 or not rbxassetid96375671161494[1] then
      return
    end

    local fruits = rbxassetid96375671161494[1]:FindFirstChild("Fruits")
      or rbxassetid96375671161494[1]:GetChildren()[1]

    if not fruits then
      return
    end

    local map5 = {
      blade = "rbxassetid://108920269089389",
      blizzard = "rbxassetid://139287413349875",
      bomb = "rbxassetid://109936761585759",
      buddha = "rbxassetid://70468445918253",
      control = "rbxassetid://138452891864238",
      creation = "rbxassetid://90979963965915",
      dark = "rbxassetid://105850830226314",
      diamond = "rbxassetid://138621444139835",
      dough = "rbxassetid://137318286758185",
      east = "rbxassetid://82632092516701",
      west = "rbxassetid://90144652761537",
      flame = "rbxassetid://100529802309283",
      falcon = "rbxassetid://72037523265892",
      gas = "rbxassetid://116726287284658",
      ghost = "rbxassetid://103241343046901",
      gravity = "rbxassetid://82911190033272",
      ice = "rbxassetid://138150083610098",
      kitsune = "rbxassetid://123199021007709",
      light = "rbxassetid://98334300171176",
      Lighting = "rbxassetid://75076261351086",
      love = "rbxassetid://121800275906431",
      magma = "rbxassetid://110499104628953",
    }

    local map6 = {
      dark = { id = "rbxassetid://108944808701688", offset = Vector2.new(1, 457) },
      eagle = { id = "rbxassetid://108944808701688", offset = Vector2.new(457, 1) },
      diamond = { id = "rbxassetid://108944808701688", offset = Vector2.new(1, 609) },
      light = { id = "rbxassetid://108944808701688", offset = Vector2.new(609, 153) },
      rubber = { id = "rbxassetid://114306691107939", offset = Vector2.new(609, 1) },
      ghost = { id = "rbxassetid://108944808701688", offset = Vector2.new(153, 305) },
      magma = { id = "rbxassetid://108944808701688", offset = Vector2.new(305, 457) },
      quake = { id = "rbxassetid://108944808701688", offset = Vector2.new(609, 305) },
      buddha = { id = "rbxassetid://108944808701688", offset = Vector2.new(1, 153) },
      love = { id = "rbxassetid://108944808701688", offset = Vector2.new(305, 305) },
      creation = { id = "rbxassetid://108944808701688", offset = Vector2.new(1, 305) },
      spider = { id = "rbxassetid://108944808701688", offset = Vector2.new(457, 457) },
      sound = { id = "rbxassetid://108944808701688", offset = Vector2.new(761, 305) },
      phoenix = { id = "rbxassetid://114306691107939", offset = Vector2.new(457, 457) },
      lightning = { id = "rbxassetid://108944808701688", offset = Vector2.new(761, 153) },
      pain = { id = "rbxassetid://108944808701688", offset = Vector2.new(305, 761) },
      mammoth = { id = "rbxassetid://108944808701688", offset = Vector2.new(305, 609) },
      blizzard = { id = "rbxassetid://114306691107939", offset = Vector2.new(1, 457) },
      gravity = { id = "rbxassetid://108944808701688", offset = Vector2.new(153, 457) },
      trex = { id = "rbxassetid://108944808701688", offset = Vector2.new(609, 609) },
      shadow = { id = "rbxassetid://114306691107939", offset = Vector2.new(609, 305) },
      dough = { id = "rbxassetid://108944808701688", offset = Vector2.new(1, 761) },
      venom = { id = "rbxassetid://108944808701688", offset = Vector2.new(609, 761) },
      gas = { id = "rbxassetid://108944808701688", offset = Vector2.new(153, 153) },
      spirit = { id = "rbxassetid://108944808701688", offset = Vector2.new(609, 457) },
      control = { id = "rbxassetid://114306691107939", offset = Vector2.new(1, 761) },
      east = { id = "rbxassetid://108944808701688", offset = Vector2.new(153, 1) },
      west = { id = "rbxassetid://108944808701688", offset = Vector2.new(305, 1) },
      yeti = { id = "rbxassetid://108944808701688", offset = Vector2.new(761, 609) },
      kitsune = { id = "rbxassetid://108944808701688", offset = Vector2.new(305, 153) },
    }

    local v41 = {}

    local function f31(child, p19)
      for _, value24 in ipairs(child:GetDescendants()) do
        if value24:IsA("BasePart") then
          value24.CanCollide = not p19
        end
      end
    end

    local function f32(child2)
      local handle = child2:FindFirstChild("Handle")
        or child2:FindFirstChildWhichIsA("BasePart")

      if not handle then
        return
      end

      if v41[child2] then
        v41[child2]:Disconnect()
        v41[child2] = nil
      end

      local flag11 = false

      v41[child2] = handle.Touched:Connect(function(part)
        if flag11 then
          return
        end

        if not part:IsDescendantOf(character22) then
          return
        end

        flag11 = true
        local lower = child2.Name:lower()
        local toolIcon

        for key2, value25 in pairs(map5) do
          if string.find(lower, key2) then
            toolIcon = child2:FindFirstChild("ToolIcon")

            if toolIcon and toolIcon:IsA("ImageLabel") then
              pcall(function() toolIcon.Image = value25 end)
            end

            break
          end
        end

        child2.Parent = backpack
        f31(child2, true)
        task.wait()
        humanoid13:EquipTool(child2)
        task.wait(1)
        flag11 = false
      end)
    end

    local function f33(name2)
      return "<" .. name2:gsub("%s*[Ff]ruit%s*$", ""):match("^%s*(.-)%s*$") .. ">"
    end

    local function f34()
      for _, value26 in ipairs(backpack:GetChildren()) do
        if value26:IsA("Tool") and value26.ToolTip == "Blox Fruit" then
          return value26
        end
      end

      for _, value27 in ipairs(character22:GetChildren()) do
        if value27:IsA("Tool") and value27.ToolTip == "Blox Fruit" then
          return value27
        end
      end
    end

    local function makeAnimation3()
      local animation9 = Instance.new("Animation")
      animation9.AnimationId = "rbxassetid://10851812420"

      local loadAnimation9 = humanoid13:LoadAnimation(animation9)
      loadAnimation9:AdjustSpeed(2)
      loadAnimation9:Play()

      local flag12 = false
      loadAnimation9.Stopped:Connect(function() flag12 = true end)

      while not flag12 do
        task.wait()
      end

      loadAnimation9:Destroy()
      animation9:Destroy()
    end

    local function f35(instance, name3)
      local lower2 = name3:lower()
      local toolIcon2

      for key3, value28 in pairs(map6) do
        if string.find(lower2, key3, 1, true) then
          toolIcon2 = instance:FindFirstChild("ToolIcon")

          if toolIcon2 and toolIcon2:IsA("ImageLabel") then
            pcall(function()
              toolIcon2.Image = value28.id
              toolIcon2.ImageRectOffset = value28.offset
              toolIcon2.ImageRectSize = Vector2.new(150, 150)
            end)
          end

          break
        end
      end
    end

    local getChildren = fruits.GetChildren

    local function f36(tool)
      local v42 = require(replicatedStorage.DialogueController)
      local character23 = localPlayer.Character
      local humanoid14 = character23 and character23:FindFirstChild("Humanoid")

      v42:Start({
        Title = "Blox Fruit",
        Get = function()
          return {
            Text = { "What do you wish to do with this Blox Fruit?" },
            Option1 = {
              Label = "Eat",
              JumpTo = function()
                if v41[tool] then
                  v41[tool]:Disconnect()
                  v41[tool] = nil
                end

                local name4 = tool.Name
                local v43 = f34()

                task.spawn(function()
                  if v43 then
                    makeAnimation3()
                    tool:Destroy()
                    local v44 = f33(name4)
                    v4.new("<Color=Green>Blox Fruit " .. v44 .. " activated.<Color=/>"):Display()
                    task.wait(0.5)
                    f35(v43, name4)
                  else
                    makeAnimation3()
                    task.wait(0.5)
                    tool:Destroy()
                    local v45 = f33(name4)
                    v4.new("<Color=Green>Blox Fruit " .. v45 .. " activated. <Color=/>"):Display()
                  end
                end)

                return { Text = { "[Eating Blox Fruit...]" } }
              end,
            },
            Option2 = {
              Label = "Drop",
              JumpTo = function()
                f31(tool, false)

                if humanoid14 then
                  humanoid14:UnequipTools()
                end

                task.wait()

                if character22 then
                  local humanoidRootPart31 = character22:FindFirstChild("HumanoidRootPart")

                  if humanoidRootPart31 then
                    tool.Parent = workspace
                    local v46 = humanoidRootPart31.Position + Vector3.new(0, 3, 0)

                    if tool:IsA("Model") then
                      if tool.PrimaryPart then
                        tool:SetPrimaryPartCFrame(CFrame.new(v46))
                      end
                    elseif tool:IsA("Tool") then
                      local handle2 = tool:FindFirstChild("Handle")

                      if handle2 then
                        handle2.CFrame = CFrame.new(v46)
                      end
                    end

                    f32(tool)
                  end
                end

                return { Text = { "[Blox Fruit dropped.]" } }
              end,
            },
            Option3 = {
              Label = "Store",
              JumpTo = function()
                f31(tool, false)

                if humanoid14 then
                  humanoid14:UnequipTools()
                end

                task.wait()
                local backpack2 = localPlayer:FindFirstChild("Backpack")

                if backpack2 then
                  tool.Parent = backpack2
                  f31(tool, true)
                end

                return { Text = { "[Blox Fruit stored.]" } }
              end,
            },
          }
        end,
      })
    end

    getMouse3.Button1Down:Connect(function()
      local target = getMouse3.Target

      if target and target:IsA("GuiObject") then
        return
      end

      local tool2 = character22:FindFirstChildOfClass("Tool")

      if tool2 and collectionService:HasTag(tool2, "VisualFruit") then
        f36(tool2)
      end
    end)

    for _, value29 in ipairs(getChildren(fruits)) do
      for _, value30 in ipairs(value29:GetDescendants()) do
        if value30:IsA("BasePart") then
          value30.CanCollide = true
          value30.CanTouch = true
        end
      end

      collectionService:AddTag(value29, "VisualFruit")

      value29:SetAttribute("ItemId", 20)
      value29.ToolTip = "Blox Fruit"
      value29.Parent = workspace

      value29:PivotTo(CFrame.new(humanoidRootPart30.Position
        + Vector3.new(math.random(-50, 50), 10, math.random(-50, 50))))

      f32(value29)
    end

    game.DescendantRemoving:Connect(function(descendant)
      if v41[descendant] then
        v41[descendant]:Disconnect()
        v41[descendant] = nil
      end
    end)

    character22.ChildAdded:Connect(function(child3)
      if child3:IsA("Tool") and collectionService:HasTag(child3, "VisualFruit") then
        f31(child3, true)
      end
    end)

    character22.ChildRemoved:Connect(function(child4)
      if child4:IsA("Tool") and collectionService:HasTag(child4, "VisualFruit") then
        if child4.Parent == backpack then
          f31(child4, true)
        else
          f31(child4, false)

          if child4.Parent == workspace then
            f32(child4)
          end
        end
      end
    end)

    backpack.ChildAdded:Connect(function(child5)
      if child5:IsA("Tool") and collectionService:HasTag(child5, "VisualFruit") then
        f31(child5, true)
      end
    end)

    backpack.ChildRemoved:Connect(function(child6)
      if child6:IsA("Tool") and collectionService:HasTag(child6, "VisualFruit") then
        if child6.Parent == workspace then
          f31(child6, false)
          f32(child6)
        elseif child6.Parent ~= character22 then
          f31(child6, false)

          if child6.Parent == workspace then
            f32(child6)
          end
        end
      end
    end)
  end)
end

function visualsM.GiveAllKamuis(p20)
  v4.new("<Color=Purple>Quantum Onyx: Gifted you All Kamui<Color=/>"):Display()

  local function f37()
    for _, value31 in ipairs({
      "RipFamilyHideout", "Dimension", "Arena", "Pakistan Dimension", "RedLegionHideout",
    }) do
      local findFirstChild9 = workspace:FindFirstChild(value31)

      if findFirstChild9 then
        findFirstChild9:Destroy()
      end
    end
  end

  local function makePart()
    local vfxkamui = Instance.new("Part")
    vfxkamui.Name = "vfxkamui"
    vfxkamui.Transparency = 1
    vfxkamui.Size = Vector3.new(1, 1, 1)
    vfxkamui.Anchored = true
    vfxkamui.CanCollide = false
    vfxkamui.Parent = workspace

    local function makeParticleEmitter(name5, map7)
      local particleEmitter = Instance.new("ParticleEmitter")
      particleEmitter.Name = name5

      for key4, value32 in pairs(map7) do
        particleEmitter[key4] = value32
      end

      particleEmitter.Parent = vfxkamui
    end

    makeParticleEmitter("Hole", {
      Speed = NumberRange.new(0, 0),
      Rotation = NumberRange.new(-360, 360),
      Color = ColorSequence.new(Color3.new(0.509804, 0, 0.564706)),
      Texture = "rbxassetid://1244829143",
      Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(1, 1),
      }),
      ZOffset = 1,
      Size = NumberSequence.new(4.6875, 0),
      Lifetime = NumberRange.new(0.4, 0.4),
      Rate = 60,
      RotSpeed = NumberRange.new(30, 30),
    })

    makeParticleEmitter("Particle1", {
      Speed = NumberRange.new(10, 10),
      Color = ColorSequence.new(Color3.new(0.388235, 0, 0.584314)),
      LightInfluence = 1,
      Texture = "rbxassetid://867619398",
      Size = NumberSequence.new(0, 0.1875),
      Lifetime = NumberRange.new(0.25, 1),
      Rate = 100,
      SpreadAngle = Vector2.new(180, -180),
      VelocitySpread = 180,
    })

    makeParticleEmitter("Particle2", {
      Speed = NumberRange.new(10, 10),
      Color = ColorSequence.new(Color3.new(0.266667, 0, 0.407843)),
      LightInfluence = 1,
      Texture = "rbxassetid://867619398",
      Size = NumberSequence.new(0, 0.3),
      Lifetime = NumberRange.new(0.25, 1),
      Rate = 100,
      SpreadAngle = Vector2.new(170, -170),
      VelocitySpread = 170,
    })

    Instance.new("PointLight").Parent = vfxkamui
    return vfxkamui
  end

  local function f38(instance2)
    if instance2 then
      for _, value33 in ipairs(instance2:GetChildren()) do
        if value33:IsA("ParticleEmitter") then
          value33.Enabled = false
        end
      end

      task.delay(1.5, function()
        if instance2 and instance2.Parent then
          instance2:Destroy()
        end
      end)
    end
  end

  local function makeSound()
    local sound3 = Instance.new("Sound")
    sound3.SoundId = "rbxassetid://95959796644775"
    sound3.Volume = 10
    sound3.Parent = workspace
    sound3:Play()
    sound3.Ended:Connect(function() sound3:Destroy() end)
  end

  local function f39(p21)
    for _, value34 in pairs(lighting:GetChildren()) do
      if value34:IsA("ColorCorrectionEffect") or value34:IsA("BlurEffect")
        or value34:IsA("BloomEffect") then
        value34:Destroy()
      end
    end

    if p21 then
      table.clear(p21)
    end
  end

  local function makeColorCorrectionEffect(list7)
    f39(list7)

    local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
    colorCorrectionEffect.Parent = lighting
    colorCorrectionEffect.TintColor = Color3.fromRGB(255, 80, 80)
    colorCorrectionEffect.Brightness = 0.3
    colorCorrectionEffect.Contrast = 0.5
    colorCorrectionEffect.Saturation = 1

    table.insert(list7, colorCorrectionEffect)

    local blurEffect = Instance.new("BlurEffect")
    blurEffect.Parent = lighting
    blurEffect.Size = 10

    table.insert(list7, blurEffect)

    local bloomEffect = Instance.new("BloomEffect")
    bloomEffect.Parent = lighting
    bloomEffect.Intensity = 1
    bloomEffect.Size = 24
    bloomEffect.Threshold = 0

    table.insert(list7, bloomEffect)
  end

  local function makePart2(instance3, p22, p23, p24, p25)
    local getExtentsSize = instance3:GetExtentsSize()
    local getModelCFrame = instance3:GetModelCFrame()
    local v47 = getExtentsSize / 2
    local flag13 = false
    local flag14 = false

    local function f40()
      local character24 = localPlayer.Character
      local humanoidRootPart32 = character24 and character24:FindFirstChild("HumanoidRootPart")

      if not humanoidRootPart32 then
        return false
      end

      for _, value35 in ipairs(instance3:GetDescendants()) do
        if value35.Name:find("Hitbox") and value35:IsA("BasePart") then
          local pointToObjectSpace = value35.CFrame:PointToObjectSpace(humanoidRootPart32.Position)
          local v48 = value35.Size / 2

          if math.abs(pointToObjectSpace.X) < v48.X and math.abs(pointToObjectSpace.Y) < v48.Y
            and math.abs(pointToObjectSpace.Z) < v48.Z then
            return true
          end
        end
      end

      return false
    end

    local function makePart3(name6, getModelCFrame2, size)
      local part2 = Instance.new("Part")
      part2.Name = name6
      part2.Size = size
      part2.CFrame = getModelCFrame2
      part2.Anchored = true
      part2.CanCollide = false
      part2.Transparency = 1
      part2.Parent = instance3

      part2.Touched:Connect(function(part3)
        local character25 = localPlayer.Character

        if not character25 then
          return
        end

        if part3 ~= character25:FindFirstChild("HumanoidRootPart") then
          return
        end

        if flag13 or flag14 then
          return
        end

        flag14 = true
        flag13 = true

        if p24 then
          p24()
        end

        task.delay(0.5, function() flag14 = false end)
      end)

      part2.TouchEnded:Connect(function(part4)
        local character26 = localPlayer.Character

        if not character26 then
          return
        end

        if part4 ~= character26:FindFirstChild("HumanoidRootPart") then
          return
        end

        if not flag13 or flag14 then
          return
        end

        task.wait(0.15)

        if not f40() and flag13 then
          flag14 = true
          flag13 = false

          if p25 then
            p25()
          end

          task.delay(0.5, function() flag14 = false end)
        end
      end)
    end

    makePart3("HitboxCenter", getModelCFrame, getExtentsSize)

    makePart3(
      "HitboxTop", getModelCFrame * CFrame.new(0, v47.Y, 0),
      Vector3.new(getExtentsSize.X, getExtentsSize.Y / 2, getExtentsSize.Z)
    )

    makePart3(
      "HitboxBottom", getModelCFrame * CFrame.new(0, -v47.Y, 0),
      Vector3.new(getExtentsSize.X, getExtentsSize.Y / 2, getExtentsSize.Z)
    )

    makePart3(
      "HitboxLeft", getModelCFrame * CFrame.new(-v47.X, 0, 0),
      Vector3.new(getExtentsSize.X / 2, getExtentsSize.Y, getExtentsSize.Z)
    )

    makePart3(
      "HitboxRight", getModelCFrame * CFrame.new(v47.X, 0, 0),
      Vector3.new(getExtentsSize.X / 2, getExtentsSize.Y, getExtentsSize.Z)
    )

    makePart3(
      "HitboxFront", getModelCFrame * CFrame.new(0, 0, -v47.Z),
      Vector3.new(getExtentsSize.X, getExtentsSize.Y, getExtentsSize.Z / 2)
    )

    makePart3(
      "HitboxBack", getModelCFrame * CFrame.new(0, 0, v47.Z),
      Vector3.new(getExtentsSize.X, getExtentsSize.Y, getExtentsSize.Z / 2)
    )
  end

  local function f41(message, fn)
    local v49, message2 = f1("rbxassetid://" .. tostring(message))

    if v49 and v49[1] then
      fn(v49[1])
    else
      warn("[Visuals] Failed to load Kamui model asset:", message, message2)
    end
  end

  local v50 = {
    ["rip kamui"] = 1191,
    ["arena kamui"] = 1235,
    ["heaven kamui"] = 1236,
    ["pakistan kamui"] = 1173,
    kamui = 1173,
  }

  local function makeTool(p26, p27, fn2)
    local tool3 = Instance.new("Tool")
    tool3.Name = p26

    local lower3 = p26.lower

    tool3.RequiresHandle = false
    tool3:SetAttribute("ItemId", v50[lower3(p26)] or 1173)
    tool3.ToolTip = "Tool"
    tool3.Parent = localPlayer.Backpack

    local flag15 = false

    tool3.Equipped:Connect(function() flag15 = true end)
    tool3.Unequipped:Connect(function() flag15 = false end)

    tool3.Activated:Connect(function()
      if flag15 then
        fn2()
      end
    end)

    localPlayer.Chatted:Connect(function(message3)
      if message3:lower() == p27 then
        fn2()
      end
    end)

    return tool3
  end

  local function makeImageLabel(p28)
    if p28.isActive then
      return
    end

    p28.isActive = true
    local character27 = localPlayer.Character or localPlayer.CharacterAdded:Wait()
    local humanoidRootPart33 = character27:WaitForChild("HumanoidRootPart")

    p28.character = character27
    p28.hrp = humanoidRootPart33

    local humanoid15 = character27:FindFirstChild("Humanoid")

    if humanoid15 then
      humanoid15.WalkSpeed = 0
      humanoid15.JumpPower = 0
      humanoid15.PlatformStand = true
    end

    local v51 = humanoidRootPart33.Position + Vector3.new(0, 2, 0)
    humanoidRootPart33.CFrame = CFrame.new(v51)
    local part5 = makePart()
    p28.vfxPart = part5
    local v52 = v51
    local v53 = 0
    local v54 = 200

    local connect3

    connect3 = runService.Heartbeat:Connect(function()
      if humanoidRootPart33 and humanoidRootPart33.Parent and v52 then
        humanoidRootPart33.CFrame = CFrame.new(v52) * CFrame.Angles(0, 0, math.rad(v53))

        if part5 and part5.Parent then
          part5.CFrame = humanoidRootPart33.CFrame
        end
      end
    end)

    local flag16 = true

    task.spawn(function()
      while flag16 and character27 and character27.Parent do
        for _, value36 in ipairs(character27:GetDescendants()) do
          if value36:IsA("BasePart") then
            value36.CanCollide = false
          end
        end

        task.wait(0.1)
      end
    end)

    local rotation = 0

    local connect4 = runService.Heartbeat:Connect(function(delta)
      v53 = v53 + v54 * delta
      rotation = rotation + v54 * delta

      if p28.guiImage then
        p28.guiImage.Rotation = rotation
      end
    end)

    task.delay(0.5, function() v54 = 400 end)
    local v55 = {}
    makeColorCorrectionEffect(v55)
    makeSound()

    if p28.gui then
      p28.gui:Destroy()
    end

    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = p28.guiName
    screenGui.ResetOnSpawn = false
    screenGui.Parent = localPlayer:WaitForChild("PlayerGui")

    local imageLabel = Instance.new("ImageLabel")
    imageLabel.BackgroundTransparency = 1
    imageLabel.Parent = screenGui
    imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    imageLabel.Position = UDim2.new(0.5, 0, 0.45, 0)
    imageLabel.Size = UDim2.new(0, 250, 0, 250)
    imageLabel.Image = p28.imageId

    local udim = UDim2.new(0, 350, 0, 350)

    tweenService:Create(imageLabel, TweenInfo.new(
      0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out
    ), { Size = udim }):Play()

    p28.gui = screenGui
    p28.guiImage = imageLabel

    task.wait(1)

    p28.loadModelAndTeleport(humanoidRootPart33, character27, function(p29)
      v52 = p29
      flag16 = false
      task.wait(0.15)

      if character27 and character27.Parent then
        for _, value37 in ipairs(character27:GetDescendants()) do
          if value37:IsA("BasePart") then
            value37.CanCollide = true
          end
        end
      end
    end)

    task.wait(0.5)

    if p28.guiImage then
      local udim2 = UDim2.new(0, 250, 0, 250)
      local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

      local create = tweenService:Create(p28.guiImage, tweenInfo, {
        Size = udim2,
        ImageTransparency = 1,
      })

      create:Play()
      create.Completed:Wait()
    end

    f39(v55)
    task.wait(1)

    if connect4 then
      connect4:Disconnect()
    end

    local v56 = math.round(v53 / 360) * 360

    local connect5

    connect5 = runService.Heartbeat:Connect(function(delta2)
      local v57 = v56 - v53

      if math.abs(v57) < 1 then
        v53 = v56
        connect5:Disconnect()

        if connect3 then
          connect3:Disconnect()
          connect3 = nil
        end

        if humanoidRootPart33 and humanoidRootPart33.Parent then
          humanoidRootPart33.CFrame = CFrame.new(v52)
        end

        f38(part5)

        if humanoid15 then
          humanoid15.WalkSpeed = 16
          humanoid15.JumpPower = 50
          humanoid15.PlatformStand = false
        end

        p28.isActive = false
      else
        v53 = v53 + math.sign(v57) * math.min(v54 * delta2, math.abs(v57))

        if humanoidRootPart33 and humanoidRootPart33.Parent then
          humanoidRootPart33.CFrame = CFrame.new(v52) * CFrame.Angles(0, 0, math.rad(v53))

          if part5 and part5.Parent then
            part5.CFrame = humanoidRootPart33.CFrame
          end
        end
      end
    end)
  end

  local function f42()
    local v58 = {
      isActive = false,
      gui = nil,
      guiImage = nil,
      guiName = "RipKamui",
      imageId = "rbxassetid://123270704863428",
    }

    function v58.loadModelAndTeleport(p30, _, fn3)
      f37()

      f41(125770498258420, function(instance4)
        instance4.Parent = workspace
        local findFirstChild10 = instance4:FindFirstChild("Spawnpos", true)

        if findFirstChild10 then
          local position2 = findFirstChild10.Position
          local position3 = instance4:GetModelCFrame().Position
          local vector = Vector3.new(p30.Position.X, p30.Position.Y + 99999, p30.Position.Z)
          instance4:PivotTo(CFrame.new(vector + (position3 - position2)))

          for i = 1, 3 do
            p30.CFrame = CFrame.new(findFirstChild10.Position)
            task.wait(0.05)
          end

          fn3(findFirstChild10.Position)
          makePart2(instance4, "<Rip_Family Hideout>", "<Sea>", nil, nil)
        end
      end)
    end

    makeTool("rip kamui", "kamui2", function() makeImageLabel(v58) end)
  end

  local function f43()
    local v59 = {
      isActive = false,
      gui = nil,
      guiImage = nil,
      guiName = "ArenaKamui",
      imageId = "rbxassetid://123270704863428",
    }

    function v59.loadModelAndTeleport(p31, _, fn4)
      f37()

      f41(95297968392131, function(instance5)
        if not instance5 then
          return
        end

        instance5.Parent = workspace
        local findFirstChild11 = instance5:FindFirstChild("Spawn", true)

        if not findFirstChild11 then
          return
        end

        local toObjectSpace3 = instance5:GetModelCFrame():ToObjectSpace(findFirstChild11.CFrame)

        instance5:PivotTo(CFrame.new(p31.Position.X, p31.Position.Y + 99999, p31.Position.Z)
          * toObjectSpace3:Inverse())

        for j = 1, 3 do
          p31.CFrame = CFrame.new(findFirstChild11.Position)
          task.wait(0.05)
        end

        fn4(findFirstChild11.Position)
        makePart2(instance5, "<Rip_Family x Red_Legion Arena>", "<Sea>", nil, nil)
      end)
    end

    makeTool("arena kamui", "kamui4", function() makeImageLabel(v59) end)
  end

  local function f44()
    local v60 = {
      isActive = false,
      gui = nil,
      guiImage = nil,
      guiName = "HeavenKamui",
      imageId = "rbxassetid://123270704863428",
    }

    function v60.loadModelAndTeleport(p32, _, fn5)
      f37()

      f41(83204770964519, function(instance6)
        instance6.Parent = workspace
        local findFirstChild12 = instance6:FindFirstChild("Spawn", true)

        if findFirstChild12 then
          local toObjectSpace4 = instance6:GetModelCFrame():ToObjectSpace(findFirstChild12.CFrame)

          instance6:PivotTo(CFrame.new(p32.Position.X, p32.Position.Y + 99999, p32.Position.Z)
            * toObjectSpace4:Inverse())

          for k = 1, 3 do
            p32.CFrame = CFrame.new(findFirstChild12.Position)
            task.wait(0.05)
          end

          fn5(findFirstChild12.Position)
          makePart2(instance6, "<Red_Legion Hideout>", "<Sea>", nil, nil)
        end
      end)
    end

    makeTool("heaven kamui", "kamui3", function() makeImageLabel(v60) end)
  end

  local function f45()
    local v61 = {
      isActive = false,
      gui = nil,
      guiImage = nil,
      guiName = "PakistanKamui",
      imageId = "rbxassetid://123270704863428",
    }

    function v61.loadModelAndTeleport(p33, _, fn6)
      f37()

      f41(87737109817581, function(instance7)
        instance7.Parent = workspace
        local findFirstChild13 = instance7:FindFirstChild("Spawn", true)

        if findFirstChild13 then
          local position4 = findFirstChild13.Position
          local position5 = instance7:GetModelCFrame().Position
          local vector2 = Vector3.new(p33.Position.X, p33.Position.Y + 99999, p33.Position.Z)
          instance7:PivotTo(CFrame.new(vector2 + (position5 - position4)))

          for m = 1, 3 do
            p33.CFrame = CFrame.new(findFirstChild13.Position)
            task.wait(0.05)
          end

          fn6(findFirstChild13.Position)
          makePart2(instance7, "<Pakistan Dimension>", "<Sea>", nil, nil)
        end
      end)
    end

    makeTool("pakistan kamui", "kamui5", function() makeImageLabel(v61) end)
  end

  local function f46()
    local v62 = {
      isActive = false,
      gui = nil,
      guiImage = nil,
      guiName = "PocketKamui",
      imageId = "rbxassetid://94044166423780",
    }

    function v62.loadModelAndTeleport(p34, _, fn7)
      f37()

      f41(126471018068720, function(instance8)
        instance8.Parent = workspace
        local findFirstChild14 = instance8:FindFirstChild("Spawnpos", true)

        if findFirstChild14 then
          local position6 = findFirstChild14.Position
          local position7 = instance8:GetModelCFrame().Position
          local vector3 = Vector3.new(p34.Position.X, p34.Position.Y + 99999, p34.Position.Z)
          instance8:PivotTo(CFrame.new(vector3 + (position7 - position6)))

          for n = 1, 3 do
            p34.CFrame = CFrame.new(findFirstChild14.Position)
            task.wait(0.05)
          end

          fn7(findFirstChild14.Position)
          makePart2(instance8, "<Pocket Dimension>", "<Sea>", nil, nil)
        end
      end)
    end

    makeTool("kamui", "kamui", function() makeImageLabel(v62) end)
  end

  local list8 = { "pakistan kamui", "arena kamui", "heaven kamui", "rip kamui", "kamui" }

  local function f47(instance9)
    for _, value38 in ipairs(instance9:GetChildren()) do
      if value38:IsA("Tool") then
        for _, value39 in ipairs(list8) do
          if value38.Name:lower() == value39 then
            value38:Destroy()
            break
          end
        end
      end
    end
  end

  f47(localPlayer.Backpack)

  local character28 = localPlayer.Character

  if character28 then
    f47(character28)
  end

  f42()
  f43()
  f44()
  f45()
  f46()
end

function visualsM.GiveTensei(p35)
  v4.new("<Color=Purple>Quantum Onyx: Gifted you Tensei<Color=/>"):Display()
  local part6 = replicatedStorage.Effect.Container.tensei.orb.Part

  if not part6:FindFirstChild("sfx") then
    local sfx = Instance.new("Sound")
    sfx.Name = "sfx"
    sfx.SoundId = "rbxassetid://3848081992"
    sfx.Parent = part6
  end

  local v63 = require(replicatedStorage.Effect.Container.tensei)

  local tensei = Instance.new("Tool")
  tensei.Name = "tensei"
  tensei.RequiresHandle = false
  tensei.CanBeDropped = false
  tensei:SetAttribute("ItemId", 1183)
  tensei.ToolTip = "Tool"
  tensei.Parent = localPlayer.Backpack

  local getMouse4 = localPlayer:GetMouse()
  local flag17 = false

  tensei.Equipped:Connect(function() flag17 = true end)
  tensei.Unequipped:Connect(function() flag17 = false end)

  tensei.Activated:Connect(function()
    if not flag17 then
      return
    end

    local character29 = localPlayer.Character or localPlayer.CharacterAdded:Wait()
    local humanoidRootPart34 = character29:WaitForChild("HumanoidRootPart")

    local position8 = getMouse4.Hit and getMouse4.Hit.Position
      or humanoidRootPart34.Position + humanoidRootPart34.CFrame.LookVector * 50

    if (position8 - humanoidRootPart34.Position).Magnitude > 450 then
      return
    end

    local vector4 = Vector3.new(0, 115, 0)
    local targetCF = CFrame.new(position8 + vector4) * CFrame.Angles(math.rad(-90), 0, 0)

    v63({
      char = character29,
      target = getMouse4.Target or workspace.Terrain,
      max = 20,
      targetCF = targetCF,
    })
  end)
end

function visualsM.GiveBlackBlast(p36)
  v4.new("<Color=Purple>Quantum Onyx: Gifted you Black Blast<Color=/>"):Display()
  local v64 = require(replicatedStorage.Effect.Container.Yoru2.SlashV3)
  local v65 = require(replicatedStorage.Effect.Container.Yoru2.InitialSlash)
  local flag18 = false
  local flag19 = false
  local flag20 = false

  local function getHumanoidRootPart()
    local character30 = localPlayer.Character
    return character30 and character30:FindFirstChild("HumanoidRootPart")
  end

  local function getLookVector(lookVector2, p37)
    return (CFrame.new(Vector3.zero, lookVector2) * CFrame.Angles(0, math.rad(p37), 0)).LookVector
  end

  local function f48()
    if not flag19 or flag18 then
      return
    end

    if flag20 then
      flag20 = false
      return
    end

    local humanoidRootPart35 = getHumanoidRootPart()

    if not humanoidRootPart35 then
      return
    end

    flag18 = true
    local position9 = humanoidRootPart35.Position
    local lookVector3 = humanoidRootPart35.CFrame.LookVector
    local getServerTimeNow2 = workspace:GetServerTimeNow()
    local list9 = { lookVector3 }

    for i6 = 1, 5 do
      table.insert(list9, getLookVector(lookVector3, 10 * i6))
      table.insert(list9, getLookVector(lookVector3, -10 * i6))
    end

    for _, value40 in ipairs(list9) do
      task.spawn(function()
        v65({
          player = localPlayer,
          hrp = humanoidRootPart35,
          origin = position9,
          fireDir = value40,
          Stage = 3,
        })

        v64({
          player = localPlayer,
          hrp = humanoidRootPart35,
          origin = position9,
          fireDir = value40,
          targetPos = position9 + value40 * 800,
          fliesFor = 3.5,
          ClockTime = getServerTimeNow2,
          specialActivated = false,
        })
      end)
    end

    task.wait(0.5)
    flag18 = false
  end

  userInputService.InputBegan:Connect(function(input7, p38)
    if userInputService:GetFocusedTextBox() then
      return
    end

    if not flag19 then
      return
    end

    if input7.UserInputType == Enum.UserInputType.Touch
      or input7.UserInputType == Enum.UserInputType.MouseButton1 then
      f48()
    end
  end)

  userInputService.TouchTap:Connect(function(p39, p40)
    if userInputService:GetFocusedTextBox() then
      return
    end

    if not flag19 then
      return
    end

    f48()
  end)

  local blackBlast = Instance.new("Tool")
  blackBlast.Name = "Black Blast"
  blackBlast.RequiresHandle = false
  blackBlast:SetAttribute("ItemId", 1166)
  blackBlast.ToolTip = "Tool"

  blackBlast.Activated:Connect(function()
    if flag19 then
      f48()
    end
  end)

  blackBlast.Equipped:Connect(function()
    flag19 = true
    flag20 = true
  end)

  blackBlast.Unequipped:Connect(function()
    flag19 = false
    flag18 = false
    flag20 = false
  end)

  blackBlast.Parent = localPlayer.Backpack
end

function visualsM.GiveBlackNuke(p41)
  v4.new("<Color=Purple>Quantum Onyx: Gifted you Black Nuke<Color=/>"):Display()
  local flag21 = false
  local flag22 = false
  local v66 = require(replicatedStorage:WaitForChild("Effect"):WaitForChild("Container"):WaitForChild("FastLightning2"))
  local v67 = require(replicatedStorage:WaitForChild("Effect"):WaitForChild("Container"):WaitForChild("Nuke"))

  local function getHumanoidRootPart2()
    local character31 = localPlayer.Character
    return character31 and character31:FindFirstChild("HumanoidRootPart")
  end

  local function f49()
    if not flag22 or flag21 then
      return
    end

    local humanoidRootPart36 = getHumanoidRootPart2()

    if not humanoidRootPart36 then
      return
    end

    flag21 = true
    local position10 = humanoidRootPart36.Position

    for i7 = 1, 3 do
      task.spawn(function()
        v66({
          Position0 = position10,
          Position1 = position10,
          Length = 60,
          Offset = 80,
          Thickness = 16,
          Lifetime = 0.3,
          Color = Color3.fromRGB(255, 255, 255),
        })
      end)
    end

    for i8 = 1, 7 do
      task.spawn(function()
        task.wait(math.random() * 0.2)

        v67.new({
          CFrame = CFrame.new(position10),
          Duration = 3,
          POW = 2.5,
          Size = 650,
          InnerColor = Color3.fromRGB(0, 0, 0),
          OuterColor = ColorSequence.new(Color3.fromRGB(0, 0, 0), Color3.fromRGB(80, 80, 80)),
        }):Run()
      end)
    end

    task.delay(4, function() flag21 = false end)
  end

  userInputService.InputBegan:Connect(function(input8, p42)
    if userInputService:GetFocusedTextBox() then
      return
    end

    if not flag22 then
      return
    end

    if input8.UserInputType == Enum.UserInputType.Touch
      or input8.UserInputType == Enum.UserInputType.MouseButton1 then
      f49()
    end
  end)

  local blackNuke = localPlayer.Backpack:FindFirstChild("Black Nuke")
    or localPlayer.Character and localPlayer.Character:FindFirstChild("Black Nuke")

  if blackNuke then
    blackNuke:Destroy()
  end

  local blackNuke2 = Instance.new("Tool")
  blackNuke2.Name = "Black Nuke"
  blackNuke2.RequiresHandle = false
  blackNuke2:SetAttribute("ItemId", 1164)
  blackNuke2.ToolTip = "Tool"

  blackNuke2.Activated:Connect(function()
    if flag22 then
      f49()
    end
  end)

  blackNuke2.Equipped:Connect(function() flag22 = true end)

  blackNuke2.Unequipped:Connect(function()
    flag22 = false
    flag21 = false
  end)

  blackNuke2.Parent = localPlayer.Backpack
end

function visualsM.GiveRougeFruit(p43)
  v4.new("<Color=Purple>Quantum Onyx: Gifted you Rouge Fruit<Color=/>"):Display()
  local flag23 = false
  local flag24 = false
  local v68 = require(replicatedStorage:WaitForChild("Effect"):WaitForChild("Container"):WaitForChild("Buddy"):WaitForChild("X"))

  local function getHumanoidRootPart3()
    local character32 = localPlayer.Character
    return character32 and character32:FindFirstChild("HumanoidRootPart")
  end

  local function f50()
    if not flag24 or flag23 then
      return
    end

    local humanoidRootPart37 = getHumanoidRootPart3()

    if not humanoidRootPart37 then
      return
    end

    flag23 = true
    local position11 = humanoidRootPart37.Position
    local position12 = position11 + humanoidRootPart37.CFrame.LookVector * 600
    task.spawn(function() v68({ Origin = position11, Position = position12 }) end)
    flag23 = false
  end

  userInputService.InputBegan:Connect(function(input9, p44)
    if userInputService:GetFocusedTextBox() then
      return
    end

    if not flag24 then
      return
    end

    if input9.UserInputType == Enum.UserInputType.Touch
      or input9.UserInputType == Enum.UserInputType.MouseButton1 then
      f50()
    end
  end)

  local rogueRogue = localPlayer.Backpack:FindFirstChild("Rogue-Rogue")
    or localPlayer.Character and localPlayer.Character:FindFirstChild("Rogue-Rogue")

  if rogueRogue then
    rogueRogue:Destroy()
  end

  local rogueRogue2 = Instance.new("Tool")
  rogueRogue2.Name = "Rogue-Rogue"
  rogueRogue2.RequiresHandle = false
  rogueRogue2:SetAttribute("ItemId", 1165)
  rogueRogue2.ToolTip = "Blox Fruit"

  rogueRogue2.Activated:Connect(function()
    if flag24 then
      f50()
    end
  end)

  rogueRogue2.Equipped:Connect(function() flag24 = true end)

  rogueRogue2.Unequipped:Connect(function()
    flag24 = false
    flag23 = false
  end)

  rogueRogue2.Parent = localPlayer.Backpack
end

function visualsM.SummonIsland(p45, p46)
  if not p46 or type(p46) ~= "string" then
    warn("[Visuals] SummonIsland requires a valid island name string.")
    return
  end

  v4.new("<Color=Purple>Quantum Onyx: Summon Access<Color=/>"):Display()

  local v69 = {
    heavendimension = { id = "112019130454374", name = "Heaven Dimension" },
    pakistandimension = { id = "114643395007104", name = "Pakistan Dimension" },
    redlegionhideout = { id = "92464509449341", name = "Red Legion Hideout" },
    ripfamilyarena = { id = "126583730809783", name = "Rip Family Arena" },
    pocketdimension = { id = "140099625700765", name = "Pocket Dimension" },
    ripfamilyhideout = { id = "130904141033359", name = "Rip Family Hideout" },
  }

  if not p45.SpawnedIslands then
    p45.SpawnedIslands = {}
  end

  local v70 = v69[string.lower(p46):gsub("[%s_%-]", "")]

  if not v70 then
    warn("[Visuals] Island not found for: " .. tostring(p46))
    return
  end

  local name7 = v70.name

  if p45.SpawnedIslands[name7] and p45.SpawnedIslands[name7].Parent then
    return p45.SpawnedIslands[name7]
  end

  local v71, message4 = f1("rbxassetid://" .. v70.id)

  if not v71 or not v71[1] then
    warn(
      "[Visuals] Failed to load island model for " .. name7 .. " (ID: " .. v70.id .. "):",
      message4
    )

    return
  end

  local instance10 = v71[1]
  instance10.Parent = workspace
  instance10:PivotTo(CFrame.new(0, 1200, 0))

  p45.SpawnedIslands[name7] = instance10
  return instance10
end

if getgenv then
  getgenv().VisualsM = visualsM
end

_G.VisualsM = visualsM
return visualsM

-- https://leakd.fr
