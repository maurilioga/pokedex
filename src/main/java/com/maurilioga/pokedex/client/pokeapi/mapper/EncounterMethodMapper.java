package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.EncounterMethodDTO;
import com.maurilioga.pokedex.domain.entity.EncounterMethodEntity;
import org.springframework.stereotype.Component;

@Component
public class EncounterMethodMapper {

    public EncounterMethodEntity toEntity(EncounterMethodDTO dto) {
        return EncounterMethodEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .order(dto.order())
            .build();
    }
}
