package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.VersionGroupEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface VersionGroupRepository extends JpaRepository<VersionGroupEntity, Long> {
    Optional<VersionGroupEntity> findByName(String name);
}
