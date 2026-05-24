package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public record EncounterMethodDTO(
    int id,
    String name,
    @JsonProperty("order") Integer order
) {}
