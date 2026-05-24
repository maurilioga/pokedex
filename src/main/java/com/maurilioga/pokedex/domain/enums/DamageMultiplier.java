package com.maurilioga.pokedex.domain.enums;

import lombok.Getter;

@Getter
public enum DamageMultiplier {
    ZERO_X("0x"),
    HALF_X("0.5x"),
    ONE_X("1x"),
    DOUBLE_X("2x");

    private final String damageMultiplier;

    DamageMultiplier(String damageMultiplier) {
        this.damageMultiplier = damageMultiplier;
    }

    public static DamageMultiplier fromDbValue(String dbValue) {
        for (DamageMultiplier dm : values()) {
            if (dm.damageMultiplier.equals(dbValue)) {
                return dm;
            }
        }
        throw new IllegalArgumentException("Unknown multiplier: " + dbValue);
    }
}
