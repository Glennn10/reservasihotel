package com.mycompany.reservasihotel.service;

import com.mycompany.reservasihotel.entity.Reservation;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class ReservationService {

    @PersistenceContext(unitName = "my_persistence_unit")
    private EntityManager em;

    public void buatReservasi(Reservation res) {
        em.persist(res);
    }

    public List<Reservation> ambilSemuaReservasi() {
        return em.createQuery("SELECT r FROM Reservation r", Reservation.class).getResultList();
    }
}
