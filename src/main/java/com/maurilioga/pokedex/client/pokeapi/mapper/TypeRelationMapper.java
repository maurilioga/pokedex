package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.TypeDTO;
import com.maurilioga.pokedex.domain.entity.TypeEntity;
import com.maurilioga.pokedex.domain.entity.TypeRelationEntity;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;

@Component
public class TypeRelationMapper {

    public List<TypeRelationEntity> toEntities(TypeDTO dto, TypeEntity attackingType, TypeDTO.TypeRelations relations) {
        List<TypeRelationEntity> result = new ArrayList<>();

        if (relations == null) return result;

        addAll(result, relations.doubleDamageTo(), attackingType, "double_damage_to");
        addAll(result, relations.halfDamageTo(), attackingType, "half_damage_to");
        addAll(result, relations.noDamageTo(), attackingType, "no_damage_to");

        return result;
    }

    private void addAll(List<TypeRelationEntity> list, List<com.maurilioga.pokedex.client.pokeapi.dto.NamedApiResource> targets,
                        TypeEntity attackingType, String relationType) {
        if (targets == null) return;
        for (var target : targets) {
            list.add(TypeRelationEntity.builder()
                .multiplier(PokeApiUtils.toDamageMultiplier(relationType))
                .attackingType(attackingType)
                .build());
        }
    }

    public TypeDTO.TypeRelations extractRelations(TypeDTO dto) {
        return dto.damageRelations();
    }
}
