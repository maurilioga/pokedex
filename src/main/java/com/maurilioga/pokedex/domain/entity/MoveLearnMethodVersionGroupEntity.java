package com.maurilioga.pokedex.domain.entity;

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
@Table(schema = "pokedex", name = "move_learn_method_version_group")
public class MoveLearnMethodVersionGroupEntity implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "move_learn_method_id", nullable = false)
    private MoveLearnMethodEntity moveLearnMethod;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "version_group_id", nullable = false)
    private VersionGroupEntity versionGroup;
}
