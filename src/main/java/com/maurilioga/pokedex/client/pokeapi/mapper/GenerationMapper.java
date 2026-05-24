package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.GenerationDTO;
import com.maurilioga.pokedex.domain.entity.GenerationEntity;
import org.springframework.stereotype.Component;

@Component
public class GenerationMapper {

    public GenerationEntity toEntity(GenerationDTO dto) {
        return GenerationEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .build();
    }
}
