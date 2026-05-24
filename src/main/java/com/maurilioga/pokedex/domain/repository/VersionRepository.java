package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.VersionEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface VersionRepository extends JpaRepository<VersionEntity, Long> {
    Optional<VersionEntity> findByName(String name);
}
