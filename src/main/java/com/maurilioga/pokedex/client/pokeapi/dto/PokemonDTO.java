package com.maurilioga.pokedex.client.pokeapi.dto;

import com.fasterxml.jackson.annotation.JsonProperty;
import java.util.List;

public record PokemonDTO(
    int id,
    String name,
    @JsonProperty("base_experience") Integer baseExperience,
    Integer height,
    Integer weight,
    @JsonProperty("is_default") boolean isDefault,
    @JsonProperty("order") Integer order,
    PokemonSprites sprites,
    PokemonCries cries,
    List<PokemonAbilitySlot> abilities,
    List<PokemonMoveSlot> moves,
    List<PokemonStatSlot> stats,
    List<PokemonTypeSlot> types,
    @JsonProperty("held_items") List<PokemonHeldItemSlot> heldItems
) {

    public record PokemonSprites(
        @JsonProperty("front_default") String frontDefault,
        @JsonProperty("front_shiny") String frontShiny,
        @JsonProperty("front_female") String frontFemale,
        @JsonProperty("front_shiny_female") String frontShinyFemale,
        @JsonProperty("back_default") String backDefault,
        @JsonProperty("back_shiny") String backShiny,
        @JsonProperty("back_female") String backFemale,
        @JsonProperty("back_shiny_female") String backShinyFemale
    ) {}

    public record PokemonCries(
        String latest,
        String legacy
    ) {}

    public record PokemonAbilitySlot(
        @JsonProperty("is_hidden") boolean isHidden,
        int slot,
        NamedApiResource ability
    ) {}

    public record PokemonMoveSlot(
        NamedApiResource move
    ) {}

    public record PokemonStatSlot(
        @JsonProperty("base_stat") int baseStat,
        int effort,
        NamedApiResource stat
    ) {}

    public record PokemonTypeSlot(
        int slot,
        NamedApiResource type
    ) {}

    public record PokemonHeldItemSlot(
        NamedApiResource item,
        @JsonProperty("version_details") List<VersionDetail> versionDetails
    ) {

        public record VersionDetail(
            int rarity,
            NamedApiResource version
        ) {}
    }
}
