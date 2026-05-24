package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.PokemonHeldItemEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PokemonHeldItemRepository extends JpaRepository<PokemonHeldItemEntity, Long> {
}
