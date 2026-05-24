package com.maurilioga.pokedex.domain.repository;

import com.maurilioga.pokedex.domain.entity.MachineEntity;
import org.springframework.data.jpa.repository.JpaRepository;

public interface MachineRepository extends JpaRepository<MachineEntity, Long> {
}
