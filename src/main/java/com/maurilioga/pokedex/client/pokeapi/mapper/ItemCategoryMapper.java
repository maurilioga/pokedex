package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.ItemCategoryDTO;
import com.maurilioga.pokedex.domain.entity.ItemCategoryEntity;
import org.springframework.stereotype.Component;

@Component
public class ItemCategoryMapper {

    public ItemCategoryEntity toEntity(ItemCategoryDTO dto) {
        return ItemCategoryEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .build();
    }
}
