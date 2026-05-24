package com.maurilioga.pokedex.domain.converter;

import com.maurilioga.pokedex.domain.enums.MoveTarget;
import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

@Converter(autoApply = true)
public class MoveTargetConverter implements AttributeConverter<MoveTarget, String> {

    @Override
    public String convertToDatabaseColumn(MoveTarget attribute) {
        return attribute == null ? null : attribute.name();
    }

    @Override
    public MoveTarget convertToEntityAttribute(String dbData) {
        return dbData == null ? null : MoveTarget.valueOf(dbData);
    }
}
