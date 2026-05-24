package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.EncounterConditionDTO;
import com.maurilioga.pokedex.domain.entity.EncounterConditionEntity;
import org.springframework.stereotype.Component;

@Component
public class EncounterConditionMapper {

    public EncounterConditionEntity toEntity(EncounterConditionDTO dto) {
        return EncounterConditionEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .build();
    }
}
