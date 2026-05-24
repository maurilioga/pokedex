package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public record ItemDTO(
    int id,
    String name,
    Integer cost,
    @JsonProperty("fling_power") Integer flingPower,
    ItemSprites sprites,
    NamedApiResource category
) {

    public record ItemSprites(
        @JsonProperty("default") String defaultSprite
    ) {}
}
