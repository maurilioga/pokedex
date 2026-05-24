package com.maurilioga.pokedex.client.pokeapi.mapper;

import com.maurilioga.pokedex.client.pokeapi.dto.PokemonDTO;
import com.maurilioga.pokedex.domain.entity.*;
import org.springframework.stereotype.Component;

@Component
public class PokemonMapper {

    public PokemonEntity toEntity(PokemonDTO dto) {
        return PokemonEntity.builder()
            .id(dto.id())
            .name(dto.name())
            .baseExperience(dto.baseExperience())
            .height(dto.height())
            .weight(dto.weight())
            .isDefault(dto.isDefault())
            .order(dto.order())
            .frontDefault(dto.sprites() != null ? dto.sprites().frontDefault() : null)
            .frontShiny(dto.sprites() != null ? dto.sprites().frontShiny() : null)
            .frontFemale(dto.sprites() != null ? dto.sprites().frontFemale() : null)
            .frontShinyFemale(dto.sprites() != null ? dto.sprites().frontShinyFemale() : null)
            .backDefault(dto.sprites() != null ? dto.sprites().backDefault() : null)
            .backShiny(dto.sprites() != null ? dto.sprites().backShiny() : null)
            .backFemale(dto.sprites() != null ? dto.sprites().backFemale() : null)
            .backShinyFemale(dto.sprites() != null ? dto.sprites().backShinyFemale() : null)
            .latestCry(dto.cries() != null ? dto.cries().latest() : null)
            .build();
    }

    public PokemonAbilityEntity toPokemonAbility(PokemonDTO.PokemonAbilitySlot slot, PokemonEntity pokemon, AbilityEntity ability) {
        return PokemonAbilityEntity.builder()
            .isHidden(slot.isHidden())
            .slot(slot.slot())
            .pokemon(pokemon)
            .ability(ability)
            .build();
    }

    public PokemonMoveEntity toPokemonMove(PokemonEntity pokemon, MoveEntity move) {
        return PokemonMoveEntity.builder()
            .pokemon(pokemon)
            .move(move)
            .build();
    }

    public PokemonStatEntity toPokemonStat(PokemonDTO.PokemonStatSlot slot, PokemonEntity pokemon, StatEntity stat) {
        return PokemonStatEntity.builder()
            .effort(slot.effort())
            .baseStat(slot.baseStat())
            .pokemon(pokemon)
            .stat(stat)
            .build();
    }

    public PokemonTypeEntity toPokemonType(PokemonDTO.PokemonTypeSlot slot, PokemonEntity pokemon, TypeEntity type) {
        return PokemonTypeEntity.builder()
            .slot(slot.slot())
            .pokemon(pokemon)
            .type(type)
            .build();
    }

    public PokemonHeldItemEntity toPokemonHeldItem(PokemonDTO.PokemonHeldItemSlot.VersionDetail detail,
                                                    PokemonEntity pokemon, ItemEntity item, VersionEntity version) {
        return PokemonHeldItemEntity.builder()
            .rarity(detail.rarity())
            .pokemon(pokemon)
            .item(item)
            .version(version)
            .build();
    }
}
