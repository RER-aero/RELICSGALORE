function ADVR.onLoad()
    pickup.name = "Locksmiths Mark"
    pickup.desc = "Once used, keys will not be consumed when opening locks and chests"
    pickup.weight = 85
    pickup.maxAmount = 1
    pickup.amountUses = 8
    pickup.price = 30
    pickup.tier = 2
    pickup.spawnsIn = { relicPool.PODEST, relicPool.SHOP, relicPool.SPECIAL, relicPool.BOSS, relicPool.SACRIFICE }
    pickup.isActivateItem = true
    pickup.supportedInMultiplayer = true
    pickup.entityDeathListeners = {"prop_lock"}
    IsActive = false
end

function ADVR.onPickup()
    pickup.RegisterUsable()
end

function ADVR.onPickupActivate()
    IsActive = true
    pickup.CallFunctionIn("Stop", 10)
end

function Stop()
    IsActive = false
end

function ADVR.onEntityDeath(living, source)
    if not IsActive then
        return
    end
	
		player.currentKeys = player.currentKeys + 1
	
end
