package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.RegionDTO;
import com.maurilioga.pokedex.domain.entity.GenerationEntity;
import com.maurilioga.pokedex.domain.entity.RegionEntity;
import org.springframework.stereotype.Component;

@Component
public class RegionMapper {

    public RegionEntity toEntity(RegionDTO dto, GenerationEntity mainGeneration) {
        return RegionEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .mainGeneration(mainGeneration)
            .build();
    }
}
