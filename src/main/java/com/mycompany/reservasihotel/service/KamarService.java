package com.mycompany.reservasihotel.service;

import com.mycompany.reservasihotel.entity.Kamar;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class KamarService {

    @PersistenceContext(unitName = "my_persistence_unit")
    private EntityManager em;

    public void tambahKamar(Kamar kamar) {
        em.persist(kamar);
    }

    public List<Kamar> ambilSemuaKamar() {
        return em.createQuery("SELECT k FROM Kamar k", Kamar.class).getResultList();
    }
}