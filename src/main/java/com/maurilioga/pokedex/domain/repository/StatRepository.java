package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.StatEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface StatRepository extends JpaRepository<StatEntity, Long> {
    Optional<StatEntity> findByName(String name);
}
