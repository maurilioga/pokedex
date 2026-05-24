package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.PokemonTypeEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PokemonTypeRepository extends JpaRepository<PokemonTypeEntity, Long> {
}
