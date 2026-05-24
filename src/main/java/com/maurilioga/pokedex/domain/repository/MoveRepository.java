package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.MoveEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface MoveRepository extends JpaRepository<MoveEntity, Long> {
    Optional<MoveEntity> findByName(String name);
}
