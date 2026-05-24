package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.AbilityEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface AbilityRepository extends JpaRepository<AbilityEntity, Long> {
    Optional<AbilityEntity> findByName(String name);
}
