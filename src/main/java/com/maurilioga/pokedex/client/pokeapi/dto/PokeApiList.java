package com.maurilioga.pokedex.client.pokeapi.dto;

import java.util.List;

public record PokeApiList(
    int count,
    String next,
    String previous,
    List<NamedApiResource> results
) {}
