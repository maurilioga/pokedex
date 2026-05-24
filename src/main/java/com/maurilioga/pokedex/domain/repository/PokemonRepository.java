package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.PokemonEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface PokemonRepository extends JpaRepository<PokemonEntity, Integer> {
    Optional<PokemonEntity> findByName(String name);
}
