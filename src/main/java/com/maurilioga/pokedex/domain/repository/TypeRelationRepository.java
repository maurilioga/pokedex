package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.TypeRelationEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface TypeRelationRepository extends JpaRepository<TypeRelationEntity, Long> {
}
