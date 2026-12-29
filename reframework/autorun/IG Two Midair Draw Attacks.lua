-- ctrl+f2 "IG_2_Midair_Draw_Attacks" and "IG Two Midair Draw Attacks" and replace them.

local toolkits = {} -- or toolkits

--Make sure to put the "treeToolkit" folder into autorun. Put each treetoolkit library inside that folder too.

--RedToolkits and Toolkit1314 by ?? @ https://github.com/YANPOP/RedToolkits-BehaviorTreeToolkit1314
--Behavior Tree Toolkit by Orca'x @ https://github.com/Orcax-1399/behaviorTreeToolKit
--Behavior Tree Editor by praydog @ https://github.com/praydog/RE-BHVT-Editor
--Yun's Modules by YunWulian @ https://github.com/yun-wulian/yun_modules

local module1 = require("treeToolkit/toolkits")
local module2 = require("treeToolkit/RedToolkits")
local module3 = require("treeToolkit/toolkits1314")
--local yun = require("yunwulian/yun_modules")

-- Merge each module's methods into the toolkits table. I have no idea how this works, but it does lol.
for key, value in pairs(module1) do
    toolkits[key] = value
end

for key, value in pairs(module2) do
    toolkits[key] = value
end

for key, value in pairs(module3) do
    toolkits[key] = value
end

-- UTILS
local function setActionFieldbyActionName(NodeID, ActionName, FieldName, FieldValue)
    local Action = toolkits:getActionByName(NodeID, ActionName)
    Action:set_field(FieldName, FieldValue)
end

local function AutoNodeJump(motbank, motid, framethreshold, targetNodeID)
    if toolkits:checkMotBank(motbank) and toolkits:checkMotId(motid) and toolkits:getNowFrame() > framethreshold then
        toolkits:jumpToNode(targetNodeID)
    end
end

local function ControlledNodeJump(motbank, motid, CommandButton2, framethreshold, targetNodeID)
    if toolkits:checkMotBank(motbank) and toolkits:checkMotId(motid) and toolkits:isKeyOn(CommandButton2) and toolkits:getNowFrame() > framethreshold then
        toolkits:jumpToNode(targetNodeID)
    end
end

local function ControlledNodeJumpWithCurrentNode(motbank, motid, currentNodeID, CommandButton2, framethreshold, targetNodeID)
    if toolkits:checkMotBank(motbank) and toolkits:checkMotId(motid) and toolkits:getCurrentNodeID() == currentNodeID and toolkits:isKeyOn(CommandButton2) and toolkits:getNowFrame() > framethreshold then
        toolkits:jumpToNode(targetNodeID)
    end

end

local function ReplaceTransitionEZ(NodeID, ConditionID, DefaultTransitionNode, NewTransitionNode, toggle)
    if toggle == true then
        toolkits:replaceTransition(NodeID, ConditionID, NewTransitionNode)
    else
        toolkits:replaceTransition(NodeID, ConditionID, DefaultTransitionNode)
    end
end

local function ModifyConditionEZ(ConditionID, ConditionFieldName, DefaultFieldValue, NewFieldValue, booleantoggle)
    if booleantoggle == true then
        toolkits:modifyConditionField(ConditionID, ConditionFieldName, NewFieldValue)
    else
        toolkits:modifyConditionField(ConditionID, ConditionFieldName, DefaultFieldValue)
    end
end

local function eraseActionEZ(NodeID, ActionIndex, booleantoggle)
    if booleantoggle then
        toolkits:eraseAction(NodeID, ActionIndex)
    else
        toolkits:addAction(NodeID, ActionIndex)
    end
end

local function SetMotionSpeedEZ(actionIndex, NewSpeed, booleantoggle)
    if booleantoggle then
        toolkits:setMotionSpeed(actionIndex, NewSpeed)
    else
        toolkits:setMotionSpeed(actionIndex, 1.0)
    end
end

local function AttackRotation(turninganglerange, motbank, motid, framethreshold, framelimit)
    if toolkits:checkMotBank(motbank) and toolkits:checkMotId(motid) and toolkits:getNowFrame() > framethreshold and framelimit > toolkits:getNowFrame() then
        yunmod.turn_to_lstick_dir(turninganglerange)
    end
end


-- LOAD SETTINGS OR VARIABLES
local settings = json.load_file("IG_2_Midair_Draw_Attacks.json") or {
    --settings variables here.
    IG_2_Midair_Draw_AttacksOn = true,

}

local weapontype
local weaponEquipped

local function enableIG2MADrawAtk()
    --[[ just me learning stuff lole
    toolkits:addConditionPairs(NodeID, ConditionID, transitionStateIndex): 
    -NodeID of the node to be edited (4th field in the node)
    -ConditionID from TransitionConditions of the node whose transition we want to copy (must be the same index on the list as in TransitionStates. Open the condition then it's the 2nd field)
    -TransitionStateID of the node you want to jump to in the tree
    ]]

    --used vault forward to copy condition
    --problem: pressing A midair is already tied to wirehang, use different input, like R2 (AtkR1, code 8).
    
    toolkits:addConditionPairs(3459155573, 6765, 578) -- some jumps, didn't bother to check what they all did. Includes some falls too.
    toolkits:addConditionPairs(884197037, 6765, 578)
    toolkits:addConditionPairs(196997869, 6765, 578)
    toolkits:addConditionPairs(1017526799, 6765, 578)
    toolkits:addConditionPairs(2054047967, 6765, 578)
    toolkits:addConditionPairs(3554357292, 6765, 578)
    toolkits:addConditionPairs(1251809313, 6765, 578)
    toolkits:addConditionPairs(4064993746, 6765, 578)
    toolkits:addConditionPairs(950182003, 6765, 578)
    -- toolkits:addConditionPairs(3004891563, 6765, 578) --crashes
    toolkits:addConditionPairs(4158989615, 6765, 578)
    toolkits:addConditionPairs(2269145519, 6765, 578)
    toolkits:addConditionPairs(2269145520, 6765, 578)
    toolkits:addConditionPairs(2179885540, 6765, 578)
    toolkits:addConditionPairs(894004462, 6765, 578)
    toolkits:addConditionPairs(1931421816, 6765, 578)
    toolkits:addConditionPairs(1275259890, 6765, 578)
    toolkits:addConditionPairs(3066817238, 6765, 578)
    toolkits:addConditionPairs(2465546349, 6765, 578)
    
    toolkits:addConditionPairs(3002561463, 6765, 578) --just falling
    toolkits:addConditionPairs(2417584020, 6765, 578) --falling from climbable

    toolkits:addConditionPairs(2445269050, 6765, 578) --After Wirebug Free Aim
    toolkits:addConditionPairs(450706597, 6765, 578) --After Wirebug Ground T
    toolkits:addConditionPairs(3980319972, 6765, 578) --After Wirebug Ground O
    toolkits:addConditionPairs(2044402236, 6765, 578) --After Wirebug Air T
    toolkits:addConditionPairs(2704977907, 6765, 578) --After Wirebug Air O

    toolkits:addConditionPairs(2454004072, 6765, 578) --Hanging with Wirebug
    toolkits:addConditionPairs(3323046633, 6765, 578) --Evade after hanging with Wirebug
    toolkits:addConditionPairs(1342385242, 6765, 578) --Dropping after hanging with Wirebug

    toolkits:addConditionPairs(337147583, 6765, 578) --Walljump flip forward
    toolkits:addConditionPairs(2647948557, 6765, 578) --Walljump flip left
    toolkits:addConditionPairs(2926438754, 6765, 578) --Walljump flip right
    toolkits:addConditionPairs(2704977907, 6765, 578) --After Wirebug Air O
    toolkits:addConditionPairs(2704977907, 6765, 578) --After Wirebug Air O
	
	--toolkits:addConditionPairs(3026911309, 6765, 578) --After Wirebug Escape
	toolkits:addConditionPairs(518191357, 6765, 578) --After Wirebug Escape



    if toolkits:checkMotId(142) then -- if the animation is vaulting forward, then it's the normal input.
        toolkits:modifyConditionField(6765, "CmdType", 1) --A button
    else
        toolkits:modifyConditionField(6765, "CmdType", 8) --R2
    end

end

local function disableIG2MADrawAtk()
    --[[ just me learning stuff lole
    toolkits:addConditionPairs(NodeID, ConditionID, transitionStateIndex): 
    -NodeID of the node to be edited (4th field in the node)
    -ConditionID from TransitionConditions of the node whose transition we want to copy (must be the same index on the list as in TransitionStates. Open the condition then it's the 2nd field)
    -TransitionStateID of the node you want to jump to in the tree
    ]]

    --used vault forward to copy condition
    --problem: pressing A midair is already tied to wirehang, use different input, like R2 (AtkR1, code 8).
    
    toolkits:eraseConditionPairs(3459155573, 6765, 578) -- some jumps, didn't bother to check what they all did. Includes some falls too.
    toolkits:eraseConditionPairs(884197037, 6765, 578)
    toolkits:eraseConditionPairs(196997869, 6765, 578)
    toolkits:eraseConditionPairs(1017526799, 6765, 578)
    toolkits:eraseConditionPairs(2054047967, 6765, 578)
    toolkits:eraseConditionPairs(3554357292, 6765, 578)
    toolkits:eraseConditionPairs(1251809313, 6765, 578)
    toolkits:eraseConditionPairs(4064993746, 6765, 578)
    toolkits:eraseConditionPairs(950182003, 6765, 578)
    -- toolkits:eraseConditionPairs(3004891563, 6765, 578) --crashes
    toolkits:eraseConditionPairs(4158989615, 6765, 578)
    toolkits:eraseConditionPairs(2269145519, 6765, 578)
    toolkits:eraseConditionPairs(2269145520, 6765, 578)
    toolkits:eraseConditionPairs(2179885540, 6765, 578)
    toolkits:eraseConditionPairs(894004462, 6765, 578)
    toolkits:eraseConditionPairs(1931421816, 6765, 578)
    toolkits:eraseConditionPairs(1275259890, 6765, 578)
    toolkits:eraseConditionPairs(3066817238, 6765, 578)
    toolkits:eraseConditionPairs(2465546349, 6765, 578)
    
    toolkits:eraseConditionPairs(3002561463, 6765, 578) --just falling
    toolkits:eraseConditionPairs(2417584020, 6765, 578) --falling from climbable

    toolkits:eraseConditionPairs(2445269050, 6765, 578) --After Wirebug Free Aim
    toolkits:eraseConditionPairs(450706597, 6765, 578) --After Wirebug Ground T
    toolkits:eraseConditionPairs(3980319972, 6765, 578) --After Wirebug Ground O
    toolkits:eraseConditionPairs(2044402236, 6765, 578) --After Wirebug Air T
    toolkits:eraseConditionPairs(2704977907, 6765, 578) --After Wirebug Air O

    toolkits:eraseConditionPairs(2454004072, 6765, 578) --Hanging with Wirebug
    toolkits:eraseConditionPairs(3323046633, 6765, 578) --Evade after hanging with Wirebug
    toolkits:eraseConditionPairs(1342385242, 6765, 578) --Dropping after hanging with Wirebug

    toolkits:eraseConditionPairs(337147583, 6765, 578) --Walljump flip forward
    toolkits:eraseConditionPairs(2647948557, 6765, 578) --Walljump flip left
    toolkits:eraseConditionPairs(2926438754, 6765, 578) --Walljump flip right
    toolkits:eraseConditionPairs(2704977907, 6765, 578) --After Wirebug Air O
    toolkits:eraseConditionPairs(2704977907, 6765, 578) --After Wirebug Air O
	
	--toolkits:eraseConditionPairs(3026911309, 6765, 578) --After Wirebug Escape
	toolkits:eraseConditionPairs(518191357, 6765, 578) --After Wirebug Escape

    toolkits:modifyConditionField(6765, "CmdType", 1) --A button


end


local function IG_2_Midair_Draw_Attacks()
    if --[[settings.IG_2_Midair_Draw_AttacksOn == true and]] toolkits:checkInMainField() == true then

        weapontype = toolkits:getMasterPlayerUtils().playerWeaponType -- Find the players weapon type.

        if weapontype == 12 then --weapontype numbers are in toolkits. -- 12 is Insect Glaive
            weaponEquipped = true
        else
            weaponEquipped = false
            return
        end

        if weaponEquipped then -- write code here
            if settings.IG_2_Midair_Draw_AttacksOn == true then
                enableIG2MADrawAtk()

            else
                disableIG2MADrawAtk()

            end

        end
    
    end

end -- End of IG_2_Midair_Draw_Attacks Function

-- MAIN - If you'd like, you can split the various parts of your mod into separate functions. I just user one big one, personally.
re.on_frame(function()
    --constantly refreshed functions/code goes here.
    IG_2_Midair_Draw_Attacks()
end)

-- SETTINGS & SCRIPT GENERATED UI
re.on_draw_ui((function ()
    local toggle = false

    if imgui.tree_node("IG Two Midair Draw Attacks") == true then      

        --if settings.IG_2_Midair_Draw_AttacksOn == true then
            -- toggle, settings.SETTING = imgui.checkbox("DESCRIPTION" , settings.SETTING)  
            --imgui.text(">>>>Settings")
            toggle, settings.IG_2_Midair_Draw_AttacksOn = imgui.checkbox("Toggle IG R2 draw On/Off", settings.IG_2_Midair_Draw_AttacksOn)
        --end

        imgui.tree_pop()

    end

end))

local function saveSettings()
    json.dump_file("IG_2_Midair_Draw_Attacks.json", settings)
end

re.on_config_save(function()
    saveSettings()
end)