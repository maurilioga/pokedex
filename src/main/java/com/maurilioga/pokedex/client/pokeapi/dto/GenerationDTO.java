package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public record GenerationDTO(
    int id,
    String name,
    @JsonProperty("main_region") NamedApiResource mainRegion
) {}
