package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.MoveDTO;
import com.maurilioga.pokedex.domain.entity.GenerationEntity;
import com.maurilioga.pokedex.domain.entity.MoveEntity;
import com.maurilioga.pokedex.domain.entity.TypeEntity;
import org.springframework.stereotype.Component;

@Component
public class MoveMapper {

    public MoveEntity toEntity(MoveDTO dto, TypeEntity type, GenerationEntity generation) {
        return MoveEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .accuracy(dto.accuracy())
            .effectChance(dto.effectChance())
            .pp(dto.pp())
            .priority(dto.priority())
            .power(dto.power() != null ? dto.power() : 0)
            .damageClass(PokeApiUtils.toDamageClass(dto.damageClass() != null ? dto.damageClass().name() : null))
            .target(PokeApiUtils.toMoveTarget(dto.target() != null ? dto.target().name() : null))
            .type(type)
            .generation(generation)
            .build();
    }
}
