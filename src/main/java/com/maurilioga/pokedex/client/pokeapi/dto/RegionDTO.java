package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public record RegionDTO(
    int id,
    String name,
    @JsonProperty("main_generation") NamedApiResource mainGeneration
) {}
