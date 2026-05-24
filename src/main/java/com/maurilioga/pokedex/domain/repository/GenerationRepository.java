package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.GenerationEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface GenerationRepository extends JpaRepository<GenerationEntity, Long> {
    Optional<GenerationEntity> findByName(String name);
}
