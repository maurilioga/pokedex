package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;

public record MachineDTO(
    int id,
    @JsonProperty("version_group") NamedApiResource versionGroup,
    NamedApiResource item,
    NamedApiResource move
) {}
