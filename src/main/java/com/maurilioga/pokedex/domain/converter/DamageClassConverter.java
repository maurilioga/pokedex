package com.maurilioga.pokedex.domain.converter;

import com.maurilioga.pokedex.domain.enums.DamageClass;
import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

@Converter(autoApply = true)
public class DamageClassConverter implements AttributeConverter<DamageClass, String> {

    @Override
    public String convertToDatabaseColumn(DamageClass attribute) {
        return attribute == null ? null : attribute.name();
    }

    @Override
    public DamageClass convertToEntityAttribute(String dbData) {
        return dbData == null ? null : DamageClass.valueOf(dbData);
    }
}
