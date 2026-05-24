package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.EncounterConditionValueEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface EncounterConditionValueRepository extends JpaRepository<EncounterConditionValueEntity, Long> {
}
