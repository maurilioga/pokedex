package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public record VersionDTO(
    int id,
    String name,
    @JsonProperty("version_group") NamedApiResource versionGroup
) {}
