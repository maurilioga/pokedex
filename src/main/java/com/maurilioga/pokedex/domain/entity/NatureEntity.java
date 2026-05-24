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
@Table(schema = "pokedex", name = "nature")
public class NatureEntity implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String name;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "decreased_stat", nullable = false)
    private StatEntity decreasedStat;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "increased_stat", nullable = false)
    private StatEntity increasedStat;
}
