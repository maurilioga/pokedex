package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public record LocationAreaDTO(
    int id,
    String name,
    @JsonProperty("game_index") Integer gameIndex,
    NamedApiResource location
) {}
