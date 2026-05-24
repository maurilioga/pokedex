package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.EncounterConditionValueDTO;
import com.maurilioga.pokedex.domain.entity.EncounterConditionEntity;
import com.maurilioga.pokedex.domain.entity.EncounterConditionValueEntity;
import org.springframework.stereotype.Component;

@Component
public class EncounterConditionValueMapper {

    public EncounterConditionValueEntity toEntity(EncounterConditionValueDTO dto, EncounterConditionEntity condition) {
        return EncounterConditionValueEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .encounterCondition(condition)
            .build();
    }
}
