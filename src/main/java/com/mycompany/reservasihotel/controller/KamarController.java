package com.mycompany.reservasihotel.controller;

import com.mycompany.reservasihotel.entity.Kamar;
import com.mycompany.reservasihotel.service.KamarService;
import jakarta.inject.Inject;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import java.net.URI;
import java.util.List;

@Path("/kamar")
public class KamarController {

    @Inject
    private KamarService kamarService;

    @POST
    @Consumes(MediaType.APPLICATION_FORM_URLENCODED)
    public Response tambahKamarBaru(
            @FormParam("nomorKamar") String nomor,
            @FormParam("tipeKamar") String tipe,
            @FormParam("hargaPerMalam") Double harga) {
        
        Kamar kamarBaru = new Kamar();
        kamarBaru.setNomorKamar(nomor);
        kamarBaru.setTipeKamar(tipe);
        kamarBaru.setHargaPerMalam(harga);
        
        kamarService.tambahKamar(kamarBaru);
        
        return Response.seeOther(URI.create("pages/daftar_kamar.html")).build();
    }

    @GET
    @Produces(MediaType.APPLICATION_JSON)
    public List<Kamar> getDaftarKamar() {
        return kamarService.ambilSemuaKamar();
    }
}