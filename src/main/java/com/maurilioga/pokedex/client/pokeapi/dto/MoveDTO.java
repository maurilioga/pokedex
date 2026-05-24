package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public record MoveDTO(
    int id,
    String name,
    Integer accuracy,
    @JsonProperty("effect_chance") Integer effectChance,
    Integer pp,
    Short priority,
    Integer power,
    @JsonProperty("damage_class") NamedApiResource damageClass,
    NamedApiResource target,
    NamedApiResource type,
    NamedApiResource generation
) {}
