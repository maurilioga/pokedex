package com.maurilioga.pokedex.client.pokeapi.dto;

public record EncounterConditionValueDTO(
    int id,
    String name,
    NamedApiResource condition
) {}
