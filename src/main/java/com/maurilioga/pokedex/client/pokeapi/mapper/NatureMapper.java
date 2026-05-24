package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.NatureDTO;
import com.maurilioga.pokedex.domain.entity.NatureEntity;
import com.maurilioga.pokedex.domain.entity.StatEntity;
import org.springframework.stereotype.Component;

@Component
public class NatureMapper {

    public NatureEntity toEntity(NatureDTO dto, StatEntity decreasedStat, StatEntity increasedStat) {
        return NatureEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .decreasedStat(decreasedStat)
            .increasedStat(increasedStat)
            .build();
    }
}
