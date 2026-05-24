package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.StatDTO;
import com.maurilioga.pokedex.domain.entity.StatEntity;
import org.springframework.stereotype.Component;

@Component
public class StatMapper {

    public StatEntity toEntity(StatDTO dto) {
        return StatEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .gameIndex(dto.gameIndex())
            .isBattleOnly(dto.isBattleOnly())
            .damageClass(PokeApiUtils.toDamageClass(dto.damageClass() != null ? dto.damageClass().name() : null))
            .build();
    }
}
