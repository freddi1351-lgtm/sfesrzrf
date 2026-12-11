-- Nothing OS Style + Smart Auto Delivery
local Players=game:GetService("Players")
local CoreGui=game:GetService("CoreGui")
local RS=game:GetService("RunService")
local UIS=game:GetService("UserInputService")
local LP=Players.LocalPlayer
local S={ESP=true,AutoDel=false,Noclip=false}
local ESP={}

-- Nothing OS Colors
local RED=Color3.fromRGB(215,25,33)
local BG=Color3.fromRGB(15,15,15)
local PANEL=Color3.fromRGB(25,25,25)
local TXT=Color3.fromRGB(230,230,230)
local DIM=Color3.fromRGB(100,100,100)

-- GUI
local SG=Instance.new("ScreenGui")
SG.Name="NothingOS"
SG.ResetOnSpawn=false
SG.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
SG.Parent=CoreGui

-- Dot Matrix Pattern (Nothing OS signature)
local function makeDots(parent,size,pos)
    local f=Instance.new("Frame")
    f.Size=size
    f.Position=pos
    f.BackgroundTransparency=1
    f.Parent=parent
    for x=0,14 do
        for y=0,6 do
            local d=Instance.new("Frame")
            d.Size=UDim2.new(0,2,0,2)
            d.Position=UDim2.new(0,x*8,0,y*8)
            d.BackgroundColor3=RED
            d.BackgroundTransparency=0.85
            d.BorderSizePixel=0
            d.Parent=f
        end
    end
end

-- Main Panel
local MF=Instance.new("Frame")
MF.Size=UDim2.new(0,300,0,380)
MF.Position=UDim2.new(0.5,-150,0.5,-190)
MF.BackgroundColor3=BG
MF.BackgroundTransparency=0.05
MF.BorderSizePixel=0
MF.Parent=SG

local UC=Instance.new("UICorner")
UC.CornerRadius=UDim.new(0,8)
UC.Parent=MF

local US=Instance.new("UIStroke")
US.Color=Color3.fromRGB(40,40,40)
US.Thickness=1
US.Parent=MF

-- Header
local H=Instance.new("Frame")
H.Size=UDim2.new(1,0,0,50)
H.BackgroundColor3=PANEL
H.BorderSizePixel=0
H.Parent=MF

local HUC=Instance.new("UICorner")
HUC.CornerRadius=UDim.new(0,8)
HUC.Parent=H

makeDots(MF,UDim2.new(0,120,0,60),UDim2.new(0,10,0,5))

local TL=Instance.new("TextLabel")
TL.Size=UDim2.new(1,-140,1,0)
TL.Position=UDim2.new(0,140,0,0)
TL.BackgroundTransparency=1
TL.Text="NOTHING  //  GRIP"
TL.TextColor3=TXT
TL.TextSize=14
TL.Font=Enum.Font.Code
TL.TextXAlignment=Enum.TextXAlignment.Left
TL.Parent=H

local SL=Instance.new("TextLabel")
SL.Size=UDim2.new(1,-20,0,20)
SL.Position=UDim2.new(0,10,1,-25)
SL.BackgroundTransparency=1
SL.Text="[ AUTO DELIVERY SYSTEM ]"
SL.TextColor3=RED
SL.TextSize=10
SL.Font=Enum.Font.Code
SL.TextXAlignment=Enum.TextXAlignment.Left
SL.Parent=H

-- Toggle Button Function
local function mkTog(name,y,key)
    local B=Instance.new("TextButton")
    B.Size=UDim2.new(1,-40,0,45)
    B.Position=UDim2.new(0,20,0,y)
    B.BackgroundColor3=PANEL
    B.BorderSizePixel=0
    B.AutoButtonColor=false
    B.Parent=MF
    
    local C=Instance.new("UICorner")
    C.CornerRadius=UDim.new(0,6)
    C.Parent=B
    
    local S2=Instance.new("UIStroke")
    S2.Color=Color3.fromRGB(40,40,40)
    S2.Thickness=1
    S2.Parent=B
    
    local T=Instance.new("TextLabel")
    T.Size=UDim2.new(0.7,0,1,0)
    T.Position=UDim2.new(0,15,0,0)
    T.BackgroundTransparency=1
    T.Text=name
    T.TextColor3=TXT
    T.TextSize=13
    T.Font=Enum.Font.Code
    T.TextXAlignment=Enum.TextXAlignment.Left
    T.Parent=B
    
    local ST=Instance.new("TextLabel")
    ST.Size=UDim2.new(0,60,1,0)
    ST.Position=UDim2.new(1,-75,0,0)
    ST.BackgroundTransparency=1
    ST.Text="OFF"
    ST.TextColor3=DIM
    ST.TextSize=11
    ST.Font=Enum.Font.Code
    ST.Parent=B
    
    B.MouseButton1Click:Connect(function()
        S[key]=not S[key]
        ST.Text=S[key] and "ON" or "OFF"
        ST.TextColor3=S[key] and RED or DIM
        S2.Color=S[key] and RED or Color3.fromRGB(40,40,40)
    end)
    
    return B,ST
end

local _,stESP=mkTog("PLAYER  ESP",70,"ESP")
local _,stDel=mkTog("AUTO  DELIVERY",125,"AutoDel")
local _,stNc=mkTog("NOCLIP  [SHIFT]",180,"Noclip")

-- Status Label
local Status=Instance.new("TextLabel")
Status.Size=UDim2.new(1,-40,0,30)
Status.Position=UDim2.new(0,20,0,240)
Status.BackgroundColor3=PANEL
Status.BorderSizePixel=0
Status.Text="STATUS:  IDLE"
Status.TextColor3=DIM
Status.TextSize=11
Status.Font=Enum.Font.Code
Status.TextXAlignment=Enum.TextXAlignment.Left
Status.Parent=MF

local SC=Instance.new("UICorner")
SC.CornerRadius=UDim.new(0,6)
SC.Parent=Status

-- Footer
local FT=Instance.new("TextLabel")
FT.Size=UDim2.new(1,-40,0,30)
FT.Position=UDim2.new(0,20,1,-50)
FT.BackgroundTransparency=1
FT.Text="// NOTHING OS  v1.0  //"
FT.TextColor3=DIM
FT.TextSize=9
FT.Font=Enum.Font.Code
FT.Parent=MF

-- ESP Setup
local function addESP(p)
    if p==LP or not p.Character then return end
    p.CharacterAdded:Connect(function()
        wait(1)
        if ESP[p.UserId] then ESP[p.UserId][1]:Destroy() end
        addESP(p)
    end)
    local b=Instance.new("BillboardGui")
    b.Size=UDim2.new(0,180,0,45)
    b.StudsOffset=Vector3.new(0,3,0)
    b.AlwaysOnTop=true
    b.Adornee=p.Character:FindFirstChild("HumanoidRootPart")
    b.Parent=CoreGui
    local n=Instance.new("TextLabel")
    n.Size=UDim2.new(1,0,0.5,0)
    n.BackgroundTransparency=1
    n.TextColor3=RED
    n.TextSize=12
    n.Font=Enum.Font.Code
    n.TextStrokeTransparency=0.5
    n.Parent=b
    local d=Instance.new("TextLabel")
    d.Position=UDim2.new(0,0,0.5,0)
    d.Size=UDim2.new(1,0,0.5,0)
    d.BackgroundTransparency=1
    d.TextColor3=TXT
    d.TextSize=10
    d.Font=Enum.Font.Code
    d.TextStrokeTransparency=0.5
    d.Parent=b
    ESP[p.UserId]={b,n,d}
end

for _,p in pairs(Players:GetPlayers()) do addESP(p) end
Players.PlayerAdded:Connect(addESP)

-- Smart Delivery Search
local function findDropZone()
    if not LP.Character or not LP.Character:FindFirstChild("HumanoidRootPart") then return nil end
    local root=LP.Character.HumanoidRootPart
    local names={"drop","deliver","zone","target","goal","end","finish","hand","accept","collect","point","base"}
    local best=nil
    local bestD=math.huge
    
    local function check(obj)
        if not obj:IsA("BasePart") and not obj:IsA("Model") then return end
        local nm=obj.Name:lower()
        local isTarget=false
        for _,n in pairs(names) do
            if string.find(nm,n) then isTarget=true break end
        end
        if not isTarget then return end
        local pos=obj:IsA("Model") and (obj.PrimaryPart and obj.PrimaryPart.Position or obj:GetBoundingBox()) or obj.Position
        if typeof(pos)=="Vector3" then
            local dist=(root.Position-pos).Magnitude
            if dist<bestD and dist>2 then
                bestD=dist
                best={obj=obj,pos=pos,dist=dist}
            end
        end
    end
    
    -- Priority search: Workspace folders first
    for _,child in pairs(workspace:GetChildren()) do
        if child:IsA("Folder") or child:IsA("Model") then
            local nm=child.Name:lower()
            if string.find(nm,"drop") or string.find(nm,"deliver") or string.find(nm,"zone") or string.find(nm,"target") then
                for _,d in pairs(child:GetDescendants()) do check(d) end
            end
        end
    end
    -- Then all workspace
    for _,obj in pairs(workspace:GetDescendants()) do check(obj) end
    
    return best
end

-- Noclip
UIS.InputBegan:Connect(function(k)
    if k.KeyCode==Enum.KeyCode.LeftShift and S.Noclip and LP.Character then
        for _,p in pairs(LP.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide=false end
        end
    end
end)
UIS.InputEnded:Connect(function(k)
    if k.KeyCode==Enum.KeyCode.LeftShift and LP.Character then
        for _,p in pairs(LP.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide=true end
        end
    end
end)

-- Main Loop
RS.RenderStepped:Connect(function()
    -- ESP Update
    for uid,e in pairs(ESP) do
        local p=Players:GetPlayerByUserId(uid)
        if p and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            e[1].Enabled=S.ESP
            if S.ESP then
                e[2].Text=p.Name
                if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
                    local dist=(LP.Character.HumanoidRootPart.Position-p.Character.HumanoidRootPart.Position).Magnitude
                    e[3].Text=string.format("[ %.1f m ]",dist)
                end
            end
        else
            e[1]:Destroy()
            ESP[uid]=nil
        end
    end
    
    -- Auto Delivery
    if S.AutoDel then
        local zone=findDropZone()
        if zone and LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
            LP.Character.HumanoidRootPart.CFrame=CFrame.new(zone.pos+Vector3.new(0,3,0))
            Status.Text="STATUS:  DELIVERING  //  "..string.format("%.1f",zone.dist).."m"
            Status.TextColor3=RED
        else
            Status.Text="STATUS:  WAITING FOR GRIP"
            Status.TextColor3=DIM
        end
    else
        Status.Text="STATUS:  IDLE"
        Status.TextColor3=DIM
    end
end)

print("// NOTHING OS LOADED //")
