package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.EncounterMethodVersionEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface EncounterMethodVersionRepository extends JpaRepository<EncounterMethodVersionEntity, Long> {
}
