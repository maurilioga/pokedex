package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.VersionGroupDTO;
import com.maurilioga.pokedex.domain.entity.GenerationEntity;
import com.maurilioga.pokedex.domain.entity.VersionGroupEntity;
import org.springframework.stereotype.Component;

@Component
public class VersionGroupMapper {

    public VersionGroupEntity toEntity(VersionGroupDTO dto, GenerationEntity generation) {
        return VersionGroupEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .order(dto.order())
            .generation(generation)
            .build();
    }
}
