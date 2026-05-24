package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.VersionDTO;
import com.maurilioga.pokedex.domain.entity.VersionEntity;
import com.maurilioga.pokedex.domain.entity.VersionGroupEntity;
import org.springframework.stereotype.Component;

@Component
public class VersionMapper {

    public VersionEntity toEntity(VersionDTO dto, VersionGroupEntity versionGroup) {
        return VersionEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .versionGroup(versionGroup)
            .build();
    }
}
