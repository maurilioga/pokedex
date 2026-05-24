package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.ItemCategoryEntity;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface ItemCategoryRepository extends JpaRepository<ItemCategoryEntity, Long> {
    Optional<ItemCategoryEntity> findByName(String name);
}
