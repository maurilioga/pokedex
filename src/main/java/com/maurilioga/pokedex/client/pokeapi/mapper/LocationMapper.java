package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.LocationDTO;
import com.maurilioga.pokedex.domain.entity.LocationEntity;
import com.maurilioga.pokedex.domain.entity.RegionEntity;
import org.springframework.stereotype.Component;

@Component
public class LocationMapper {

    public LocationEntity toEntity(LocationDTO dto, RegionEntity region) {
        return LocationEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .region(region)
            .build();
    }
}
