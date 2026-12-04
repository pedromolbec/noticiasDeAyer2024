
class Cliente {

    var property salarioMensual  

    method cuantoPaga()
}

class ClienteComun inherits Cliente {
    method cuantoPaga(cuenta){
        return cuenta + cuenta*0.1
    }
}

class ClienteComedido inherits Cliente {
    
    const montoMaximo

    method cuantoPaga(cuenta){
        if(cuenta > montoMaximo){
            return montoMaximo
        } else {
            return cuenta + cuenta*0.2
        }
    }
}

class ClienteAmarrete inherits Cliente {
    
    method cuantoPaga(cuenta){
        return cuenta
        }
    
}

class ClienteSalario inherits Cliente {

    method cuantoPaga(cuenta){
        return cuenta + self.salarioMensual()*0.01
    }
}