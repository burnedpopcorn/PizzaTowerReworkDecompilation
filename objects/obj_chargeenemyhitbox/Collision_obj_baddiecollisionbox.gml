if (instance_exists(other.baddieID) && // FIX - this line was added to prevent a crash
	other.baddieID != baddieID && !other.baddieID.invincible && other.baddieID.killbyenemy && other.baddieID.destroyable)
    instance_destroy(other.baddieID);
