-- ModuleScript: ReplicatedStorage/WeaponConfig
local WeaponConfig = {}

-- 品質視覺樣式表（對齊高端 RPG 背包卡片：深色頂部 -> 品質發光底暈 + 右下角斜切色帶 + 專屬閃光特效）
WeaponConfig.Rarities = {
	Common = {
		Rank = 1,
		Name = "普通",
		Border = Color3.fromRGB(58, 128, 225),
		Corner = Color3.fromRGB(48, 138, 255),
		BgTop = Color3.fromRGB(16, 20, 32),
		BgBottom = Color3.fromRGB(24, 48, 86),
		TextColor = Color3.fromRGB(125, 185, 255),
		ShimmerStyle = "None",
		HasBrackets = false,
		SparkleCount = 0,
	},
	Rare = {
		Rank = 2,
		Name = "稀有",
		Border = Color3.fromRGB(80, 235, 245),
		Corner = Color3.fromRGB(105, 248, 255),
		BgTop = Color3.fromRGB(15, 26, 36),
		BgBottom = Color3.fromRGB(28, 76, 94),
		TextColor = Color3.fromRGB(120, 245, 255),
		ShimmerStyle = "SoftSweep",
		HasBrackets = false,
		SparkleCount = 0,
	},
	Epic = {
		Rank = 3,
		Name = "史詩",
		Border = Color3.fromRGB(235, 58, 88),
		Corner = Color3.fromRGB(255, 62, 96),
		BgTop = Color3.fromRGB(28, 16, 24),
		BgBottom = Color3.fromRGB(92, 24, 42),
		TextColor = Color3.fromRGB(255, 102, 128),
		ShimmerStyle = "PulseGlow",
		HasBrackets = false,
		SparkleCount = 2,
	},
	Legend = {
		Rank = 4,
		Name = "傳說",
		Border = Color3.fromRGB(245, 58, 185),
		Corner = Color3.fromRGB(255, 65, 200),
		BgTop = Color3.fromRGB(32, 16, 36),
		BgBottom = Color3.fromRGB(106, 28, 92),
		TextColor = Color3.fromRGB(255, 118, 220),
		ShimmerStyle = "SweepAndSparkle",
		HasBrackets = false,
		SparkleCount = 3,
	},
	Mythic = {
		Rank = 5,
		Name = "神話",
		Border = Color3.fromRGB(242, 198, 78),
		Corner = Color3.fromRGB(255, 218, 96),
		BgTop = Color3.fromRGB(26, 22, 18),
		BgBottom = Color3.fromRGB(115, 86, 32),
		TextColor = Color3.fromRGB(255, 218, 105),
		ShimmerStyle = "MythicGold",
		HasBrackets = true,
		SparkleCount = 5,
	},
	Divine = {
		Rank = 6,
		Name = "神聖",
		Border = Color3.fromRGB(255, 232, 145),
		Corner = Color3.fromRGB(255, 245, 185),
		BgTop = Color3.fromRGB(24, 18, 34),
		BgBottom = Color3.fromRGB(132, 100, 42),
		TextColor = Color3.fromRGB(255, 242, 165),
		ShimmerStyle = "DivinePrismatic",
		HasBrackets = true,
		SparkleCount = 8,
	},
}
WeaponConfig.Weapons = {
	{
		Id = "Melee_FrostKatana",
		Name = "霜寒太刀",
		Type = "Melee",
		Rarity = "Common",
		Weight = 160000,
		BaseDamage = 32,
		CritRate = 22,
		Color = Color3.fromRGB(115, 195, 255),
		SecondaryColor = Color3.fromRGB(235, 248, 255),
		ModelStyle = "Katana",
		BasicStyle = "MeleeBasic",
		BasicName = "居合弧斬",
		SkillName = "拔刀・裂空斬",
		SkillStyle = "IaidoDash",
		UltName = "次元萬刃斬",
		UltStyle = "DimensionSlash",
		SkillCooldown = 1.5,
		UltCooldown = 4.0,
		HasCutscene = false,
	},
	{
		Id = "Melee_IronBlade",
		Name = "蒼鐵戰刃",
		Type = "Melee",
		Rarity = "Common",
		Weight = 160000,
		BaseDamage = 36,
		CritRate = 20,
		Color = Color3.fromRGB(145, 175, 215),
		SecondaryColor = Color3.fromRGB(225, 235, 248),
		ModelStyle = "Greatsword",
		BasicStyle = "HeavyBasic",
		BasicName = "重刃橫劈",
		SkillName = "裂地衝擊斬",
		SkillStyle = "GroundCleave",
		UltName = "天降審判巨劍",
		UltStyle = "SkyBladeDrop",
		SkillCooldown = 1.8,
		UltCooldown = 4.4,
		HasCutscene = false,
	},
}
WeaponConfig.Traits = {
	{ Id = "Sharp",    Name = "銳利", Tier = "Rare",   Weight = 30, Color = Color3.fromRGB(105, 235, 255), DmgBonus = 0.15, Desc = "傷害 +15%" },
	{ Id = "Swift",    Name = "疾風", Tier = "Rare",   Weight = 25, Color = Color3.fromRGB(95, 245, 180),  CdrBonus = 0.12, Desc = "技能冷卻 -12%" },
	{ Id = "Greed",    Name = "貪婪", Tier = "Epic",   Weight = 18, Color = Color3.fromRGB(255, 210, 72),  CoinBonus = 0.35, Desc = "擊破金幣 +35%" },
	{ Id = "Fury",     Name = "狂暴", Tier = "Epic",   Weight = 14, Color = Color3.fromRGB(255, 92, 108),  DmgBonus = 0.25, CritBonus = 10, Desc = "傷害 +25%、暴擊 +10%" },
	{ Id = "Void",     Name = "虛空", Tier = "Legend", Weight = 8,  Color = Color3.fromRGB(205, 88, 255),  CritDmgBonus = 0.50, ParticleColor = Color3.fromRGB(185, 65, 255), Desc = "暴傷 +50% ＆ 虛空靈焰" },
	{ Id = "Solar",    Name = "耀陽", Tier = "Mythic", Weight = 4,  Color = Color3.fromRGB(255, 178, 52),  DmgBonus = 0.40, CoinBonus = 0.25, ParticleColor = Color3.fromRGB(255, 198, 65), Desc = "傷害 +40%、金幣 +25% ＆ 耀陽輝光" },
	{ Id = "Starborn", Name = "星穹", Tier = "Divine", Weight = 1,  Color = Color3.fromRGB(255, 238, 138), DmgBonus = 0.60, CritBonus = 20, CdrBonus = 0.18, ParticleColor = Color3.fromRGB(255, 228, 125), Desc = "傷害 +60%、暴擊 +20%、冷卻 -18% ＆ 星穹光粒" },
}

-- Ticket is a one-based integer. Use a server RNG for gameplay.
function WeaponConfig.pickTrait(ticket)
    assert(type(ticket) == "number" and ticket >= 1 and ticket % 1 == 0, "Invalid ticket")
    for _, trait in ipairs(WeaponConfig.Traits) do
        if ticket <= trait.Weight then return trait end
        ticket = ticket - trait.Weight
    end
    error("Ticket exceeds trait pool")
end

function WeaponConfig.stats(weapon, trait)
    trait = trait or {}
    return {
        Damage = weapon.BaseDamage * (1 + (trait.DmgBonus or 0)),
        SkillCooldown = weapon.SkillCooldown * (1 - (trait.CdrBonus or 0)),
        UltCooldown = weapon.UltCooldown * (1 - (trait.CdrBonus or 0)),
        CritRate = math.min(100, weapon.CritRate + (trait.CritBonus or 0)),
    }
end

return WeaponConfig
