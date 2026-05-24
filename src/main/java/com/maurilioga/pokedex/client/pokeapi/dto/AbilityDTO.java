package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public record AbilityDTO(
    int id,
    String name,
    @JsonProperty("is_main_series") boolean isMainSeries,
    NamedApiResource generation
) {}
