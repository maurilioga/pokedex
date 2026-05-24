package com.maurilioga.pokedex.domain.entity;

import com.maurilioga.pokedex.domain.enums.DamageClass;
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
@Table(schema = "pokedex", name = "stat")
public class StatEntity implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    @Column(name = "game_index")
    private Integer gameIndex;

    @Column(name = "is_battle_only", nullable = false)
    private Boolean isBattleOnly;

    @Column(name = "damage_class", nullable = false)
    private DamageClass damageClass;
}
