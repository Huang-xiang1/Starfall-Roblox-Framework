local config = require(game:GetService("ReplicatedStorage"):WaitForChild("WeaponConfig"))
local counts = {}
for i = 1, 100 do
    local id = config.pickTrait(i).Id
    counts[id] = (counts[id] or 0) + 1
end
for _, t in ipairs(config.Traits) do
    assert(counts[t.Id] == t.Weight and config.Rarities[t.Tier])
end
for _, n in ipairs({0, 1.5, 101}) do
    assert(not pcall(config.pickTrait, n))
end
local sword = config.Weapons[1]
assert(math.abs(config.stats(sword, config.pickTrait(1)).Damage - 36.8) < 0.00001)
assert(math.abs(config.stats(sword, config.pickTrait(31)).SkillCooldown - 1.32) < 0.00001)
assert(config.stats(sword, config.pickTrait(100)).CritRate == 42)
assert(config.stats(sword).Damage == 32)
assert(config.stats(config.Weapons[2]).Damage == 36)
print("Starfall checks passed")
