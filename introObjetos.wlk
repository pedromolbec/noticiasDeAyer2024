object homero {
    var donas = 0

    method comerDonas(){donas -= 1}

    method comprarDonas(){donas += 12}

    method estaDistraido()= donas < 2


}
object patoBalacin {

    method estaDistraido() = false

}

object lenny {
    var cantidadTomada = 0

    method tomarCerveza(){cantidadTomada += 1}

    method estaDistraido(){return cantidadTomada > 3}
}

object mrBurns {
    var millonario = true

    method millonario(){return millonario}

    method despojarRiquezas(){millonario = false}
}

object plantaNuclear {
    var encargado = homero
    var barrasUranio = 0

    method encargado(nuevoEncargado){encargado = nuevoEncargado}

    method estaEnPeligro(){
        return (barrasUranio > 10000 && encargado.estaDistraido()) || !mrBurns.millonario()
    }

    method cargamentoUranio(cantidad) {barrasUranio += cantidad}

}