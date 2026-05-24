package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.MoveLearnMethodDTO;
import com.maurilioga.pokedex.domain.entity.MoveLearnMethodEntity;
import org.springframework.stereotype.Component;

@Component
public class MoveLearnMethodMapper {

    public MoveLearnMethodEntity toEntity(MoveLearnMethodDTO dto) {
        return MoveLearnMethodEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .build();
    }
}
