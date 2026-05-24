package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.AbilityDTO;
import com.maurilioga.pokedex.domain.entity.AbilityEntity;
import com.maurilioga.pokedex.domain.entity.GenerationEntity;
import org.springframework.stereotype.Component;

@Component
public class AbilityMapper {

    public AbilityEntity toEntity(AbilityDTO dto, GenerationEntity generation) {
        return AbilityEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .isMainSeries(dto.isMainSeries())
            .generation(generation)
            .build();
    }
}
