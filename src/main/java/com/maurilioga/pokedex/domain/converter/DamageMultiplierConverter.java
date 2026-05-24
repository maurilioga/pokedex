package com.maurilioga.pokedex.domain.converter;

import com.maurilioga.pokedex.domain.enums.DamageMultiplier;
import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

@Converter(autoApply = true)
public class DamageMultiplierConverter implements AttributeConverter<DamageMultiplier, String> {

    @Override
    public String convertToDatabaseColumn(DamageMultiplier attribute) {
        return attribute == null ? null : attribute.getDamageMultiplier();
    }

    @Override
    public DamageMultiplier convertToEntityAttribute(String dbData) {
        return dbData == null ? null : DamageMultiplier.fromDbValue(dbData);
    }
}
