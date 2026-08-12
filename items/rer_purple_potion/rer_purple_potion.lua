function ADVR.onLoad()
    pickup.name = "Purple Potion"
    pickup.desc = "Gain a relic at a cost of a heart container"
    pickup.weight = 90
    pickup.maxAmount = 1
    pickup.tier = 2
    pickup.amountUses = -1
    pickup.price = 15
    pickup.spawnsIn = { relicPool.BOSS, relicPool.SECRET, relicPool.SHOP, relicPool.CHEST, relicPool.GOLDEN_CHEST,
        relicPool.PODEST }
    pickup.supportedInMultiplayer = true
end

function ADVR.onPickup()
    pickup.RegisterItem()
if game.itemInterpreter.AmountPickupFoundByLocalPlayer(relics.VIAL_OF_BLUE_BLOOD) > 0 then
		return
	end

	if player.newGamePlusLevel < 3 then
		if player.MaxHealth >= 2 then
			player.MaxHealth = player.MaxHealth - 2
		else
			player.RemoveEtherealHealth(2)
		end
		player.Health = math.max(0, math.min(player.MaxHealth, player.Health))
		
		if player.RealHealth <= 0 then
			player.OnDeath()
		end
	end

    local randomUpgrade = game.SpawnObjectNetwork(objects.ITEM_UPGRADE_ALL, vector3.__new(math.random() * 20, math.random() * 20, math.random() * 20))
		pickup.CallFunctionIn("UsePickup", 0.2, randomUpgrade)
end

function UsePickup(randomUpgrade)
	local upgradeItem = randomUpgrade.GetComponent_ItemUpgrade_() ---@type ItemUpgrade
	game.ShowMessageInWorld(upgradeItem.GetLocalizedName(), 3)
	upgradeItem.OnUseStart()
end