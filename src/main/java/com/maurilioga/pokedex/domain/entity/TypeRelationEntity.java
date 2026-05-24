package com.maurilioga.pokedex.domain.entity;

import com.maurilioga.pokedex.domain.enums.DamageMultiplier;
import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
@Entity
@Table(schema = "pokedex", name = "type_relation")
public class TypeRelationEntity implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private DamageMultiplier multiplier;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "attacking_type", nullable = false)
    private TypeEntity attackingType;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "defending_type", nullable = false)
    private TypeEntity defendingType;
}
