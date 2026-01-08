package com.mycompany.reservasihotel.controller;

import com.mycompany.reservasihotel.entity.Reservation;
import com.mycompany.reservasihotel.service.ReservationService;
import jakarta.inject.Inject;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import java.util.List;

@Path("/reservation")
public class ReservationController {

    @Inject
    private ReservationService reservationService;

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    public List<Reservation> getAll() {
        return reservationService.ambilSemuaReservasi();
    }
}