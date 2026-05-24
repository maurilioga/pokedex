package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.PokemonLocationAreaEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PokemonLocationAreaRepository extends JpaRepository<PokemonLocationAreaEntity, Long> {
}
