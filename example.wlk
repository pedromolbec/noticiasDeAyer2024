object partida {

  method jugar(participante1, participante2){
      participante1.jugar()
      participante2.jugar()
  }

  method ganador(participante1, participante2){
    if(!participante1.haJugado() || !participante2.haJugado()){
      self.error("ambos jugadores deben haber jugado")
    } else {
      return [participante1,participante2].max({jugador => jugador.habilidad()})
    }  
  }
}

class Participante {
  
  var property haJugado = false
  var property habilidad

  method jugar(){
    haJugado = true
  }
}

object rojo inherits Participante(habilidad = 100){}
object azul inherits Participante(habilidad = 150){}

class Jugador inherits Participante {

    var property antiguedad
    var property cansancio = 50

    override method habilidad(){
      return antiguedad * 2 - cansancio
    } 

    method esTitular(){
      return antiguedad > 3
    } 

    method totalmenteCansado(){
      return cansancio > 100
    }

    method tomarBebidaEnergizante(){
     if(cansancio < 10){
     cansancio = 0
     } else {
     cansancio -= 10
     }
    }

    override method jugar(){
      if(!self.esTitular() && !self.totalmenteCansado()){
        self.error("el jugador no puede jugar")
      } else {
      haJugado = true
      cansancio += 20
      }
    }
}

const caps = new Jugador(antiguedad = 3, habilidad = 150)
const josedeodo = new Jugador(antiguedad = 3, habilidad = 150)

object faker inherits Jugador (habilidad = 200, antiguedad = 6){
    
    override method jugar(){
      habilidad += 20
    }

    var property tilteado = false

    method tiltearse(){
      tilteado = true
      habilidad = 0
    }

    method tomarTecito(){
      tilteado = false
      self.habilidad()
    }

}


class Equipo {
  var equipo = []

method habilidadEquipo() = equipo.sum({jugador => jugador.habilidad()})

method equipoJuega() = equipo.forEach({jugador => jugador.jugar()})

} 


