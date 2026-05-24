package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.LocationAreaDTO;
import com.maurilioga.pokedex.domain.entity.LocationAreaEntity;
import com.maurilioga.pokedex.domain.entity.LocationEntity;
import org.springframework.stereotype.Component;

@Component
public class LocationAreaMapper {

    public LocationAreaEntity toEntity(LocationAreaDTO dto, LocationEntity location) {
        return LocationAreaEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .gameIndex(dto.gameIndex())
            .location(location)
            .build();
    }
}
