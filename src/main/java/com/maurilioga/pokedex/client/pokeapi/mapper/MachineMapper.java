package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.MachineDTO;
import com.maurilioga.pokedex.domain.entity.*;
import org.springframework.stereotype.Component;

@Component
public class MachineMapper {

    public MachineEntity toEntity(MachineDTO dto, VersionGroupEntity versionGroup, ItemEntity item, MoveEntity move) {
        return MachineEntity.builder()
            .id((long) dto.id())
            .versionGroup(versionGroup)
            .item(item)
            .move(move)
            .build();
    }
}
