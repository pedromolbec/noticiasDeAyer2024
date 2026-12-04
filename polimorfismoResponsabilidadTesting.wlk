object river {
    var dineroEnCaja = 1000000
    var cantSocios = 67000

    method dinero() = dineroEnCaja + cantSocios * 13000

    method hinchasEnCancha() = 10000 + cantSocios * 2

    method capacidadOfensiva() = self.dinero() / 1000000

    method hacerConcierto(artista) {dineroEnCaja += artista.recaudacion()}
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