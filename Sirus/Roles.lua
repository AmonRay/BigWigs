-- Adapted for BigWigs sirus-reborn from DBM_For_Sirus by Accidev and contributors. See DBM-license.txt.
local specRoleTable = {
	[62] = {["Dps"] = true, ["Ranged"] = true, ["RangedDps"] = true, ["ManaUser"] = true, ["SpellCaster"] = true, ["CasterDps"] = true, ["MagicDispeller"] = true, ["HasInterrupt"] = true, ["HasImmunity"] = true, ["RemoveCurse"] = true},
	[65] = {["Healer"] = true, ["Melee"] = true, ["Ranged"] = true, ["ManaUser"] = true, ["SpellCaster"] = true, ["RaidCooldown"] = true, ["RemovePoison"] = true, ["RemoveDisease"] = true, ["RemoveMagic"] = true, ["HasImmunity"] = true, ["TargetedCooldown"] = true},
	[66] = {["Tank"] = true, ["Melee"] = true, ["ManaUser"] = true, ["Physical"] = true, ["RemovePoison"] = true, ["RemoveDisease"] = true, ["RemoveMagic"] = true, ["HasImmunity"] = true, ["TargetedCooldown"] = true, ["WeaponDependent"] = true},
	[70] = {["Dps"] = true, ["Melee"] = true, ["MeleeDps"] = true, ["ManaUser"] = true, ["Physical"] = true, ["RemovePoison"] = true, ["RemoveDisease"] = true, ["RemoveMagic"] = true, ["HasImmunity"] = true, ["TargetedCooldown"] = true, ["WeaponDependent"] = true},
	[71] = {["Dps"] = true, ["Melee"] = true, ["MeleeDps"] = true, ["RaidCooldown"] = true, ["Physical"] = true, ["HasInterrupt"] = true, ["ImmunityDispeller"] = IsSpellKnown(64382), ["TargetedCooldown"] = true, ["WeaponDependent"] = true},
	[73] = {["Tank"] = true, ["Melee"] = true, ["Physical"] = true, ["HasInterrupt"] = true, ["RaidCooldown"] = true, ["ImmunityDispeller"] = IsSpellKnown(64382), ["TargetedCooldown"] = true},
	[102] = {["Dps"] = true, ["Ranged"] = true, ["RangedDps"] = true, ["ManaUser"] = true, ["SpellCaster"] = true, ["CasterDps"] = true, ["RemoveCurse"] = true, ["RemovePoison"] = true},
	[103] = {["Dps"] = true, ["Melee"] = true, ["MeleeDps"] = true, ["Physical"] = true, ["RemoveCurse"] = true, ["RemovePoison"] = true},
	[104] = {["Tank"] = true, ["Melee"] = true, ["Physical"] = true, ["RemoveCurse"] = true, ["RemovePoison"] = true},
	[105] = {["Healer"] = true, ["Ranged"] = true, ["ManaUser"] = true, ["SpellCaster"] = true, ["RaidCooldown"] = true, ["RemoveCurse"] = true, ["RemovePoison"] = true, ["RemoveMagic"] = true},
	[250] = {["Tank"] = true, ["Melee"] = true, ["Physical"] = true, ["HasInterrupt"] = true, ["WeaponDependent"] = true},
	[251] = {["Dps"] = true, ["Melee"] = true, ["MeleeDps"] = true, ["Physical"] = true, ["HasInterrupt"] = true, ["WeaponDependent"] = true},
	[253] = {["Dps"] = true, ["Ranged"] = true, ["RangedDps"] = true, ["Physical"] = true, ["MagicDispeller"] = true, ["RemoveEnrage"] = true},
	[254] = {["Dps"] = true, ["Ranged"] = true, ["RangedDps"] = true, ["Physical"] = true, ["MagicDispeller"] = true, ["RemoveEnrage"] = true},
	[255] = {["Dps"] = true, ["Melee"] = true, ["MeleeDps"] = true, ["Physical"] = true, ["MagicDispeller"] = true, ["RemoveEnrage"] = true},
	[256] = {["Healer"] = true, ["Ranged"] = true, ["ManaUser"] = true, ["SpellCaster"] = true, ["CasterDps"] = true, ["RaidCooldown"] = true, ["RemoveDisease"] = true, ["RemoveMagic"] = true, ["MagicDispeller"] = true, ["ImmunityDispeller"] = true, ["TargetedCooldown"] = true},
	[258] = {["Dps"] = true, ["Ranged"] = true, ["RangedDps"] = true, ["ManaUser"] = true, ["SpellCaster"] = true, ["CasterDps"] = true, ["MagicDispeller"] = true, ["ImmunityDispeller"] = true, ["RemoveDisease"] = true},
	[259] = {["Dps"] = true, ["Melee"] = true, ["MeleeDps"] = true, ["Physical"] = true, ["HasInterrupt"] = true, ["HasImmunity"] = true, ["WeaponDependent"] = true},
	[262] = {["Dps"] = true, ["Ranged"] = true, ["RangedDps"] = true, ["ManaUser"] = true, ["SpellCaster"] = true, ["CasterDps"] = true, ["RemovePoison"] = true, ["RemoveDisease"] = true, ["MagicDispeller"] = true, ["HasInterrupt"] = true},
	[263] = {["Dps"] = true, ["Melee"] = true, ["MeleeDps"] = true, ["ManaUser"] = true, ["SpellCaster"] = true, ["Physical"] = true, ["RemovePoison"] = true, ["RemoveDisease"] = true, ["MagicDispeller"] = true, ["HasInterrupt"] = true, ["WeaponDependent"] = true},
	[264] = {["Healer"] = true, ["Ranged"] = true, ["ManaUser"] = true, ["SpellCaster"] = true, ["RemoveCurse"] = true, ["RemovePoison"] = true, ["RemoveDisease"] = true, ["MagicDispeller"] = true, ["HasInterrupt"] = true},
	[265] = {["Dps"] = true, ["Ranged"] = true, ["RangedDps"] = true, ["ManaUser"] = true, ["SpellCaster"] = true, ["CasterDps"] = true},
}
specRoleTable[63] = specRoleTable[62]
specRoleTable[64] = specRoleTable[62]
specRoleTable[72] = specRoleTable[71]
specRoleTable[252] = specRoleTable[251]
specRoleTable[257] = specRoleTable[256]
specRoleTable[260] = specRoleTable[259]
specRoleTable[261] = specRoleTable[259]
specRoleTable[266] = specRoleTable[265]
specRoleTable[267] = specRoleTable[265]
BigWigs.Sirus.specs = specRoleTable
