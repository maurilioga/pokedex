package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.EncounterMethodEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface EncounterMethodRepository extends JpaRepository<EncounterMethodEntity, Long> {
    Optional<EncounterMethodEntity> findByName(String name);
}
