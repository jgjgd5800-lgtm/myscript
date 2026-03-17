-- تحميل مكتبة Rayfield
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TeleportService = game:GetService("TeleportService")

-- إنشاء النافذة
local Window = Rayfield:CreateWindow({
   Name = "Electronics Center",
   LoadingTitle = "Electronics Center",
   LoadingSubtitle = "by ChatGPT",
   ConfigurationSaving = {
      Enabled = false
   }
})
local args = {
"RolePlayName",
"Electronics Center.(v.3.6)"
}
game:GetService("ReplicatedStorage"):WaitForChild("RE"):WaitForChild("1RPNam1eTex1t"):FireServer(unpack(args))
local args = {
"PickingRPNameColor",
Color3.fromRGB(100, 200, 255)
}
game:GetService("ReplicatedStorage"):WaitForChild("RE"):WaitForChild("1RPNam1eColo1r"):FireServer(unpack(args))
local args = {
"RolePlayBio",
"تحديث الشات"
}
game:GetService("ReplicatedStorage"):WaitForChild("RE"):WaitForChild("1RPNam1eTex1t"):FireServer(unpack(args))

------------------------------------------------
-- تبويب معلومات المطور
------------------------------------------------

local DevTab = Window:CreateTab("معلومات المطور", 4483345998)

DevTab:CreateParagraph({
Title = "Electronics Center",
Content = "اكتب اسمك هنا"
})

DevTab:CreateParagraph({
Title = "Electronics Center ",
Content = ".2359966"
})

DevTab:CreateParagraph({
Title = "Ahmed333 ",
Content = "اكتب حسابك هنا"
})

local MapTab = Window:CreateTab("الماب 🌍", 4483362458)

MapTab:CreateSection("تدمير الماب")

--------------------------------------------------
-- 🔥 اخفاء الماب كامل (بدل حذف)
--------------------------------------------------
MapTab:CreateButton({
    Name = "اخفاء الماب",
    Callback = function()
        for _,v in pairs(workspace:GetDescendants()) do
            if v:IsA("BasePart") then
                v.Transparency = 1
                v.CanCollide = false
            end
        end
    end
})

--------------------------------------------------
-- 🏠 اخفاء البيوت
--------------------------------------------------
MapTab:CreateButton({
    Name = "اخفاء البيوت",
    Callback = function()
        local housesFolder = workspace:FindFirstChild("Houses")
        if housesFolder then
            for _,v in pairs(housesFolder:GetDescendants()) do
                if v:IsA("BasePart") then
                    v.Transparency = 1
                    v.CanCollide = false
                end
            end
        end
    end
})

--------------------------------------------------
-- 💥 اخفاء كلشي (مع استثناء)
--------------------------------------------------
MapTab:CreateButton({
    Name = "اخفاء كل شي (آمن)",
    Callback = function()
        for _,obj in pairs(workspace:GetChildren()) do
            if obj.Name ~= "Baseplate" and obj.Name ~= "Camera" then
                for _,v in pairs(obj:GetDescendants()) do
                    if v:IsA("BasePart") then
                        v.Transparency = 1
                        v.CanCollide = false
                    end
                end
            end
        end
    end
})

local GamepassTab = Window:CreateTab("الجيم باسات", 4483362458)

GamepassTab:CreateSection("ملاحظة")
GamepassTab:CreateParagraph({
    Title = "تنبيه",
    Content = "هذه الجيم باسات تظهر لك فقط"
})

--------------------------------------------------
-- ❌ إذا غير موجود
--------------------------------------------------
if not bag then
    GamepassTab:CreateParagraph({
        Title = "خطأ",
        Content = "PlayersBag غير موجود في هذه اللعبة"
    })
end

--------------------------------------------------
-- 🔔 إشعارات (اختياري)
--------------------------------------------------
local notificationLib
pcall(function()
    notificationLib = loadstring(game:HttpGet("https://pastefy.app/nXmxy6M0/raw"))()
end)

local function Notify(text,icon)
    pcall(function()
        if notificationLib and notificationLib.notification then
            notificationLib.notification:message({
                Name = "Darkness Hub",
                Description = text,
                Icon = icon
            })
        end
    end)
end

--------------------------------------------------
-- 🔥 دالة إنشاء زر
--------------------------------------------------
local function CreatePassButton(name,valueName,message,icon)

    GamepassTab:CreateButton({
        Name = name,
        Callback = function()

            if not bag then
                warn("PlayersBag غير موجود")
                return
            end

            local value = bag:FindFirstChild(valueName)

            if value and value:IsA("BoolValue") then
                value.Value = true
                Notify(message,icon)
            else
                warn(valueName.." غير موجود او مو BoolValue")
            end

        end
    })

end

--------------------------------------------------
-- 🚀 الأزرار
--------------------------------------------------

CreatePassButton("اخذ VIP","VIP","Got Vip Gamepass!",85102932341647)
CreatePassButton("اخذ Premium","SilverPass","Got Premium Gamepass!",100893456751976)
CreatePassButton("اخذ SPEED","SpeedPass200","Got Speed Gamepass!",127553905855586)
CreatePassButton("اخذ MUSIC","MusicPass","Got Music Gamepass!",77765073982300)
CreatePassButton("اخذ HORSE","HorsePass","Got Horse Gamepass!",127553905855586)
CreatePassButton("اخذ VEHICLEPACK","VehiclePackPass","Got VehiclePack Gamepass!",127553905855586)
CreatePassButton("اخذ Mansion","MansionPass","Got Mansion Gamepass!",127553905855586)
CreatePassButton("اخذ Face","FacePass","Got Face Gamepass!",127553905855586)
CreatePassButton("اخذ Disaster","DisasterPass","Got Disaster Gamepass!",127553905855586)
CreatePassButton("اخذ Boat","BoatPass","Got Boat Gamepass!",127553905855586)
CreatePassButton("اخذ PentHouse","PenthousePass","Got PentHouse Gamepass!",127553905855586)
CreatePassButton("اخذ Fire","FirePass","Got Fire Gamepass!",127553905855586)
CreatePassButton("اخذ Theme","ThemePass","Got Theme Gamepass!",127553905855586)

local Main = Window:CreateTab("سبام شات 💬", 4483362458)

Main:CreateSection("انتبه من خطر الباند!")

-------------------------------------------------
-- 🔥 دالة ارسال الرسالة (آمنة)
-------------------------------------------------

local function sendchat(msg)
    pcall(function()

        if TextChatService.ChatVersion == Enum.ChatVersion.LegacyChatService then
            
            local chatEvents = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
            if chatEvents and chatEvents:FindFirstChild("SayMessageRequest") then
                chatEvents.SayMessageRequest:FireServer(msg,"All")
            end

        else
            
            local channel = TextChatService:FindFirstChild("TextChannels")
            if channel then
                local general = channel:FindFirstChild("RBXGeneral")
                if general then
                    general:SendAsync(msg)
                end
            end

        end

    end)
end

-------------------------------------------------
-- 🔥 دالة إنشاء سبام
-------------------------------------------------

local function CreateSpamSection(speed)

    local TextSave = ""
    local SpamLoop = false

    Main:CreateSection("سرعة "..speed)

    Main:CreateInput({
        Name = "اكتب رسالتك",
        PlaceholderText = "...",
        RemoveTextAfterFocusLost = false,
        Callback = function(text)
            TextSave = text
        end
    })

    Main:CreateToggle({
        Name = "بدء السبام",
        CurrentValue = false,
        Callback = function(state)

            SpamLoop = state

            if state then
                task.spawn(function()
                    while SpamLoop do
                        if TextSave ~= "" then
                            sendchat(TextSave)
                        end
                        task.wait(speed)
                    end
                end)
            end

        end
    })

end

-------------------------------------------------
-- 🚀 السرعات
-------------------------------------------------

CreateSpamSection(0.2)
CreateSpamSection(0.6)
CreateSpamSection(0.8)
CreateSpamSection(1.0)

local ServerTab = Window:CreateTab("وضايف سيرفر", 4483345998)

--------------------------------------------------
-- 🔥 نار بيد اللاعب
--------------------------------------------------
ServerTab:CreateButton({
	Name = "🔥 نار بيدك",
	Callback = function()
		local char = LocalPlayer.Character
		local hand = char and (char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm"))

		if hand then
			local fire = Instance.new("Fire")
			fire.Size = 10
			fire.Parent = hand
		end
	end
})

--------------------------------------------------
-- 🔥 نار بكل الجسم
--------------------------------------------------
ServerTab:CreateButton({
	Name = "🔥 نار بكل جسمك",
	Callback = function()
		local char = LocalPlayer.Character
		if char then
			for _,v in pairs(char:GetDescendants()) do
				if v:IsA("BasePart") then
					local fire = Instance.new("Fire")
					fire.Size = 8
					fire.Parent = v
				end
			end
		end
	end
})

--------------------------------------------------
-- ⚡ صعق
--------------------------------------------------
ServerTab:CreateButton({
	Name = "⚡ صعق",
	Callback = function()
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if hrp then
			local spark = Instance.new("Sparkles")
			spark.Parent = hrp
		end
	end
})

--------------------------------------------------
-- 💥 تفجير (محلي)
--------------------------------------------------
ServerTab:CreateButton({
	Name = "💥 تفجير (لك فقط)",
	Callback = function()
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if hrp then
			local ex = Instance.new("Explosion")
			ex.Position = hrp.Position
			ex.BlastPressure = 0 -- حتى ما يموتك
			ex.Parent = workspace
		end
	end
})

--------------------------------------------------
-- 🌪 طيران
--------------------------------------------------
ServerTab:CreateButton({
	Name = "🌪 طيران",
	Callback = function()
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if hrp then
			local bv = Instance.new("BodyVelocity")
			bv.Velocity = Vector3.new(0,200,0)
			bv.MaxForce = Vector3.new(1e5,1e5,1e5)
			bv.Parent = hrp
		end
	end
})

--------------------------------------------------
-- 🧊 تجميد
--------------------------------------------------
ServerTab:CreateButton({
	Name = "🧊 تجميد",
	Callback = function()
		local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.Anchored = true
		end
	end
})

--------------------------------------------------
-- 😵 تدوير (آمن)
--------------------------------------------------
local spinning = false

ServerTab:CreateToggle({
	Name = "😵 تدوير",
	CurrentValue = false,
	Callback = function(v)
		spinning = v

		if v then
			task.spawn(function()
				while spinning do
					local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					if hrp then
						hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(30), 0)
					end
					task.wait()
				end
			end)
		end
	end
})

local TrollTab = Window:CreateTab("تخريب لاعبين", 4483345998)

--------------------------------------------------
-- ⚠️ ملاحظة
--------------------------------------------------
TrollTab:CreateParagraph({
	Title = "تنبيه",
	Content = "اغلب الازرار تأثر عليك فقط (Client)"
})

--------------------------------------------------
-- 🔥 تأثير على كل اللاعبين (محلي)
--------------------------------------------------
TrollTab:CreateButton({
	Name = "🔥 حرق الكل (وهمي)",
	Callback = function()
		for _,plr in pairs(Players:GetPlayers()) do
			if plr.Character then
				for _,v in pairs(plr.Character:GetDescendants()) do
					if v:IsA("BasePart") then
						local fire = Instance.new("Fire")
						fire.Size = 6
						fire.Parent = v
					end
				end
			end
		end
	end
})

--------------------------------------------------
-- 🚀 رفع الكل
--------------------------------------------------
TrollTab:CreateButton({
	Name = "🚀 رفع الكل",
	Callback = function()
		for _,plr in pairs(Players:GetPlayers()) do
			local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				hrp.CFrame = hrp.CFrame + Vector3.new(0,100,0)
			end
		end
	end
})

--------------------------------------------------
-- 🐢 تبطيء الكل (محلي)
--------------------------------------------------
TrollTab:CreateButton({
	Name = "🐢 تبطيء الكل",
	Callback = function()
		for _,plr in pairs(Players:GetPlayers()) do
			local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
			if hum then
				hum.WalkSpeed = 5
			end
		end
	end
})

--------------------------------------------------
-- 🏃 تسريع الكل (محلي)
--------------------------------------------------
TrollTab:CreateButton({
	Name = "🏃 تسريع الكل",
	Callback = function()
		for _,plr in pairs(Players:GetPlayers()) do
			local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
			if hum then
				hum.WalkSpeed = 60
			end
		end
	end
})local TrollTab = Window:CreateTab("تخريب لاعبين", 4483345998)

--------------------------------------------------
-- ⚠️ ملاحظة
--------------------------------------------------
TrollTab:CreateParagraph({
	Title = "تنبيه",
	Content = "اغلب الازرار تأثر عليك فقط (Client)"
})

--------------------------------------------------
-- 🔥 تأثير على كل اللاعبين (محلي)
--------------------------------------------------
TrollTab:CreateButton({
	Name = "🔥 حرق الكل (وهمي)",
	Callback = function()
		for _,plr in pairs(Players:GetPlayers()) do
			if plr.Character then
				for _,v in pairs(plr.Character:GetDescendants()) do
					if v:IsA("BasePart") then
						local fire = Instance.new("Fire")
						fire.Size = 6
						fire.Parent = v
					end
				end
			end
		end
	end
})

--------------------------------------------------
-- 🚀 رفع الكل
--------------------------------------------------
TrollTab:CreateButton({
	Name = "🚀 رفع الكل",
	Callback = function()
		for _,plr in pairs(Players:GetPlayers()) do
			local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
			if hrp then
				hrp.CFrame = hrp.CFrame + Vector3.new(0,100,0)
			end
		end
	end
})

--------------------------------------------------
-- 🐢 تبطيء الكل (محلي)
--------------------------------------------------
TrollTab:CreateButton({
	Name = "🐢 تبطيء الكل",
	Callback = function()
		for _,plr in pairs(Players:GetPlayers()) do
			local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
			if hum then
				hum.WalkSpeed = 5
			end
		end
	end
})

--------------------------------------------------
-- 🏃 تسريع الكل (محلي)
--------------------------------------------------
TrollTab:CreateButton({
	Name = "🏃 تسريع الكل",
	Callback = function()
		for _,plr in pairs(Players:GetPlayers()) do
			local hum = plr.Character and plr.Character:FindFirstChildOfClass("Humanoid")
			if hum then
				hum.WalkSpeed = 60
			end
		end
	end
})
local TabAnti = Window:CreateTab("المضادات", 10734951847)

--------------------------------------------------
-- 🛡️ مضاد بانج (مصلح فعلي)
--------------------------------------------------

local antiBang = false

local bangConn
TabAnti:CreateToggle({
    Name = "مضاد بانج",
    CurrentValue = false,
    Callback = function(v)
        antiBang = v

        if bangConn then
            bangConn:Disconnect()
            bangConn = nil
        end

        if v then
            bangConn = RunService.Heartbeat:Connect(function()
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                -- حماية بدون لاق
                hrp.AssemblyAngularVelocity = Vector3.zero
                hrp.AssemblyLinearVelocity = Vector3.zero
            end)
        end
    end
})

--------------------------------------------------
-- 🔊 مضاد الصوت (مصلح)
--------------------------------------------------

local soundConn

TabAnti:CreateToggle({
    Name = "مضاد ازعاج الصوت",
    CurrentValue = false,
    Callback = function(v)
        if soundConn then
            soundConn:Disconnect()
            soundConn = nil
        end

        if v then
            soundConn = game.DescendantAdded:Connect(function(obj)
                if obj:IsA("Sound") then
                    task.wait()
                    pcall(function()
                        obj.Volume = 0
                    end)
                end
            end)
        end
    end
})

--------------------------------------------------
-- 🌌 مضاد فويد (مصلح)
--------------------------------------------------

local voidConn
local lastSafe = Vector3.new(0,5,0)

TabAnti:CreateToggle({
    Name = "مضاد فويد",
    CurrentValue = false,
    Callback = function(v)
        if voidConn then
            voidConn:Disconnect()
            voidConn = nil
        end

        if v then
            voidConn = RunService.Heartbeat:Connect(function()
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                if hrp.Position.Y > -20 then
                    lastSafe = hrp.Position
                end

                if hrp.Position.Y < -50 then
                    hrp.CFrame = CFrame.new(lastSafe)
                end
            end)
        end
    end
})

--------------------------------------------------
-- 💥 مضاد فلنق (مصلح)
--------------------------------------------------

local flingConn

TabAnti:CreateToggle({
    Name = "مضاد فلنق",
    CurrentValue = false,
    Callback = function(v)
        if flingConn then
            flingConn:Disconnect()
            flingConn = nil
        end

        if v then
            flingConn = RunService.Heartbeat:Connect(function()
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                if hrp.AssemblyLinearVelocity.Magnitude > 120 then
                    hrp.AssemblyLinearVelocity = Vector3.zero
                end
            end)
        end
    end
})

--------------------------------------------------
-- 🚫 مضاد جلوس (مصلح)
--------------------------------------------------

local sitConn

TabAnti:CreateToggle({
    Name = "مضاد جلوس",
    CurrentValue = false,
    Callback = function(v)
        if sitConn then
            sitConn:Disconnect()
            sitConn = nil
        end

        if v then
            sitConn = RunService.Heartbeat:Connect(function()
                local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
                if not hum then return end

                hum:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

                if hum:GetState() == Enum.HumanoidStateType.Seated then
                    hum:ChangeState(Enum.HumanoidStateType.GettingUp)
                end
            end)
        else
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then
                hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
            end
        end
    end
})

--------------------------------------------------
-- 🚪 مضاد الابواب (مصلح)
--------------------------------------------------

local doors = {}

TabAnti:CreateToggle({
    Name = "مضاد الابواب",
    CurrentValue = false,
    Callback = function(v)
        if v then
            doors = {}

            for _,obj in ipairs(workspace:GetDescendants()) do
                if obj:IsA("BasePart") and obj.Name:lower():find("door") then
                    table.insert(doors, obj)
                    obj.CanCollide = false
                    obj.Transparency = 0.7
                end
            end
        else
            for _,d in ipairs(doors) do
                if d then
                    d.CanCollide = true
                    d.Transparency = 0
                end
            end
        end
    end
})

--------------------------------------------------
-- 👶 مضاد الأطفال (مصلح)
--------------------------------------------------

local kidsConn

TabAnti:CreateToggle({
    Name = "مضاد الأطفال",
    CurrentValue = false,
    Callback = function(v)
        if kidsConn then
            kidsConn:Disconnect()
            kidsConn = nil
        end

        if v then
            kidsConn = RunService.Heartbeat:Connect(function()
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                for _,p in ipairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character then
                        local root = p.Character:FindFirstChild("HumanoidRootPart")
                        if root and (root.Position - hrp.Position).Magnitude < 5 then
                            hrp.CFrame = hrp.CFrame + Vector3.new(0,10,0)
                        end
                    end
                end
            end)
        end
    end
})

local ShaderTab = Window:CreateTab("الجودة", 1086092448)

--------------------------------------------------
-- 🌟 V1 جودة (مصلح وخفيف)
--------------------------------------------------

local V1Enabled = false
local V1Connections = {}

local function ClearV1()
    for _,c in pairs(V1Connections) do
        pcall(function() c:Disconnect() end)
    end
    V1Connections = {}

    for _,v in pairs(Lighting:GetChildren()) do
        if v:IsA("PostEffect") or v:IsA("Sky") then
            v:Destroy()
        end
    end

    Lighting.Brightness = 1
end

ShaderTab:CreateToggle({
    Name = "V1 جودة",
    CurrentValue = false,
    Callback = function(v)
        V1Enabled = v

        if v then
            ClearV1()

            -- تحسين الإضاءة
            Lighting.Brightness = 2
            Lighting.GlobalShadows = true
            Lighting.FogEnd = 600

            local color = Instance.new("ColorCorrectionEffect", Lighting)
            color.Brightness = 0.05
            color.Contrast = 0.2

            local bloom = Instance.new("BloomEffect", Lighting)
            bloom.Intensity = 0.5

            local sky = Instance.new("Sky", Lighting)
            sky.SkyboxBk = "rbxassetid://159454299"

            -- متابعة اللاعب (بدون تهنيگ)
            local conn = RunService.Heartbeat:Connect(function()
                if not V1Enabled then return end
                local char = player.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    Lighting.ClockTime = (tick()%60)/4
                end
            end)

            table.insert(V1Connections, conn)

        else
            ClearV1()
        end
    end
})

--------------------------------------------------
-- 🌈 V2 جودة (مخفف)
--------------------------------------------------

local V2Enabled = false

ShaderTab:CreateToggle({
    Name = "V2 جودة",
    CurrentValue = false,
    Callback = function(v)
        V2Enabled = v

        if v then
            -- تنظيف قبل
            for _,v in pairs(Lighting:GetChildren()) do
                if v:IsA("PostEffect") or v:IsA("Sky") then
                    v:Destroy()
                end
            end

            Lighting.Brightness = 2.2
            Lighting.ClockTime = 6

            local bloom = Instance.new("BloomEffect", Lighting)
            bloom.Intensity = 0.8

            local blur = Instance.new("BlurEffect", Lighting)
            blur.Size = 2

            local sun = Instance.new("SunRaysEffect", Lighting)
            sun.Intensity = 0.1

        else
            for _,v in pairs(Lighting:GetChildren()) do
                if v:IsA("PostEffect") or v:IsA("Sky") then
                    v:Destroy()
                end
            end

            Lighting.Brightness = 1
        end
    end
})

--------------------------------------------------
-- ⚡ FPS BOOST (مصلح)
--------------------------------------------------

local fpsEnabled = false

local function Optimize()
    for _,v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Material = Enum.Material.Plastic
            v.Reflectance = 0
        elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then
            v.Enabled = false
        elseif v:IsA("MeshPart") then
            v.RenderFidelity = Enum.RenderFidelity.Performance
        end
    end
end

ShaderTab:CreateToggle({
    Name = "FPS BOOST",
    CurrentValue = false,
    Callback = function(v)
        fpsEnabled = v
        if v then
            Optimize()
        end
    end
})

local TabSund = Window:CreateTab("اغاني مجانية", 10734931596)

--------------------------------------------------
-- 🎵 قائمة
--------------------------------------------------

local musicList = {
    ["سوكونا"] = "116395665143666",
    ["غوجو"] = "139787675170861",
    ["فايت"] = "132639404905710",
    ["انمي"] = "109779146034241",
    ["اسد"] = "9126101636",
    ["ازعاج"] = "97551835622379",
    ["فري فاير"] = "6909650402",
    ["جراني"] = "1591860354",
    ["سونيك"] = "7337298420",
    ["فينوم"] = "8086734311"
}

local options = {}
for n,_ in pairs(musicList) do table.insert(options,n) end
table.sort(options)

--------------------------------------------------
-- ⚙️ اعدادات
--------------------------------------------------

local selectedMusic = musicList[options[1]]
local speed = 1
local volume = 5
local range = 150
local spam = false

--------------------------------------------------
-- 🎛️ UI
--------------------------------------------------

TabSund:CreateDropdown({
    Name = "اختيار الصوت",
    Options = options,
    CurrentOption = options[1],
    Callback = function(v)
        selectedMusic = musicList[v]
    end
})

TabSund:CreateSlider({
    Name = "سرعة الصوت",
    Range = {0.5,2},
    Increment = 0.1,
    CurrentValue = 1,
    Callback = function(v) speed = v end
})

TabSund:CreateSlider({
    Name = "قوة الصوت",
    Range = {0,10},
    Increment = 0.5,
    CurrentValue = 5,
    Callback = function(v) volume = v end
})

TabSund:CreateSlider({
    Name = "مدى الصوت",
    Range = {10,300},
    Increment = 5,
    CurrentValue = 150,
    Callback = function(v) range = v end
})

--------------------------------------------------
-- 🔊 تشغيل (مضمون)
--------------------------------------------------

local function playSound()
    local char = player.Character or player.CharacterAdded:Wait()
    local hrp = char:WaitForChild("HumanoidRootPart")

    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://"..selectedMusic
    sound.Volume = volume
    sound.PlaybackSpeed = speed
    sound.RollOffMaxDistance = range
    sound.Looped = false
    sound.Parent = hrp

    sound:Play()

    sound.Ended:Connect(function()
        sound:Destroy()
    end)
end

--------------------------------------------------
-- 🎮 أزرار
--------------------------------------------------

TabSund:CreateButton({
    Name = "تشغيل مرة",
    Callback = playSound
})

TabSund:CreateToggle({
    Name = "سبام صوت",
    CurrentValue = false,
    Callback = function(v)
        spam = v
        if v then
            task.spawn(function()
                while spam do
                    playSound()
                    task.wait(1)
                end
            end)
        end
    end
})

local ToolTab = Window:CreateTab("الادوات", 10723416652)

--------------------------------------------------
-- 📦 اخذ الصندوق
--------------------------------------------------

local function getToolBox()
    ReplicatedStorage.RE["1Too1l"]:InvokeServer("PickingTools","PropMaker")
end

ToolTab:CreateButton({
    Name = "اخذ الصندوق",
    Callback = getToolBox
})

--------------------------------------------------
-- 👤 اختيار لاعب
--------------------------------------------------

local function getPlayers()
    local t = {}
    for _,p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            table.insert(t,p.Name)
        end
    end
    return t
end

local PlayerDropdown = ToolTab:CreateDropdown({
    Name = "اختيار لاعب",
    Options = getPlayers(),
    CurrentOption = "",
    Callback = function(v)
        SelectedPlayer = Players:FindFirstChild(v)
    end
})

Players.PlayerAdded:Connect(function()
    PlayerDropdown:Refresh(getPlayers())
end)

Players.PlayerRemoving:Connect(function()
    PlayerDropdown:Refresh(getPlayers())
end)

--------------------------------------------------
-- 🧠 جلب الادوات
--------------------------------------------------

local function GetMyProps()
    local props = {}
    local folder = workspace:FindFirstChild("WorkspaceCom")
    if not folder then return props end

    for _,f in pairs(folder:GetChildren()) do
        for _,p in pairs(f:GetChildren()) do
            if p.Name:find(LocalPlayer.Name) and p:FindFirstChild("SetCurrentCFrame") then
                table.insert(props,p)
            end
        end
    end

    return props
end

local function TPProps(cf)
    for _,p in pairs(GetMyProps()) do
        task.spawn(function()
            pcall(function()
                p.SetCurrentCFrame:InvokeServer(cf)
            end)
        end)
    end
end

local function ClearProps()
    ReplicatedStorage.RE["1Clea1rTool1s"]:FireServer("ClearAllProps")
end

--------------------------------------------------
-- 💥 فلنق / سحب / قتل
--------------------------------------------------

local function createLoop(mode)
    return RunService.Heartbeat:Connect(function()
        if not SelectedPlayer or not SelectedPlayer.Character then return end

        local hrp = SelectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        local hum = SelectedPlayer.Character:FindFirstChild("Humanoid")
        if not hrp or not hum then return end

        if mode == "fling" then
            TPProps(hrp.CFrame * CFrame.new(0,-3,0))
        elseif mode == "bring" then
            local my = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if my then
                TPProps(my.CFrame)
            end
        elseif mode == "kill" then
            TPProps(CFrame.new(0,-1000,0))
        end
    end)
end

ToolTab:CreateToggle({
    Name = "فلنق",
    Callback = function(v)
        if FlingConnection then FlingConnection:Disconnect() end
        if v then
            FlingConnection = createLoop("fling")
        end
    end
})

ToolTab:CreateToggle({
    Name = "سحب",
    Callback = function(v)
        if BringConnection then BringConnection:Disconnect() end
        if v then
            BringConnection = createLoop("bring")
        end
    end
})

ToolTab:CreateToggle({
    Name = "قتل",
    Callback = function(v)
        if KillConnection then KillConnection:Disconnect() end
        if v then
            KillConnection = createLoop("kill")
        end
    end
})

--------------------------------------------------
-- ✨ هالة عليك
--------------------------------------------------

ToolTab:CreateSlider({
    Name = "بعد الهالة",
    Range = {1,15},
    Increment = 1,
    CurrentValue = 6,
    Callback = function(v)
        auraDistance = v
    end
})

ToolTab:CreateSlider({
    Name = "سرعة الهالة",
    Range = {1,20},
    Increment = 1,
    CurrentValue = 5,
    Callback = function(v)
        auraSpeed = v
    end
})

ToolTab:CreateToggle({
    Name = "هالة عليك",
    Callback = function(v)
        auraEnabledSelf = v
    end
})

--------------------------------------------------
-- ✨ هالة على لاعب
--------------------------------------------------

ToolTab:CreateSlider({
    Name = "عشوائية الهالة",
    Range = {0,5},
    Increment = 0.5,
    CurrentValue = 0,
    Callback = function(v)
        auraRandomness = v
    end
})

ToolTab:CreateToggle({
    Name = "هالة على لاعب",
    Callback = function(v)
        auraEnabledTarget = v
    end
})

--------------------------------------------------
-- 🔄 نظام الهالة (موحد)
--------------------------------------------------

task.spawn(function()
    local angle = 0

    RunService.RenderStepped:Connect(function(dt)
        local target = nil

        if auraEnabledSelf and LocalPlayer.Character then
            target = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        elseif auraEnabledTarget and SelectedPlayer and SelectedPlayer.Character then
            target = SelectedPlayer.Character:FindFirstChild("HumanoidRootPart")
        end

        if not target then return end

        angle += dt * auraSpeed

        for i,p in pairs(GetMyProps()) do
            local a = angle + i
            local x = math.cos(a) * auraDistance + (math.random()-0.5)*auraRandomness
            local z = math.sin(a) * auraDistance + (math.random()-0.5)*auraRandomness

            pcall(function()
                p.SetCurrentCFrame:InvokeServer(target.CFrame * CFrame.new(x,0,z))
            end)
        end
    end)
end)

--------------------------------------------------
-- 🧰 ادوات
--------------------------------------------------

local function giveTool(name)
    ReplicatedStorage.RE["1Playe1rTrigge1rEven1t"]:FireServer("AcceptedToolToServer", name, LocalPlayer)
end

local tools = {
    {"طائرة شراعية","Glider"},
    {"مدفع","Cannon"},
    {"كرة ذهبية","GoldenBasketball"},
    {"دبدوب","BlueMonkey"},
    {"كريستال","Crystal"},
    {"يورانيوم","UraniumRod"},
    {"منشار","Chainsaw"}
}

for _,t in pairs(tools) do
    ToolTab:CreateButton({
        Name = t[1],
        Callback = function()
            giveTool(t[2])
        end
    })
end

local FunTab = Window:CreateTab("المتعة", 10723407498)

-- Services
local Players = game:GetService("Players")
local Rep = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")

local LP = Players.LocalPlayer

------------------------------------------------
-- 🧾 الكتابة على اللوحات
------------------------------------------------

local PosterIndex = 1
local PosterText = ""

local Posters = {
    [1] = CFrame.new(359.58,57.14,581.22),
    [2] = CFrame.new(-634.20,25.37,361.50),
    [3] = CFrame.new(-238.49,88.51,-549.37)
}

FunTab:CreateSection("الكتابة على اللوحات")

FunTab:CreateDropdown({
    Name = "اختيار اللوحة",
    Options = {"1","2","3"},
    CurrentOption = {"1"},
    Callback = function(opt)
        PosterIndex = tonumber(opt[1])
    end
})

FunTab:CreateInput({
    Name = "النص",
    PlaceholderText = "اكتب هنا",
    Callback = function(v)
        PosterText = v
    end
})

FunTab:CreateButton({
    Name = "تطبيق",
    Callback = function()
        if PosterText == "" then return end

        local char = LP.Character
        if not char then return end

        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end

        local old = root.CFrame
        root.CFrame = Posters[PosterIndex]

        task.wait(0.8)

        Rep.RE["1Cemeter1y"]:FireServer("ReturningCommercialWords", PosterIndex, nil, PosterText)

        task.wait(0.5)
        root.CFrame = old
    end
})

------------------------------------------------
-- ⚽ هالة الكرة
------------------------------------------------

FunTab:CreateSection("هالة الكرة")

local Orbit = {
    Speed = 2,
    Distance = 6,
    Height = 0,
    Fling = false,
    Enabled = false
}

local orbitLoop
local orb

local function stopOrbit()
    if orbitLoop then orbitLoop:Disconnect() end
    if orb then orb:Destroy() end
end

local function startOrbit(target)
    stopOrbit()

    local balls = Workspace.WorkspaceCom["001_SoccerBalls"]
    local ball = balls:FindFirstChild("Soccer"..LP.Name)
    if not ball then return end

    orb = ball
    orb.CanCollide = false

    orbitLoop = game:GetService("RunService").Heartbeat:Connect(function(dt)
        local root = target:FindFirstChild("HumanoidRootPart")
        if not root then return end

        local t = tick()*Orbit.Speed
        local offset = Vector3.new(
            math.cos(t)*Orbit.Distance,
            Orbit.Height,
            math.sin(t)*Orbit.Distance
        )

        orb.Position = root.Position + offset
    end)
end

FunTab:CreateSlider({
    Name = "السرعة",
    Range = {1,20},
    Increment = 1,
    CurrentValue = 2,
    Callback = function(v) Orbit.Speed = v end
})

FunTab:CreateSlider({
    Name = "المسافة",
    Range = {1,20},
    Increment = 1,
    CurrentValue = 6,
    Callback = function(v) Orbit.Distance = v end
})

FunTab:CreateToggle({
    Name = "تشغيل الهالة",
    CurrentValue = false,
    Callback = function(v)
        Orbit.Enabled = v
        if v then
            startOrbit(LP.Character)
        else
            stopOrbit()
        end
    end
})

------------------------------------------------
-- 👁️ ESP
------------------------------------------------

FunTab:CreateSection("كشف اللاعبين")

local ESPFolder = Instance.new("Folder", workspace)

local function createESP(plr)
    if not plr.Character then return end
    local head = plr.Character:FindFirstChild("Head")
    if not head then return end

    local gui = Instance.new("BillboardGui", ESPFolder)
    gui.Adornee = head
    gui.Size = UDim2.new(0,200,0,50)
    gui.AlwaysOnTop = true

    local txt = Instance.new("TextLabel", gui)
    txt.Size = UDim2.new(1,0,1,0)
    txt.BackgroundTransparency = 1
    txt.Text = plr.Name
    txt.TextColor3 = Color3.new(1,0,0)
    txt.TextScaled = true
end

local espOn = false

FunTab:CreateToggle({
    Name = "ESP",
    CurrentValue = false,
    Callback = function(v)
        espOn = v

        if v then
            for _,p in pairs(Players:GetPlayers()) do
                if p ~= LP then createESP(p) end
            end
        else
            ESPFolder:ClearAllChildren()
        end
    end
})

------------------------------------------------
-- 🚤 سبام قوارب
------------------------------------------------

FunTab:CreateSection("سبام قوارب")

local boatLoop = false

FunTab:CreateToggle({
    Name = "تشغيل السبام",
    CurrentValue = false,
    Callback = function(v)
        boatLoop = v

        if v then
            task.spawn(function()
                while boatLoop do
                    task.wait(0.2)
                    local btn = Workspace.WorkspaceCom["001_CanoeCloneButton"].Button
                    fireclickdetector(btn.ClickDetector)
                end
            end)
        end
    end
})

------------------------------------------------
-- 💣 سبام قنابل
------------------------------------------------

FunTab:CreateSection("سبام قنابل")

local BombAmount = 5

FunTab:CreateDropdown({
    Name = "عدد القنابل",
    Options = {"5","10","20","30","50"},
    CurrentOption = {"5"},
    Callback = function(v)
        BombAmount = tonumber(v[1])
    end
})

FunTab:CreateButton({
    Name = "سبام",
    Callback = function()
        local Remote = Rep.RE["1Blo1wBomb1sServe1r"]

        for i=1,BombAmount do
            pcall(function()
                Remote:FireServer("Bomb"..LP.Name)
            end)
            task.wait(0.1)
        end
    end
})

FunTab:CreateButton({
    Name = "حذف القنابل",
    Callback = function()
        Rep.RE["1Clea1rTool1s"]:FireServer("ClearAllTools")
    end
})

local SkyboxTab = Window:CreateTab("SKYBOX", 10709805838)

-- Services
local Players = game:GetService("Players")
local Rep = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

------------------------------------------------
-- VARIABLES
------------------------------------------------

local skyboxTrack, rigidTrack
local nukeFlashTrack, flashRigidTrack
local CurrentTrack

local savedBody = {}
local savedFlashBody = {}

local LoopAnim = false
local Initialized = false

------------------------------------------------
-- FUNCTIONS
------------------------------------------------

local function stopTracks(t1, t2)
    for _, t in pairs({t1, t2}) do
        if t then
            pcall(function()
                t:Stop()
                t:Destroy()
            end)
        end
    end
end

local function saveBody(desc, tbl)
    tbl.Torso = desc.Torso
    tbl.RightArm = desc.RightArm
    tbl.LeftArm = desc.LeftArm
    tbl.RightLeg = desc.RightLeg
    tbl.LeftLeg = desc.LeftLeg
    tbl.Head = desc.Head
end

local function restoreBody(tbl)
    if not next(tbl) then return end

    pcall(function()
        Rep.Remotes.ChangeCharacterBody:InvokeServer({
            tbl.Torso,
            tbl.RightArm,
            tbl.LeftArm,
            tbl.RightLeg,
            tbl.LeftLeg,
            tbl.Head
        })
    end)

    table.clear(tbl)
end

local function applyBody()
    pcall(function()
        Rep.Remotes.ChangeCharacterBody:InvokeServer({
            123402086843885,
            100839513065432,
            78300682916056,
            86276701020724,
            78409653958165,
            15093053680
        })
    end)
end

local function playAnim(id, speed, priority)
    local char = LocalPlayer.Character
    if not char then return end

    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return end

    local anim = Instance.new("Animation")
    anim.AnimationId = "rbxassetid://"..id

    local track = hum:LoadAnimation(anim)
    track.Priority = priority or Enum.AnimationPriority.Action
    track:Play()

    if speed then
        track:AdjustSpeed(speed)
    end

    return track
end

------------------------------------------------
-- V1
------------------------------------------------

SkyboxTab:CreateToggle({
    Name = "V1",
    CurrentValue = false,
    Callback = function(v)
        if v then
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if not hum then return end

            saveBody(hum:GetAppliedDescription(), savedBody)

            task.wait(0.2)
            applyBody()

            task.wait(0.3)
            skyboxTrack = playAnim("70883871260184", 0.01, Enum.AnimationPriority.Action4)

            task.wait(0.5)
            rigidTrack = playAnim("3695333486", 0, Enum.AnimationPriority.Movement)

        else
            stopTracks(skyboxTrack, rigidTrack)
            task.wait(0.2)
            restoreBody(savedBody)
        end
    end
})

------------------------------------------------
-- V2 (FAST)
------------------------------------------------

SkyboxTab:CreateToggle({
    Name = "V2 (Flash)",
    CurrentValue = false,
    Callback = function(v)
        if v then
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if not hum then return end

            saveBody(hum:GetAppliedDescription(), savedFlashBody)

            task.wait(0.2)
            applyBody()

            task.wait(0.3)
            nukeFlashTrack = playAnim("70883871260184", 5, Enum.AnimationPriority.Action4)

            task.wait(0.3)
            flashRigidTrack = playAnim("3695333486", 0, Enum.AnimationPriority.Movement)

        else
            stopTracks(nukeFlashTrack, flashRigidTrack)
            task.wait(0.2)
            restoreBody(savedFlashBody)
        end
    end
})

------------------------------------------------
-- V4 (LOOP)
------------------------------------------------

local function ApplyBodyV4()
    pcall(function()
        Rep.Remotes.ChangeCharacterBody:InvokeServer({
            96655874457685,
            123402086843885,
            78300682916056,
            86276701020724,
            78409653958165,
            120668655481073
        })
    end)
end

local function PlayLoop()
    local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local hum = char:WaitForChild("Humanoid")

    local anim = Instance.new("Animation")
    anim.AnimationId = "rbxassetid://70883871260184"

    local track = hum:LoadAnimation(anim)
    track:Play()

    CurrentTrack = track
end

local function StopAll()
    LoopAnim = false

    if CurrentTrack then
        pcall(function()
            CurrentTrack:Stop()
        end)
    end

    pcall(function()
        Rep.Remotes.ResetCharacterAppearance:FireServer()
    end)

    task.wait(0.5)

    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.Health = 0
    end
end

SkyboxTab:CreateToggle({
    Name = "V4 (Loop)",
    CurrentValue = false,
    Callback = function(v)
        if not Initialized then
            Initialized = true
            return
        end

        if v then
            if LoopAnim then return end
            LoopAnim = true

            task.spawn(function()
                while LoopAnim do
                    PlayLoop()
                    task.wait(0.1)
                end
            end)

            task.delay(1.2, ApplyBodyV4)
        else
            StopAll()
        end
    end
})

local TeleportTab = Window:CreateTab("Teleport", 4483345998)

-- دالة TP
local function TP(x,y,z)
	local plr = game.Players.LocalPlayer
	if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
		plr.Character.HumanoidRootPart.CFrame = CFrame.new(x,y,z)
	end
end

-- دالة Spawn
local function TPSpawn()
	local spawn = workspace:FindFirstChildWhichIsA("SpawnLocation")
	local plr = game.Players.LocalPlayer
	
	if spawn and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
		plr.Character.HumanoidRootPart.CFrame = spawn.CFrame + Vector3.new(0,5,0)
	end
end

-- === اماكن اساسية ===
TeleportTab:CreateSection("📍 اماكن اساسية")

TeleportTab:CreateButton({
	Name = "🏠 البداية (Spawn)",
	Callback = function() TPSpawn() end
})

TeleportTab:CreateButton({
	Name = "🏥 المستشفى",
	Callback = function() TP(120,5,210) end
})

TeleportTab:CreateButton({
	Name = "🏫 المدرسة",
	Callback = function() TP(300,5,400) end
})

TeleportTab:CreateButton({
	Name = "🏢 البنك",
	Callback = function() TP(500,5,100) end
})

-- === بيوت ===
TeleportTab:CreateSection("🏡 بيوت")

TeleportTab:CreateButton({
	Name = "بيت 1",
	Callback = function() TP(250,5,300) end
})

TeleportTab:CreateButton({
	Name = "بيت 2",
	Callback = function() TP(400,5,150) end
})

TeleportTab:CreateButton({
	Name = "بيت 3",
	Callback = function() TP(600,5,250) end
})

TeleportTab:CreateButton({
	Name = "بيت فاخر",
	Callback = function() TP(800,5,500) end
})

-- === اماكن سرية ===
TeleportTab:CreateSection("🕵️ اماكن سرية")

TeleportTab:CreateButton({
	Name = "غرفة سرية",
	Callback = function() TP(-200,10,500) end
})

TeleportTab:CreateButton({
	Name = "كهف مخفي",
	Callback = function() TP(-500,20,800) end
})

TeleportTab:CreateButton({
	Name = "جزيرة سرية",
	Callback = function() TP(1200,5,1200) end
})

-- === اماكن عالية ===
TeleportTab:CreateSection("🌆 اماكن عالية")

TeleportTab:CreateButton({
	Name = "سطح مبنى",
	Callback = function() TP(600,100,600) end
})

TeleportTab:CreateButton({
	Name = "برج عالي",
	Callback = function() TP(900,200,900) end
})

-- === تنقل للاعبين ===
TeleportTab:CreateSection("👥 تنقل للاعبين")

for _,v in pairs(game.Players:GetPlayers()) do
	TeleportTab:CreateButton({
		Name = "Teleport to "..v.Name,
		Callback = function()
			if v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
				game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Character.HumanoidRootPart.CFrame
			end
		end
	})
end

local Window = Rayfield:CreateWindow({
   Name = "Electronics Center نسخ",
   LoadingTitle = "Skin Copier",
   LoadingSubtitle = "by ChatGPT",
   ConfigurationSaving = {
      Enabled = false
   }
})

local Tab4 = Window:CreateTab("نسخ سكنات", 10734952036)

-- Services
local Players = game:GetService("Players")
local Rep = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- Variables
local Target = nil
local copyType = "بروكهافن"

------------------------------------------------
-- FUNCTIONS
------------------------------------------------

local function Wear(id)
    pcall(function()
        Rep.Remotes.Wear:InvokeServer(tonumber(id))
    end)
end

local function RESETBLOCK()
    pcall(function()
        Rep.Remotes.ChangeCharacterBody:InvokeServer({0,0,0,0,0,0},"AllBlocky")
    end)
end

local function CopyClothing(desc)
    for _, id in ipairs({desc.Shirt, desc.Pants, desc.GraphicTShirt, desc.Face}) do
        if tonumber(id) and id ~= 0 then
            Wear(id)
            task.wait(0.1)
        end
    end
end

local function CopyAccessories(desc)
    for _, v in ipairs(desc:GetAccessories(true)) do
        if v.AssetId then
            Wear(v.AssetId)
            task.wait(0.1)
        end
    end
end

local function CopyBodyParts(desc)
    pcall(function()
        Rep.Remotes.ChangeCharacterBody:InvokeServer({
            desc.Torso,
            desc.RightArm,
            desc.LeftArm,
            desc.RightLeg,
            desc.LeftLeg,
            desc.Head
        },"Rayfield")
    end)
end

local function CopyAnimations(desc)
    for _, anim in ipairs({
        desc.IdleAnimation,
        desc.WalkAnimation,
        desc.RunAnimation,
        desc.JumpAnimation
    }) do
        if tonumber(anim) and anim ~= 0 then
            Wear(anim)
            task.wait(0.1)
        end
    end
end

------------------------------------------------
-- FIND PLAYER
------------------------------------------------

local function findPlayer(name)
    for _, p in pairs(Players:GetPlayers()) do
        if p.Name:lower():find(name:lower()) then
            return p
        end
    end
end

------------------------------------------------
-- UI
------------------------------------------------

Tab4:CreateInput({
    Name = "اسم اللاعب",
    PlaceholderText = "اكتب الاسم",
    RemoveTextAfterFocusLost = false,
    Callback = function(text)
        local plr = findPlayer(text)
        if plr then
            Target = plr
        end
    end,
})

Tab4:CreateDropdown({
    Name = "طريقة النسخ",
    Options = {"بروكهافن","سكن اساسي"},
    CurrentOption = {"بروكهافن"},
    Callback = function(opt)
        copyType = opt[1]
    end,
})

Tab4:CreateButton({
    Name = "نسخ (طريقة 1)",
    Callback = function()
        if not Target or not Target.Character then return end

        local THum = Target.Character:FindFirstChildOfClass("Humanoid")
        if not THum then return end

        local desc = THum:GetAppliedDescription()

        RESETBLOCK()
        task.wait(0.2)

        CopyAccessories(desc)
        CopyBodyParts(desc)
        CopyClothing(desc)
        CopyAnimations(desc)
    end
})

------------------------------------------------
-- DROPDOWN PLAYERS
------------------------------------------------

local function GetPlayers()
    local t = {}
    for _, p in ipairs(Players:GetPlayers()) do
        table.insert(t, p.Name)
    end
    return t
end

local PlayerDropdown = Tab4:CreateDropdown({
    Name = "اختيار لاعب (سريع)",
    Options = GetPlayers(),
    CurrentOption = {},
    Callback = function(opt)
        Target = Players:FindFirstChild(opt[1])
    end,
})

Players.PlayerAdded:Connect(function()
    PlayerDropdown:Refresh(GetPlayers())
end)

Players.PlayerRemoving:Connect(function()
    PlayerDropdown:Refresh(GetPlayers())
end)

------------------------------------------------
-- BUTTON V2
------------------------------------------------

Tab4:CreateButton({
    Name = "نسخ (طريقة 2)",
    Callback = function()
        if not Target or not Target.Character then return end

        local TH = Target.Character:FindFirstChildOfClass("Humanoid")
        if not TH then return end

        local desc = TH:GetAppliedDescription()

        RESETBLOCK()
        task.wait(0.2)

        -- لبس ملابس
        CopyClothing(desc)

        -- اكسسوارات
        CopyAccessories(desc)

        -- جسم
        CopyBodyParts(desc)

        -- انيميشن
        CopyAnimations(desc)

        -- لون
        local colors = Target.Character:FindFirstChild("Body Colors")
        if colors then
            Rep.Remotes.ChangeBodyColor:FireServer(tostring(colors.HeadColor))
        end
    end
})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local TabBaby = Window:CreateTab("الاطفال", 10709769732)

local chasingplayer = nil
local SelectedGender = "BabyBoy"

-- تحديث قائمة اللاعبين
local function getPlayersList()
    local t = {}
    for _,p in ipairs(Players:GetPlayers()) do
        table.insert(t, p.Name)
    end
    return t
end

-- Dropdown اللاعب (مهم Value[1])
local playerDropdown = TabBaby:CreateDropdown({
    Name = "اختيار اللاعب",
    Options = getPlayersList(),
    CurrentOption = {},
    Callback = function(v)
        chasingplayer = v[1] -- 🔥 اهم تصليح
        print("Target:", chasingplayer)
    end
})

-- تحديث
TabBaby:CreateButton({
    Name = "تحديث القائمة",
    Callback = function()
        playerDropdown:Refresh(getPlayersList())
    end
})

-- اختيار الطفل
TabBaby:CreateDropdown({
    Name = "نوع الطفل",
    Options = {"ولد","بنت"},
    CurrentOption = {"ولد"},
    Callback = function(v)
        SelectedGender = (v[1] == "ولد") and "BabyBoy" or "BabyGirl"
    end
})

-- Spawn طفل
TabBaby:CreateButton({
    Name = "سباون طفل",
    Callback = function()
        local Remote = game:GetService("ReplicatedStorage"):FindFirstChild("RE")
        if Remote then
            Remote = Remote:FindFirstChild("1Bab1yFollo1w")
            if Remote then
                Remote:FireServer("CharacterFollowSpawnPlayer", SelectedGender)
            end
        end
    end
})

-- إرسال الطفل
TabBaby:CreateButton({
    Name = "ارسال الطفل",
    Callback = function()
        if not chasingplayer then return end

        local myChar = workspace:FindFirstChild(LocalPlayer.Name)
        local target = workspace:FindFirstChild(chasingplayer)

        if not (myChar and target and myChar:FindFirstChild("FollowCharacter")) then return end

        local follow = myChar.FollowCharacter
        follow.Parent = target

        if getgenv().ChildLoop then
            getgenv().ChildLoop:Disconnect()
        end

        getgenv().ChildLoop = RunService.Heartbeat:Connect(function()
            local hrp = target:FindFirstChild("HumanoidRootPart")
            if hrp and follow:FindFirstChild("Torso") then
                follow.Torso.BodyPosition.Position = hrp.Position
                follow.Torso.BodyGyro.CFrame = hrp.CFrame
            end
        end)
    end
})

-- بانج امامي
TabBaby:CreateButton({
    Name = "بانج امامي",
    Callback = function()
        if not chasingplayer then return end

        local myChar = workspace:FindFirstChild(LocalPlayer.Name)
        local target = workspace:FindFirstChild(chasingplayer)

        if not (myChar and target and myChar:FindFirstChild("FollowCharacter")) then return end

        local follow = myChar.FollowCharacter
        local hrp = target:FindFirstChild("HumanoidRootPart")

        if not hrp then return end

        follow.Parent = workspace

        if getgenv().ChildLoop then
            getgenv().ChildLoop:Disconnect()
        end

        getgenv().ChildLoop = RunService.Heartbeat:Connect(function()
            if not (hrp and follow:FindFirstChild("Torso")) then return end

            local pos1 = hrp.Position + hrp.CFrame.LookVector * -0.5
            local pos2 = hrp.Position + hrp.CFrame.LookVector * 3

            local t = math.abs(math.sin(tick()*3))
            local pos = pos1:Lerp(pos2, t)

            follow.Torso.BodyPosition.Position = pos
            follow.Torso.BodyGyro.CFrame = CFrame.lookAt(follow.Torso.Position, hrp.Position)
        end)
    end
})

-- بانج خلفي
TabBaby:CreateButton({
    Name = "بانج خلفي",
    Callback = function()
        if not chasingplayer then return end

        local myChar = workspace:FindFirstChild(LocalPlayer.Name)
        local target = workspace:FindFirstChild(chasingplayer)

        if not (myChar and target and myChar:FindFirstChild("FollowCharacter")) then return end

        local follow = myChar.FollowCharacter
        local hrp = target:FindFirstChild("HumanoidRootPart")

        if not hrp then return end

        follow.Parent = workspace

        if getgenv().ChildLoop then
            getgenv().ChildLoop:Disconnect()
        end

        getgenv().ChildLoop = RunService.Heartbeat:Connect(function()
            local pos1 = hrp.Position - hrp.CFrame.LookVector * 3
            local pos2 = hrp.Position + hrp.CFrame.LookVector * 0.5

            local t = math.abs(math.sin(tick()*3))
            local pos = pos1:Lerp(pos2, t)

            follow.Torso.BodyPosition.Position = pos
            follow.Torso.BodyGyro.CFrame = CFrame.lookAt(follow.Torso.Position, hrp.Position)
        end)
    end
})

-- ارجاع الطفل
TabBaby:CreateButton({
    Name = "ارجاع الطفل",
    Callback = function()
        if getgenv().ChildLoop then
            getgenv().ChildLoop:Disconnect()
            getgenv().ChildLoop = nil
        end

        local Remote = game:GetService("ReplicatedStorage"):FindFirstChild("RE")
        if Remote then
            Remote = Remote:FindFirstChild("1Bab1yFollo1w")
            if Remote then
                Remote:FireServer("DeleteFollowCharacter")
                Remote:FireServer("CharacterFollowSpawnPlayer", SelectedGender)
            end
        end
    end
})

-- مشاهدة لاعب
TabBaby:CreateToggle({
    Name = "مشاهدة اللاعب",
    CurrentValue = false,
    Callback = function(v)
        local Camera = workspace.CurrentCamera

        if v then
            if not chasingplayer then return end

            getgenv().CamLoop = RunService.Heartbeat:Connect(function()
                local target = Players:FindFirstChild(chasingplayer)
                if target and target.Character then
                    Camera.CameraSubject = target.Character:FindFirstChild("Humanoid")
                end
            end)
        else
            if getgenv().CamLoop then
                getgenv().CamLoop:Disconnect()
                getgenv().CamLoop = nil
            end

            if LocalPlayer.Character then
                Camera.CameraSubject = LocalPlayer.Character:FindFirstChild("Humanoid")
            end
        end
    end
})

local TabCamera = Window:CreateTab("الكاميرا", 10709789686)

TabCamera:CreateSection("قفل الكاميرا")

local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local CamDistance = 10
local CamHeight = 5
local CamTilt = 0
local CamLower = 0
local CamLocked = false
local SmoothSpeed = 0.15

local CamPosition = nil
local CamLookAt = nil

-- تحديث الكاميرا
local function updateCamera()
	if CamLocked and CamPosition and CamLookAt then
		local offset = Vector3.new(0, CamHeight - CamLower, CamDistance)

		local target = CFrame.new(CamPosition + offset, CamLookAt)
			* CFrame.Angles(math.rad(CamTilt), 0, 0)

		Camera.CameraType = Enum.CameraType.Scriptable
		Camera.CFrame = Camera.CFrame:Lerp(target, SmoothSpeed)
	end
end

RunService.RenderStepped:Connect(updateCamera)

-- بعد الكاميرا
TabCamera:CreateSlider({
	Name = "بعد الكاميرا",
	Range = {1, 50},
	Increment = 1,
	CurrentValue = CamDistance,
	Callback = function(v)
		CamDistance = v
	end
})

-- ارتفاع
TabCamera:CreateSlider({
	Name = "ارتفاع الكاميرا",
	Range = {-50, 50},
	Increment = 1,
	CurrentValue = CamHeight,
	Callback = function(v)
		CamHeight = v
	end
})

-- انحناء
TabCamera:CreateSlider({
	Name = "انحناء الكاميرا",
	Range = {-90, 90},
	Increment = 1,
	CurrentValue = CamTilt,
	Callback = function(v)
		CamTilt = v
	end
})

-- نزول
TabCamera:CreateSlider({
	Name = "نزول الكاميرا",
	Range = {-50, 50},
	Increment = 1,
	CurrentValue = CamLower,
	Callback = function(v)
		CamLower = v
	end
})

-- قفل الكاميرا (مصحح قوي)
TabCamera:CreateToggle({
	Name = "قفل الكاميرا",
	CurrentValue = false,
	Callback = function(state)
		CamLocked = state

		if state then
			local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
			local hrp = char:WaitForChild("HumanoidRootPart")

			task.spawn(function()
				while CamLocked do
					if hrp then
						local forward = hrp.CFrame.LookVector
						CamPosition = hrp.Position - forward * CamDistance
						CamLookAt = hrp.Position
					end
					task.wait()
				end
			end)

		else
			Camera.CameraType = Enum.CameraType.Custom
			CamPosition = nil
			CamLookAt = nil
		end
	end
})

local BatTab = Window:CreateTab("البيوت", 10709782939)

local SelectHouse = nil

-- جلب البيوت
local function getHouseList()
    local t = {}
    local lots = workspace:FindFirstChild("001_Lots")
    if lots then
        for _,h in ipairs(lots:GetChildren()) do
            if h:IsA("Model") and h.Name ~= "For Sale" then
                table.insert(t, h.Name)
            end
        end
    end
    return t
end

-- Dropdown (مصحح)
local dropdown = BatTab:CreateDropdown({
   Name = "اختيار البيت",
   Options = getHouseList(),
   CurrentOption = {},
   Callback = function(v)
        SelectHouse = v[1] -- 🔥 اهم تصليح
        print("Selected:", SelectHouse)
   end,
})

-- تحديث
BatTab:CreateButton({
   Name = "تحديث البيوت",
   Callback = function()
        dropdown:Refresh(getHouseList())
   end,
})

-- تحقق من الاختيار
local function getHouse()
    if not SelectHouse then
        Rayfield:Notify({
            Title = "خطأ",
            Content = "اختار بيت اول",
            Duration = 3
        })
        return nil
    end

    local lots = workspace:FindFirstChild("001_Lots")
    if not lots then return nil end

    return lots:FindFirstChild(SelectHouse)
end

-- TP للبيت
BatTab:CreateButton({
   Name = "TP للبيت",
   Callback = function()
        local h = getHouse()
        if h and game.Players.LocalPlayer.Character then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame =
                CFrame.new(h.WorldPivot.Position)
        end
   end,
})

-- TP للخزنة
BatTab:CreateButton({
   Name = "TP للخزنة",
   Callback = function()
        local h = getHouse()
        if h and h:FindFirstChild("HousePickedByPlayer") then
            local safe = h.HousePickedByPlayer.HouseModel:FindFirstChild("001_Safe")
            if safe then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame =
                    CFrame.new(safe.WorldPivot.Position)
            end
        end
   end,
})

-- Noclip باب
BatTab:CreateToggle({
   Name = "اختراق الباب",
   CurrentValue = false,
   Callback = function(v)
        local h = getHouse()
        if h and h:FindFirstChild("HousePickedByPlayer") then
            local doors = h.HousePickedByPlayer.HouseModel:FindFirstChild("001_HouseDoors")
            if doors and doors:FindFirstChild("HouseDoorFront") then
                for _,p in ipairs(doors.HouseDoorFront:GetChildren()) do
                    if p:IsA("BasePart") then
                        p.CanCollide = not v
                    end
                end
            end
        end
   end,
})

-- سبام الجرس (مصحح)
BatTab:CreateToggle({
   Name = "سبام الجرس",
   CurrentValue = false,
   Callback = function(v)
        getgenv().bell = v
        task.spawn(function()
            while getgenv().bell do
                local h = getHouse()
                if h and h:FindFirstChild("HousePickedByPlayer") then
                    local bell = h.HousePickedByPlayer.HouseModel:FindFirstChild("001_DoorBell")
                    if bell and bell:FindFirstChild("TouchBell") then
                        pcall(function()
                            fireclickdetector(bell.TouchBell.ClickDetector)
                        end)
                    end
                end
                task.wait(0.5)
            end
        end)
   end,
})

-- إزالة الباند (مضمون)
BatTab:CreateButton({
   Name = "حذف الباند",
   Callback = function()
        local count = 0
        for _,v in pairs(workspace:GetDescendants()) do
            if string.find(v.Name, "BannedBlock") then
                pcall(function()
                    v:Destroy()
                    count += 1
                end)
            end
        end

        Rayfield:Notify({
            Title = "تم",
            Content = "انحذف "..count.." باند",
            Duration = 4
        })
   end,
})

-- ريموت
local RE = game:GetService("ReplicatedStorage"):FindFirstChild("RE")
local Remote = RE and RE:FindFirstChild("1Player1sHous1e")

-- سبام كراج
BatTab:CreateToggle({
   Name = "سبام الكراج",
   CurrentValue = false,
   Callback = function(v)
        getgenv().garage = v
        task.spawn(function()
            while getgenv().garage do
                if Remote then
                    Remote:FireServer("GarageDoor")
                end
                task.wait(0.5)
            end
        end)
   end,
})

-- تلوين البيت (مصحح)
BatTab:CreateToggle({
   Name = "تلوين البيت",
   CurrentValue = false,
   Callback = function(v)
        getgenv().rainbow = v
        task.spawn(function()
            local t = 0
            while getgenv().rainbow do
                if Remote then
                    Remote:FireServer("ColorPickHouse", Color3.fromHSV(t%1,1,1))
                end
                t += 0.02
                task.wait(0.1)
            end
        end)
   end,
})



------------------------------------------------
-- INFO TAB
------------------------------------------------

local InfoTab = Window:CreateTab("Info", 4483345998)

InfoTab:CreateParagraph({
Title = "Script",
Content = "Chaos Troll Hub"
})

InfoTab:CreateButton({
   Name = "Rejoin Server",
   Callback = function()
      TeleportService:Teleport(game.PlaceId, LocalPlayer)
   end
})

------------------------------------------------
-- PLAYER TAB
------------------------------------------------

local PlayerTab = Window:CreateTab("Player", 4483345998)

PlayerTab:CreateSlider({
   Name = "Speed",
   Range = {16,200},
   Increment = 1,
   CurrentValue = 16,
   Callback = function(Value)
      LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end
})

PlayerTab:CreateSlider({
   Name = "Jump Power",
   Range = {50,200},
   Increment = 1,
   CurrentValue = 50,
   Callback = function(Value)
      LocalPlayer.Character.Humanoid.JumpPower = Value
   end
})

------------------------------------------------
-- TROLL TAB
------------------------------------------------

local TrollTab = Window:CreateTab("Troll", 13364900349)

------------------------------------------------
-- Black Hole
------------------------------------------------

TrollTab:CreateSection("Black Hole")

TrollTab:CreateButton({
   Name = "Black Hole",
   Callback = function()

local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

local angle = 1
local radius = 10

local character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

local Folder = Instance.new("Folder", Workspace)
local Part = Instance.new("Part", Folder)
local Attachment1 = Instance.new("Attachment", Part)

Part.Anchored = true
Part.CanCollide = false
Part.Transparency = 1

local function ForcePart(v)
	if v:IsA("BasePart") and not v.Anchored then

		local Torque = Instance.new("Torque", v)
		local AlignPosition = Instance.new("AlignPosition", v)
		local Attachment2 = Instance.new("Attachment", v)

		Torque.Torque = Vector3.new(1000000,1000000,1000000)

		AlignPosition.MaxForce = math.huge
		AlignPosition.MaxVelocity = math.huge
		AlignPosition.Attachment0 = Attachment2
		AlignPosition.Attachment1 = Attachment1

	end
end

for _,v in pairs(Workspace:GetDescendants()) do
	ForcePart(v)
end

RunService.RenderStepped:Connect(function()

	angle = angle + math.rad(2)

	local X = math.cos(angle) * radius
	local Z = math.sin(angle) * radius

	Attachment1.WorldCFrame =
	humanoidRootPart.CFrame * CFrame.new(X,0,Z)

end)

   end
})

------------------------------------------------
-- Bring Parts
------------------------------------------------

local TargetPlayer = ""

TrollTab:CreateSection("Bring Parts")

TrollTab:CreateInput({
   Name = "Player Name",
   PlaceholderText = "Enter Player",
   RemoveTextAfterFocusLost = false,
   Callback = function(Text)
      TargetPlayer = Text
   end
})

TrollTab:CreateButton({
   Name = "Bring Parts",
   Callback = function()

local player = Players:FindFirstChild(TargetPlayer)

if player then

local hrp = player.Character.HumanoidRootPart

for _,v in pairs(workspace:GetDescendants()) do

if v:IsA("BasePart") and not v.Anchored then
	v.CFrame = hrp.CFrame
end

end

end

   end
})

------------------------------------------------
-- Invisible
------------------------------------------------

TrollTab:CreateSection("Invisible")

TrollTab:CreateButton({
   Name = "Become Invisible",
   Callback = function()

local args = {
	[1] = {
		[1] = 102344834840946,
		[2] = 70400527171038,
		[3] = 0,
		[4] = 0,
		[5] = 0,
		[6] = 0
	}
}

game:GetService("ReplicatedStorage")
:WaitForChild("Remotes")
:WaitForChild("ChangeCharacterBody")
:InvokeServer(unpack(args))

   end
})

local MainTab = Window:CreateTab("Main & RGB", 4483362458) 
local TrollTab = Window:CreateTab("Troll Players", 131153193945220)

--- [ القسم الأول: Main & RGB ] ---

MainTab:CreateSection("Avatar RGB")

local colors = { "Bright red", "Lime green", "Bright blue", "Bright yellow", "Bright cyan", "Hot pink", "Royal purple" }
local rgbEnabled = false

local function changeColor(color)
    local args = { color }
    local remote = game:GetService("ReplicatedStorage"):WaitForChild("Remotes", 5):WaitForChild("ChangeBodyColor", 5)
    if remote then remote:FireServer(unpack(args)) end
end

MainTab:CreateToggle({
   Name = "RGB Character",
   CurrentValue = false,
   Flag = "RGBChar",
   Callback = function(Value)
      rgbEnabled = Value
      task.spawn(function()
          while rgbEnabled do
              for _, color in ipairs(colors) do
                  if not rgbEnabled then break end
                  changeColor(color)
                  task.wait(0.5)
              end
          end
      end)
   end,
})

MainTab:CreateSection("Cabelo RGB")
local hairColors = {
    Color3.new(1, 1, 0), Color3.new(0, 0, 1), Color3.new(1, 0, 1), Color3.new(1, 1, 1),
    Color3.new(0, 1, 0), Color3.new(0.5, 0, 1), Color3.new(1, 0.647, 0), Color3.new(0, 1, 1)
}
local hairActive = false

MainTab:CreateToggle({
   Name = "Cabelo RGB",
   CurrentValue = false,
   Flag = "HairRGB",
   Callback = function(Value)
      hairActive = Value
      task.spawn(function()
          local i = 1
          while hairActive do
              local args = { [1] = "ChangeHairColor2", [2] = hairColors[i] }
              local re = game:GetService("ReplicatedStorage"):WaitForChild("RE", 5):WaitForChild("1Max1y", 5)
              if re then re:FireServer(unpack(args)) end
              task.wait(0.1)
              i = i % #hairColors + 1
          end
      end)
   end,
})

MainTab:CreateSection("Anti Sit")
local antiSitEnabled = false
local sitConnections = {}

MainTab:CreateToggle({
   Name = "Anti Sit",
   CurrentValue = false,
   Flag = "AntiSit",
   Callback = function(Value)
      antiSitEnabled = Value
      local player = game.Players.LocalPlayer
      
      if Value then
          local function prevent(humanoid)
              if humanoid then
                  humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
                  table.insert(sitConnections, humanoid.StateChanged:Connect(function(_, newState)
                      if newState == Enum.HumanoidStateType.Seated then
                          humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
                      end
                  end))
              end
          end
          
          if player.Character then prevent(player.Character:FindFirstChildOfClass("Humanoid")) end
          table.insert(sitConnections, player.CharacterAdded:Connect(function(char)
              prevent(char:WaitForChild("Humanoid"))
          end))
      else
          for _, v in ipairs(sitConnections) do v:Disconnect() end
          sitConnections = {}
          local hum = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
          if hum then hum:SetStateEnabled(Enum.HumanoidStateType.Seated, true) end
      end
   end,
})

--- [ القسم الثاني: Troll Players ] ---

local selectedPlayerName = nil
local methodKill = "Bus"

TrollTab:CreateSection("Selecionar Alvo")

local function getPlayerList()
    local list = {}
    for _, p in ipairs(game.Players:GetPlayers()) do
        if p ~= game.Players.LocalPlayer then table.insert(list, p.Name) end
    end
    return list
end

local PlayerDropdown = TrollTab:CreateDropdown({
   Name = "Selecionar Jogador",
   Options = getPlayerList(),
   CurrentOption = "",
   Flag = "TargetPlayer",
   Callback = function(Option)
      selectedPlayerName = Option
      getgenv().Target = Option
   end,
})

TrollTab:CreateButton({
   Name = "Atualizar Lista",
   Callback = function()
      PlayerDropdown:Refresh(getPlayerList(), true)
   end,
})

TrollTab:CreateSection("Ações")

TrollTab:CreateButton({
   Name = "Teleportar ao Player",
   Callback = function()
      if selectedPlayerName then
          local target = game.Players:FindFirstChild(selectedPlayerName)
          if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
              game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame
          end
      end
   end,
})

TrollTab:CreateSection("Métodos de Troll")

TrollTab:CreateDropdown({
   Name = "Método de Ataque",
   Options = {"Bus", "Couch", "Couch BETA"},
   CurrentOption = "Bus",
   Callback = function(Option)
      methodKill = Option
   end,
})

TrollTab:CreateButton({
   Name = "Executar: Matar Player",
   Callback = function()
      if not selectedPlayerName then return end
      if methodKill == "Couch" then
          -- KillPlayerCouch() -- تأكد أن الدوال معرفة في السكريبت
      elseif methodKill == "Couch BETA" then
          -- KillWithCouch()
      else
          -- كود الباص (Bus) كما في ملفك الأصلي
      end
   end,
})

TrollTab:CreateButton({
   Name = "Executar: Puxar Player",
   Callback = function()
       -- وظيفة سحب اللاعب (Bring)
   end,
})

Rayfield:Notify({
   Title = "Script Loaded",
   Content = "O sistema Rayfield foi iniciado com sucesso!",
   Duration = 5,
   Image = 4483362458,
})

local MainTab = Window:CreateTab("Main", 4483362458)

------------------------------------------------
-- ESP
------------------------------------------------

MainTab:CreateSection("↳ ESP")

MainTab:CreateToggle({
   Name = "ESP",
   CurrentValue = false,
   Callback = function(Value)
      if Value then
         ESP.Initialize()
         ESP.Update()
      else
         ESP.Cleanup()
      end
   end
})

------------------------------------------------
-- Hitbox
------------------------------------------------

MainTab:CreateSection("↳ Hitbox")

getgenv().hitboxEnabled = false

MainTab:CreateToggle({
   Name = "Hitbox Expander",
   CurrentValue = false,
   Callback = function(Value)

      getgenv().hitboxEnabled = Value

      for _,npc in pairs(workspace:GetDescendants()) do
         if npc:FindFirstChild("Humanoid") and npc:FindFirstChild("HumanoidRootPart") then

            local part = npc.HumanoidRootPart

            if Value then
               part.Size = Vector3.new(15,15,15)
               part.Transparency = 0.85
               part.Material = Enum.Material.ForceField
               part.Color = Color3.fromRGB(255,0,0)
               part.CanCollide = false
            else
               part.Size = Vector3.new(2,2,1)
               part.Transparency = 1
               part.Material = Enum.Material.Plastic
            end

         end
      end

   end
})

------------------------------------------------
-- Kill Aura
------------------------------------------------

MainTab:CreateSection("↳ Kill Aura")

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local ShootRemote = ReplicatedStorage.Remotes.Weapon.Shoot
local ReloadRemote = ReplicatedStorage.Remotes.Weapon.Reload

local AutoHeadshotEnabled = false
local SEARCH_RADIUS = 1000

task.spawn(function()

   while task.wait(0.1) do

      if AutoHeadshotEnabled then

         for _,npc in pairs(workspace:GetDescendants()) do

            if npc:FindFirstChild("Humanoid") and npc:FindFirstChild("Head") then

               local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")

               if tool then

                  ShootRemote:FireServer(workspace:GetServerTimeNow(), tool)
                  ReloadRemote:FireServer(workspace:GetServerTimeNow(), tool)

               end

            end

         end

      end

   end

end)

MainTab:CreateToggle({
   Name = "Gun Kill Aura",
   CurrentValue = false,
   Callback = function(Value)
      AutoHeadshotEnabled = Value
   end
})

MainTab:CreateSlider({
   Name = "Kill Aura Radius",
   Range = {100,2000},
   Increment = 50,
   CurrentValue = 1000,
   Callback = function(Value)
      SEARCH_RADIUS = Value
   end
})

------------------------------------------------
-- Melee
------------------------------------------------

MainTab:CreateSection("↳ Melee")

local autoClickConnection

MainTab:CreateToggle({
   Name = "Tool Auto Click",
   CurrentValue = false,
   Callback = function(Value)

      local RunService = game:GetService("RunService")
      local player = game.Players.LocalPlayer

      if Value then

         autoClickConnection = RunService.RenderStepped:Connect(function()

            local tool = player.Character and player.Character:FindFirstChildOfClass("Tool")

            if tool then
               tool:Activate()
            end

         end)

      else

         if autoClickConnection then
            autoClickConnection:Disconnect()
         end

      end

   end
})

-- 🌟 Darkness Hub - سكربت كامل ومصحح لجميع التبويبات 🌟

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local RepStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local player = Players.LocalPlayer

-- ======== تبويب الموارد 💎 ========
local ResourcesTab = Window:CreateTab("الموارد 💎", 4483362458)

ResourcesTab:CreateParagraph({
    Title = "معلومات",
    Content = "بـالـتـحـديـثـات الـقـادمـة سـيـتـم اضـافـة الـاكـثـر\nbom dia meus manos"
})

-- الكرستال
local function pickItem(tool, item)
    local args = {tool, item}
    RepStorage.RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))
end

ResourcesTab:CreateButton({Name="كـرسـتـال / 1", Callback=function() pickItem("PickingTools","Crystal") end})
ResourcesTab:CreateButton({Name="كـرسـتـال / 2", Callback=function() pickItem("PickingTools","Crystals") end})
ResourcesTab:CreateButton({Name="مادري شنو", Callback=function() pickItem("PickingTools","Taser") end})
ResourcesTab:CreateButton({Name="اخـذ صـنـدوق", Callback=function() pickItem("PickingTools","Box") end})
ResourcesTab:CreateButton({Name="اخذ جيس ورقي", Callback=function() pickItem("PickingTools","Paperbag") end})

-- قسم اشـيـاء تبين بس لك
ResourcesTab:CreateSection("اشـيـاء تـبـيـن بـس لـك")
ResourcesTab:CreateButton({Name="يـضـرب راچـدي", Callback=function() loadstring(game:HttpGet("http://pastefy.app/GvnHVjT5/raw",true))() end})
ResourcesTab:CreateButton({Name="الـتـحـريـك الـذهـنـي", Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/SAZXHUB/Control-update/main/README.md",true))() end})
ResourcesTab:CreateButton({Name="f3x", Callback=function() loadstring(game:GetObjects("rbxassetid://6695644299")[1].Source)() end})
ResourcesTab:CreateButton({Name="مـعـدات الـبـنـاء", Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/err0r129/PqpHadesBlair/main/Bao.lua"))() end})
ResourcesTab:CreateButton({Name="الـتـنـقـل", Callback=function() loadstring(game:HttpGet("https://raw.githubusercontent.com/err0r129/KptHadesBlair/main/Bao.lua"))() end})

-- قسم موارد البنك
ResourcesTab:CreateSection("مـوارد الـبـنـك")
ResourcesTab:CreateButton({Name="حـقـيـبـة بـتـكـويـن", Callback=function() pickItem("PickingTools","DuffleBagBitcoin") end})
ResourcesTab:CreateButton({Name="حـقـيـبـة الـالـمـاس", Callback=function() pickItem("PickingTools","DuffleBagDiamonds") end})
ResourcesTab:CreateButton({Name="حـقـيـبـة الـذهـب", Callback=function() pickItem("PickingTools","DuffleBagGold") end})
ResourcesTab:CreateButton({Name="بـطـاقـة جـاتـا كـي كـارد", Callback=function() pickItem("PickingTools","BankGateKey") end})
ResourcesTab:CreateButton({Name="بـطـاقـة جـاتـا كـي كـارد بـيـضـاء", Callback=function() pickItem("PickingTools","KeyCardWhite") end})

-- ======== تبويب البيت 🏠 ========
local HouseTab = Window:CreateTab("البيت 🏠", 4483362458)

HouseTab:CreateParagraph({Title="معلومات", Content="هنا تقدر تشيل الطرد"})
HouseTab:CreateInput({Name="اسم البيت", PlaceholderText="اكتب اسمك اهنا", RemoveTextAfterFocusLost=false,
    Callback=function(value)
        RepStorage:WaitForChild("RE"):FindFirstChild("1RPHous1eEven1t"):FireServer("BusinessName", value)
    end})

-- الغاء الحظر
local isUnbanActive = false
HouseTab:CreateToggle({Name="الغاء حظر عن بيت", CurrentValue=false,
    Callback=function(state)
        isUnbanActive = state
        if state then
            task.spawn(function()
                while isUnbanActive do
                    for _, v in pairs(Workspace:WaitForChild("001_Lots"):GetDescendants()) do
                        if string.find(v.Name,"BannedBlock") then
                            v:Destroy()
                        end
                    end
                    task.wait(1)
                end
            end)
        end
    end})

-- اوامر البيت
HouseTab:CreateSection("اوامر البيت")
HouseTab:CreateButton({Name="فتح / غلق الكراج", Callback=function()
    RepStorage:WaitForChild("RE"):WaitForChild("1Player1sHous1e"):FireServer("GarageDoor")
end})
HouseTab:CreateButton({Name="فتح / غلق الشباك", Callback=function()
    RepStorage:WaitForChild("RE"):WaitForChild("1Player1sHous1e"):FireServer("Curtains")
end})
HouseTab:CreateButton({Name="احذف بيتك", Callback=function()
    RepStorage:WaitForChild("RE"):WaitForChild("1Player1sHous1eChoic1e"):FireServer("PlayerSellHouse")
end})
HouseTab:CreateButton({Name="فتح / قفل الباب", Callback=function()
    RepStorage:WaitForChild("RE"):WaitForChild("1Player1sHous1e"):FireServer("LockDoors")
end})

-- تغيير ألوان البيت 🌈
local rainbowActive = false
HouseTab:CreateToggle({Name="تغيير الوان بيتك 🌈", CurrentValue=false,
    Callback=function(state)
        rainbowActive = state
        if state then
            task.spawn(function()
                local colors = {Color3.fromRGB(255,0,0), Color3.fromRGB(255,127,0), Color3.fromRGB(255,255,0),
                                Color3.fromRGB(0,255,0), Color3.fromRGB(0,0,255), Color3.fromRGB(75,0,130),
                                Color3.fromRGB(148,0,211)}
                local remote = RepStorage:WaitForChild("RE"):WaitForChild("1Player1sHous1e")
                while rainbowActive do
                    for _, color in ipairs(colors) do
                        if not rainbowActive then break end
                        remote:FireServer("ColorPickHouse", color)
                        task.wait(0.5)
                    end
                end
            end)
        end
    end})

-- ======== تبويب الماب 🌍 ========
local MapTab = Window:CreateTab("الماب 🌍", 4483362458)
MapTab:CreateSection("تدمير الماب")
MapTab:CreateButton({Name="تفعيل التدمير", Callback=function() Workspace:ClearAllChildren() end})
MapTab:CreateButton({Name="تدمير البيوت", Callback=function()
    local housesFolder = Workspace:FindFirstChild("Houses")
    if housesFolder then
        for _, house in pairs(housesFolder:GetChildren()) do house:Destroy() end
    end
end})
MapTab:CreateButton({Name="تدمير كل شي مع استثناء Baseplate + Camera", Callback=function()
    for _, obj in pairs(Workspace:GetChildren()) do
        if obj.Name ~= "Baseplate" and obj.Name ~= "Camera" then obj:Destroy() end
    end
end})

-- ======== تبويب الأسماء ✨ ========
local NameTab = Window:CreateTab("الأسماء ✨", 4483362458)

-- الاسم
local isNameActive = false
NameTab:CreateSection("الاسم")
NameTab:CreateInput({Name="الاسم", PlaceholderText="ضع الاسم", RemoveTextAfterFocusLost=false,
    Callback=function(value)
        RepStorage:WaitForChild("RE"):FindFirstChild("1RPNam1eTex1t"):FireServer("RolePlayName", value)
    end})
NameTab:CreateToggle({Name="تلوين الاسم 🌈", CurrentValue=false,
    Callback=function(state) isNameActive = state end})

-- البايو
local isBioActive = false
NameTab:CreateSection("البايو")
NameTab:CreateInput({Name="البايو", PlaceholderText="ضع البايو", RemoveTextAfterFocusLost=false,
    Callback=function(value)
        RepStorage:WaitForChild("RE"):FindFirstChild("1RPNam1eTex1t"):FireServer("RolePlayBio", value)
    end})
NameTab:CreateToggle({Name="تلوين البايو 🌈", CurrentValue=false,
    Callback=function(state) isBioActive = state end})

-- حلقة RGB الاسم والبايو
task.spawn(function()
    local colors = {Color3.fromRGB(255,0,0), Color3.fromRGB(0,255,0), Color3.fromRGB(0,0,255),
                    Color3.fromRGB(255,255,0), Color3.fromRGB(255,0,255), Color3.fromRGB(0,255,255),
                    Color3.fromRGB(255,165,0), Color3.fromRGB(128,0,128), Color3.fromRGB(255,20,147)}
    while true do
        if isNameActive then
            RepStorage:WaitForChild("RE"):FindFirstChild("1RPNam1eColo1r"):FireServer("PickingRPNameColor", colors[math.random(#colors)])
        end
        if isBioActive then
            RepStorage:WaitForChild("RE"):FindFirstChild("1RPNam1eColo1r"):FireServer("PickingRPBioColor", colors[math.random(#colors)])
        end
        task.wait(0.7)
    end
end)

-- ======== تبويب الجيم باسات ========
local GamepassTab = Window:CreateTab("الجيم باسات", 4483362458)
GamepassTab:CreateSection("مـلـحـوضـة : تـضـهـر فـقـط لـك")
GamepassTab:CreateParagraph({Title="تنبيه", Content="هذه الجيم باسات تظهر لك فقط"})

local bag = player:FindFirstChild("PlayersBag")
if not bag then warn("PlayersBag غير موجود!") end

local notificationLib
pcall(function() notificationLib = loadstring(game:HttpGet("https://pastefy.app/nXmxy6M0/raw"))() end)
local function Notify(text, icon)
    if notificationLib and notificationLib.notification then
        notificationLib.notification:message{ Name="Darkness Hub", Description=text, Icon=icon }
    end
end

local function CreatePassButton(name, valueName, message, icon)
    GamepassTab:CreateButton({
        Name=name,
        Callback=function()
            local value = bag:FindFirstChild(valueName)
            if value and value:IsA("BoolValue") then
                value.Value = true
                Notify(message, icon)
            else warn(valueName.." غير موجود او ليس BoolValue") end
        end
    })
end

-- Gamepass buttons
CreatePassButton("اخـذ VIP", "VIP", "Got Vip Gamepass!", 85102932341647)
CreatePassButton("اخـذ Premium", "SilverPass", "Got Premium Gamepass!", 100893456751976)
CreatePassButton("اخـذ SPEED GAMEPASS", "SpeedPass200", "Got Speed Gamepass!", 127553905855586)
CreatePassButton("اخـذ MUSIC", "MusicPass", "Got Music Gamepass!", 77765073982300)
CreatePassButton("اخـذ HORSE", "HorsePass", "Got Horse Gamepass!", 127553905855586)
CreatePassButton("اخـذ VEHICLEPACK", "VehiclePackPass", "Got VehiclePack Gamepass!", 127553905855586)
CreatePassButton("اخـذ Mansion Gamepass", "MansionPass", "Got Mansion Gamepass!", 127553905855586)
CreatePassButton("اخـذ Face Gamepass", "FacePass", "Got Face Gamepass!", 127553905855586)
CreatePassButton("اخـذ Disaster Gamepass", "DisasterPass", "Got Disaster Gamepass!", 127553905855586)
CreatePassButton("اخـذ Boat Gamepass", "BoatPass", "Got Boat Gamepass!", 127553905855586)
CreatePassButton("اخـذ PentHouse Gamepass", "PenthousePass", "Got PentHouse Gamepass!", 127553905855586)
CreatePassButton("اخـذ Fire Gamepass", "FirePass", "Got Fire Gamepass!", 127553905855586)
CreatePassButton("اخـذ Theme Gamepass", "ThemePass", "Got Theme Gamepass!", 127553905855586)

-- ======== تبويب أوامر أدمن ========
local AdminTab = Window:CreateTab("اوامر أدمن", 4483362458)
AdminTab:CreateSection("اوامر التجسس")

-- Noclip
local noclipEnabled = false
local noclipLoop
local function setCharacterCanCollide(character, canCollide)
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then part.CanCollide = canCollide end
    end
end

AdminTab:CreateToggle({Name="اختراق جدران", CurrentValue=false, Callback=function(value)
    noclipEnabled = value
    local character = player.Character
    if value then
        noclipLoop = RunService.Stepped:Connect(function() if character then setCharacterCanCollide(character,false) end end)
    else
        if noclipLoop then noclipLoop:Disconnect() end
        if character then setCharacterCanCollide(character,true) end
    end
end})

-- اختفاء اللاعب
AdminTab:CreateButton({Name="اختفاء اللاعب", Callback=function()
    RepStorage.RE:FindFirstChild("1Clothe1s"):FireServer("CharacterSizeUp",6)
end})
AdminTab:CreateButton({Name="إلغاء اختفاء", Callback=function()
    RepStorage.RE:FindFirstChild("1Clothe1s"):FireServer("CharacterSizeUp",1)
end})

-- اختيار لاعب
local selectedPlayer = nil
local function getPlayerNames()
    local names = {}
    for _, p in ipairs(Players:GetPlayers()) do if p ~= player then table.insert(names,p.Name) end end
    return names
end

local playerDropdown = AdminTab:CreateDropdown({
    Name="اختار الاعب",
    Options=getPlayerNames(),
    CurrentOption=getPlayerNames()[1],
    Callback=function(option) selectedPlayer = option end
})

Players.PlayerAdded:Connect(function() playerDropdown:Refresh(getPlayerNames()) end)
Players.PlayerRemoving:Connect(function() playerDropdown:Refresh(getPlayerNames()) end)

-- مشاهدة اللاعب
local function spectatePlayer(enable)
    local camera = Workspace.CurrentCamera
    if selectedPlayer then
        local target = Players:FindFirstChild(selectedPlayer)
        if target and target.Character and target.Character:FindFirstChild("Humanoid") then
            camera.CameraSubject = enable and target.Character.Humanoid or player.Character.Humanoid
        end
    end
end

AdminTab:CreateToggle({Name="شوف الاعب", CurrentValue=false, Callback=spectatePlayer})

-- الطيران فوق راس اللاعب
local connection = nil
local function floatAbovePlayerHead()
    local character = player.Character
    if not character or not selectedPlayer then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    local target = Players:FindFirstChild(selectedPlayer)
    if root and target and target.Character and target.Character:FindFirstChild("Head") then
        if connection then connection:Disconnect() end
        connection = RunService.Heartbeat:Connect(function()
            root.CFrame = target.Character.Head.CFrame * CFrame.new(0,3,0)
        end)
    end
end
AdminTab:CreateButton({Name="اذهب الى الاعب", Callback=floatAbovePlayerHead})

-- الانتقال خلف اللاعب
AdminTab:CreateButton({Name="انتقل خلف الاعب", Callback=function()
    local character = player.Character
    if not character or not selectedPlayer then return end
    local root = character:FindFirstChild("HumanoidRootPart")
    local target = Players:FindFirstChild(selectedPlayer)
    if root and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        local original = root.CFrame
        root.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0,0,3)
        task.wait(1.5)
        root.CFrame = original
    end
end})