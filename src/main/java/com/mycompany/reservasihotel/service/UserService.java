package com.mycompany.reservasihotel.service;

import com.mycompany.reservasihotel.entity.User;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class UserService {

    @PersistenceContext(unitName = "my_persistence_unit")
    private EntityManager em;

    public void registrasiUser(User user) {
        em.persist(user);
    }

    public List<User> ambilSemuaUser() {
        return em.createQuery("SELECT u FROM User u", User.class).getResultList();
    }
}