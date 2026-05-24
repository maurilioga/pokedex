package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public record NatureDTO(
    int id,
    String name,
    @JsonProperty("decreased_stat") NamedApiResource decreasedStat,
    @JsonProperty("increased_stat") NamedApiResource increasedStat
) {}
