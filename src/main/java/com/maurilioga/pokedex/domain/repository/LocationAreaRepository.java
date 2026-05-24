package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.LocationAreaEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface LocationAreaRepository extends JpaRepository<LocationAreaEntity, Long> {
}
