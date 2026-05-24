package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.TypeDTO;
import com.maurilioga.pokedex.domain.entity.GenerationEntity;
import com.maurilioga.pokedex.domain.entity.TypeEntity;
import org.springframework.stereotype.Component;

@Component
public class TypeMapper {

    public TypeEntity toEntity(TypeDTO dto, GenerationEntity generation) {
        return TypeEntity.builder()
            .id((long) dto.id())
            .name(dto.name())
            .damageClass(PokeApiUtils.toDamageClass(dto.damageClass() != null ? dto.damageClass().name() : null))
            .generation(generation)
            .build();
    }
}
