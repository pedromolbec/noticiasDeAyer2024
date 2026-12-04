class Cliente {

    const metodoPago
    var property salarioMensual  

    method leAlcanzaPara(valor) = metodoPago.puedePagar(valor)

    method cuantoPaga(cuenta){
        return cuenta + propina.monto(cuenta,salarioMensual)
    }

    var propina
    method propina(nuevaPropina){
        propina = nuevaPropina
    }
}

class Efectivo {
    var limite
    method puedePagar(valor) = valor >= limite
}

object tarjetaDeCredito{
    method puedePagar(valor) = true
}

object comun {
    method monto(cuenta,_){
        return cuenta*0.1
    }
}

class Comedido {
    var montoMaximo
    method monto(cuenta,_) = montoMaximo.min(cuenta*0.2)
}

object amarrete {
    method monto(cuenta,_) = 0 
}

object salario {
    method monto(cuenta,salarioMensual) = salarioMensual*0.01
}

