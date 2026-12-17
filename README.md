# Starfall-Roblox-Framework

A small Luau example adapted from Starfall v92. It includes two melee weapon records, six rarity palettes and seven weighted traits. The selection and stat helpers are new examples. This sample does not include models, combat execution, inventory, or visual effects.

## Run in Roblox Studio

1. In a blank place, create a ModuleScript named WeaponConfig in ReplicatedStorage. Replace its contents with WeaponConfig.luau.
2. Create a Script in ServerScriptService and paste Check.server.luau into it.
3. Press Play. Look for “Starfall checks passed” in Output.

## Example

```lua
local config = require(game.ReplicatedStorage.WeaponConfig)
local weapon = config.Weapons[1]
local trait = config.pickTrait(31) -- Swift
local stats = config.stats(weapon, trait)
print(weapon.Name, stats.SkillCooldown) -- 霜寒太刀, 1.32 seconds
```

Tickets 1–100 map to the current trait weights. For a random roll use Random.new():NextInteger(1, 100) on the server. Update the range and checks if the total changes. Weapon weights come from the larger game and are independent of this trait pool.

Damage and cooldown bonuses are fractional. Critical chance bonuses add percentage points. Coin and critical damage modifiers remain metadata. Treat returned trait records as read-only.
