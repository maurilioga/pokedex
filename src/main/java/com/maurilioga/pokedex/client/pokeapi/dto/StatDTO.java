package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public record StatDTO(
    int id,
    String name,
    @JsonProperty("game_index") Integer gameIndex,
    @JsonProperty("is_battle_only") boolean isBattleOnly,
    @JsonProperty("damage_class") NamedApiResource damageClass
) {}
