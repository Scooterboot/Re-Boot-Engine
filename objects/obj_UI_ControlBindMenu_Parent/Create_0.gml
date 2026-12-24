// Inherit the parent event
event_inherited();

#region Binding names

bindingText = [

"Menu - Up",
"Menu - Down",
"Menu - Left",
"Menu - Right",
"Scroll Up",
"Scroll Down",

"Start / Pause",
"Menu - Accept",
"Menu - Cancel",
"Menu - Secondary",
"Menu - Tertiary",
"Menu - R1",
"Menu - R2",
"Menu - L1",
"Menu - L2",

"Up",
"Down",
"Left",
"Right",

"Jump",
"Fire",
"Sprint",
"Dodge",
"Insta-Shield",
"Morph",
"Boost Ball",
"Spider Ball",

"Aim Angle Up",
"Aim Angle Down",
"Aim Lock",
"Reverse Aim",
"Moonwalk",

"Toggle Off-hand",

"Visor Toggle",
"Visor Cycle",

"Open Radial Menu",
"Radial Menu Up",
"Radial Menu Down",
"Radial Menu Left",
"Radial Menu Right",

"Activate Visor",
"Visor Up",
"Visor Down",
"Visor Left",
"Visor Right"

];

#endregion
#region Binding combo & press type names

comboText = [
"OR",
"&",
"& !",
"XOR"
];
comboDescName = [
"OR",
"AND",
"AND NOT",
"XOR"
];
comboDescTip = [
"Detects if either binding is pressed",
"Only detects if both bindings are pressed",
"Only detects if the first binding is pressed and the second one isn't.",
"Only detects if either binding is pressed, but not both.",
];

pressText = [
"Tap",
"Double Tap",
"Press",
"Long Press",
"Hold",
"Long Hold",
"Release"
];
pressText_Toggle = [
"Tap",
"Double Tap",
"Toggle",
"Long Press Toggle",
"Hold",
"Long Hold",
"Release"
];

#endregion

movementCategory = [
INPUT_VERB.PlayerUp,
INPUT_VERB.PlayerDown,
INPUT_VERB.PlayerLeft,
INPUT_VERB.PlayerRight,

// Maneuvers
INPUT_VERB.Jump,
INPUT_VERB.Sprint,
INPUT_VERB.Dodge,
INPUT_VERB.InstaShield,

// Morph
INPUT_VERB.Morph,
INPUT_VERB.BoostBall,
INPUT_VERB.SpiderBall,
];

combatCategory = [
INPUT_VERB.Fire,

// Aiming
INPUT_VERB.AimUp,
INPUT_VERB.AimDown,
INPUT_VERB.AimLock,
INPUT_VERB.ReverseAim,
INPUT_VERB.Moonwalk,
];

hudCategory = [
// Equipment Control
INPUT_VERB.EquipToggle,
INPUT_VERB.RadialUIOpen,
INPUT_VERB.RadialUIUp,
INPUT_VERB.RadialUIDown,
INPUT_VERB.RadialUILeft,
INPUT_VERB.RadialUIRight,

// Visor Control
INPUT_VERB.VisorToggle,
INPUT_VERB.VisorCycle,
INPUT_VERB.VisorUp,
INPUT_VERB.VisorDown,
INPUT_VERB.VisorLeft,
INPUT_VERB.VisorRight,
];

menuCategory = [
INPUT_VERB.MenuUp,
INPUT_VERB.MenuDown,
INPUT_VERB.MenuLeft,
INPUT_VERB.MenuRight,

INPUT_VERB.Start,
INPUT_VERB.MenuAccept,
INPUT_VERB.MenuCancel,
INPUT_VERB.MenuSecondary,
INPUT_VERB.MenuTertiary,

INPUT_VERB.MenuR1,
INPUT_VERB.MenuR2,
INPUT_VERB.MenuL1,
INPUT_VERB.MenuL2,

INPUT_VERB.MenuScrollUp,
INPUT_VERB.MenuScrollDown
];