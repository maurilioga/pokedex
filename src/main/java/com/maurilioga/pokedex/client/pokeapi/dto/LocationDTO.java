package com.maurilioga.pokedex.client.pokeapi.dto;

public record LocationDTO(
    int id,
    String name,
    NamedApiResource region
) {}
