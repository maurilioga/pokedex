package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.PokemonMoveEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PokemonMoveRepository extends JpaRepository<PokemonMoveEntity, Long> {
}
