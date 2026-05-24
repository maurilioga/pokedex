package com.maurilioga.pokedex.domain.entity;

import com.maurilioga.pokedex.domain.enums.DamageClass;
import com.maurilioga.pokedex.domain.enums.MoveTarget;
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
@Table(schema = "pokedex", name = "move")
public class MoveEntity implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    private Integer accuracy;

    @Column(name = "effect_chance")
    private Integer effectChance;

    private Integer pp;

    private Short priority;

    @Column(nullable = false)
    private Integer power;

    @Column(name = "damage_class", nullable = false)
    private DamageClass damageClass;

    @Column(nullable = false)
    private MoveTarget target;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "type_id", nullable = false)
    private TypeEntity type;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "generation_id", nullable = false)
    private GenerationEntity generation;
}
