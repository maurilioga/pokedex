package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.RegionEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface RegionRepository extends JpaRepository<RegionEntity, Long> {
    Optional<RegionEntity> findByName(String name);
}
