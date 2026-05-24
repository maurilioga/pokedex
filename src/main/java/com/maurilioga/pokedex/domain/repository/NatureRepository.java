package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.NatureEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface NatureRepository extends JpaRepository<NatureEntity, Long> {
    Optional<NatureEntity> findByName(String name);
}
