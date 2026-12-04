
object arbitro {

    method equipoGanador(local,visitante){
        const golesLocal = local.goles(visitante)
        const golesVisitante = visitante.goles(local)

        if (golesLocal == golesVisitante){
            return self.definirPorPenales(local, visitante)
        }

        return if (golesLocal > golesVisitante) local else visitante
    }

    method definirPorPenales(local,visitante) = [local,visitante].anyOne()
}

object river {
    var dineroEnCaja = 1000000
    var cantSocios = 67000

    method dinero() = dineroEnCaja + cantSocios * 13000

    method hinchasEnCancha() = 10000 + cantSocios * 2

    method capacidadOfensiva() = self.dinero() / 1000000

    method hacerConcierto(artista) {dineroEnCaja += artista.recaudacion()}

    method goles(rival) = (self.dinero() - rival.dinero()).abs() / 1000000
}



object boca {
    method hinchasEnCancha() = 54000

    var deudas = 0
    var ingresos = 0

    method ingresos() = ingresos
    method deudas() = deudas
    method ingresos(ingreso){ingresos = ingreso}
    method deudas(deuda){deudas = deuda}

    method goles(rival) = 1 + (self.dinero() - rival.dinero()).abs() / 3

    method dinero() = self.ingresos() - self.deudas()

    method venderJugador(jugador) {ingresos += jugador.valor()}

    method agregarDeuda(suma) {deudas += suma}


    method capacidadOfensiva(){return if (self.estaEnMalMomento()) 25 else 40}    

    method estaEnMalMomento() = 2*self.deudas() > self.ingresos()

}

object cachoPanceta {
    var valor = 1000000
}
    
object francoFranco {
    var valor = 1500000
}

object lali {
    method recaudacion() = 5000000
}

object mana {
    method recaudacion() = 3500000
}

object karolG {
    method recaudacion() = lali.recaudacion()
}