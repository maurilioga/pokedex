package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.ItemDTO;
import com.maurilioga.pokedex.domain.entity.ItemCategoryEntity;
import com.maurilioga.pokedex.domain.entity.ItemEntity;
import org.springframework.stereotype.Component;

@Component
public class ItemMapper {

    public ItemEntity toEntity(ItemDTO dto, ItemCategoryEntity category) {
        return ItemEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .cost(dto.cost())
            .flingPower(dto.flingPower())
            .sprite(dto.sprites() != null ? dto.sprites().defaultSprite() : null)
            .itemCategory(category)
            .build();
    }
}
