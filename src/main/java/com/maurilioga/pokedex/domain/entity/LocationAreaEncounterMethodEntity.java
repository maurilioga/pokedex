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
@Table(schema = "pokedex", name = "location_area_encounter_method")
public class LocationAreaEncounterMethodEntity implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "location_area_id", nullable = false)
    private LocationAreaEntity locationArea;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "encounter_method_id", nullable = false)
    private EncounterMethodEntity encounterMethod;
}
