import vehiculos.*
import ciudades.*
object luke{
    var cantidadViajes = 0
    var recuerdo = null
    var vehiculo = alambiqueVeloz

    method cantidadViajes() = cantidadViajes 

    method viajar(lugar){
        if (lugar.puedeLlegar(vehiculo)) {
            cantidadViajes = cantidadViajes + 1
            recuerdo = lugar.recuerdoTipico()
            vehiculo.desgaste()
        }
    }
    method recuerdo() = recuerdo
    method vehiculo(nuevo) {vehiculo = nuevo}
}

object centroDeInscripcion {
    const listaDeAceptados = []
    const listaDeRechazados = []
    var ciudadDeLaCarrera = buenosAires

    method cambiarCiudad(unaCiudad) {ciudadDeLaCarrera = unaCiudad}

    method registrarParticipante(unVehiculo, ciudad) {
        if (not self.puedeCompetir(unVehiculo, ciudad)) {
            self.registrarParticipanteEnListaDeRechazados(unVehiculo)
        }
        else {
            self.registrarParticipanteEnListaDeAceptados(unVehiculo)
        }
        self.replanificarCarreraSiHayRechazados(ciudad)
    }

    method replanificarCarreraSiHayRechazados(unaCiudad) {
        if (listaDeRechazados.isEmpty()) {
            self.replanificarCarrera(unaCiudad)
        }
    }

    method replanificarCarrera(unaCiudad) {
        self.cambiarCiudad(unaCiudad)
        listaDeAceptados.forEach({unVehiculo => self.registrarParticipante(unVehiculo, unaCiudad)})
        listaDeRechazados.forEach({unVehiculo => self.registrarParticipante(unVehiculo, unaCiudad)})
    }

    method puedeCompetir(unVehiculo, ciudad) {
        return ciudad.puedeLlegar(unVehiculo)
    }

    method registrarParticipanteEnListaDeRechazados(unVehiculo) {
        listaDeRechazados.add(unVehiculo)
    }

    method registrarParticipanteEnListaDeAceptados(unVehiculo) {
        listaDeAceptados.add(unVehiculo)
    }
}

object carrera {

    method realizarCarrera() {
        
    }
}