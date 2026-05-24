package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.PokemonStatEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PokemonStatRepository extends JpaRepository<PokemonStatEntity, Long> {
}
