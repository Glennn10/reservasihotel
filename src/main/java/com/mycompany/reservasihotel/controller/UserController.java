package com.mycompany.reservasihotel.controller;

import com.mycompany.reservasihotel.entity.User;
import com.mycompany.reservasihotel.service.UserService;
import jakarta.inject.Inject;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import java.net.URI;

@Path("/user")
public class UserController {

    @Inject
    private UserService userService;

    @POST
    @Path("/register")
    @Consumes(MediaType.APPLICATION_FORM_URLENCODED)
    public Response registerUser(
            @FormParam("username") String username,
            @FormParam("password") String password) {
        
        User newUser = new User();
        newUser.setUsername(username);
        newUser.setPassword(password);
        newUser.setRole("GUEST");
        
        userService.registrasiUser(newUser);
        
        return Response.seeOther(URI.create("index.html")).build();
    }
}