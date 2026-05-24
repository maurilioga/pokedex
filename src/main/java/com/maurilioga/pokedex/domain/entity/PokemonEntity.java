package com.maurilioga.pokedex.domain.entity;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Entity
@Table(schema = "pokedex", name = "pokemon")
public class PokemonEntity implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(nullable = false)
    private String name;

    @Column(name = "base_experience")
    private Integer baseExperience;

    private Integer height;

    private Integer weight;

    @Column(name = "is_default")
    private Boolean isDefault;

    @Column(name = "\"order\"")
    private Integer order;

    @Column(name = "front_default")
    private String frontDefault;

    @Column(name = "front_shiny")
    private String frontShiny;

    @Column(name = "front_female")
    private String frontFemale;

    @Column(name = "front_shiny_female")
    private String frontShinyFemale;

    @Column(name = "back_default")
    private String backDefault;

    @Column(name = "back_shiny")
    private String backShiny;

    @Column(name = "back_female")
    private String backFemale;

    @Column(name = "back_shiny_female")
    private String backShinyFemale;

    @Column(name = "latest_cry")
    private String latestCry;

    @Column(name = "legacy_cry")
    private Short legacyCry;
}
