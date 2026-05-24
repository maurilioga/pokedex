package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.domain.enums.DamageClass;
import com.maurilioga.pokedex.domain.enums.DamageMultiplier;
import com.maurilioga.pokedex.domain.enums.MoveTarget;

public class PokeApiUtils {

    private PokeApiUtils() {}

    public static DamageClass toDamageClass(String apiName) {
        if (apiName == null) return null;
        return DamageClass.valueOf(apiName.toUpperCase());
    }

    public static MoveTarget toMoveTarget(String apiName) {
        if (apiName == null) return null;
        return MoveTarget.valueOf(apiName.toUpperCase().replace("-", "_"));
    }

    public static DamageMultiplier toDamageMultiplier(String relationType) {
        return switch (relationType) {
            case "double_damage_to", "double_damage_from" -> DamageMultiplier.DOUBLE_X;
            case "half_damage_to", "half_damage_from" -> DamageMultiplier.HALF_X;
            case "no_damage_to", "no_damage_from" -> DamageMultiplier.ZERO_X;
            default -> DamageMultiplier.ONE_X;
        };
    }

    public static int extractIdFromUrl(String url) {
        String trimmed = url.endsWith("/") ? url.substring(0, url.length() - 1) : url;
        int lastSlash = trimmed.lastIndexOf('/');
        return Integer.parseInt(trimmed.substring(lastSlash + 1));
    }
}
