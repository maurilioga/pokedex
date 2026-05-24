package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;

public record TypeDTO(
    int id,
    String name,
    @JsonProperty("damage_class") NamedApiResource damageClass,
    NamedApiResource generation,
    @JsonProperty("damage_relations") TypeRelations damageRelations
) {

    public record TypeRelations(
        @JsonProperty("double_damage_to") List<NamedApiResource> doubleDamageTo,
        @JsonProperty("half_damage_to") List<NamedApiResource> halfDamageTo,
        @JsonProperty("no_damage_to") List<NamedApiResource> noDamageTo,
        @JsonProperty("double_damage_from") List<NamedApiResource> doubleDamageFrom,
        @JsonProperty("half_damage_from") List<NamedApiResource> halfDamageFrom,
        @JsonProperty("no_damage_from") List<NamedApiResource> noDamageFrom
    ) {}
}
