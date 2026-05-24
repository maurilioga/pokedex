package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.MoveLearnMethodEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface MoveLearnMethodRepository extends JpaRepository<MoveLearnMethodEntity, Long> {
    Optional<MoveLearnMethodEntity> findByName(String name);
}
