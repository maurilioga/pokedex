package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.EncounterConditionEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface EncounterConditionRepository extends JpaRepository<EncounterConditionEntity, Long> {
    Optional<EncounterConditionEntity> findByName(String name);
}
