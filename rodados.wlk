class Corsita {
    var color
    method color() = color
    method capacidad()= 4
    method velocidad()= 150
    method peso() =1300
    method pintarDe(unColor){color=unColor}
}

class Kwid {
  var tieneTanqueAdicional
  method capacidad()= if(tieneTanqueAdicional) 3 else 4
  method velocidad()= if(tieneTanqueAdicional) 100 else 120
  method peso()= 1200 + if(tieneTanqueAdicional) 150 else 0
  method color()="azul"
  method ponerTanqueAdicional(){tieneTanqueAdicional=true}
  method sacarTanqueAdicional() {tieneTanqueAdicional=false}
}

object traffic {
  var interior= comodo
  var motor= pulenta
  method cambiarInterior(unInterior){interior=unInterior}
  method cambiarMotor(unMotor){motor=unMotor}
  method color()="blanco"
  method peso()=4000+ interior.peso()+ motor.peso()
  method velocidad()= motor.velocidad()
  method capacidad()=interior.capacidad()
}

object comodo {
  method capacidad()=5
  method peso()=700
}
object popular {
  method capacidad()=12
  method peso()=1000
}
object pulenta {
  method peso()= 800
  method velocidad()=130
}
object bataton{
  method peso()= 500
  method velocidad()=80
}

class AutoEspecial{
    const property capacidad 
    const property peso 
    const property velocidad 
    var color
    method pintarDe(unColor){color=unColor}

}

class Dependencia{
    const flota= []
    const empleados

    method agregarAFlota(rodado) {
      flota.add(rodado)
    }
    method quitarDeFlota(rodado) {
      flota.remove(rodado)
    }
    method pesoTotalFlota() {
      return flota.sum({r => r.peso()})
    }
    method estaBienEquipada() {
      return flota.size()> 3 && self.todosPuedenIrA(100)
    }
    method todosPuedenIrA(velocidad) {
      return flota.all({f=>f.velocidad()>= velocidad})
    }
    method capacidadTotalEnColor(color) {
      return self.rodadosDeColor(color).sum({r=>r.velocidad()})
    }
    method rodadosDeColor(color) {
      return flota.filter({r=>r.color()==color})
    }
    method rodadoMasRapido() {
      return flota.max({r=>r.velocidad()})
    }
    method capacidadFaltante() {
      return flota.sum({f=>f.capacidad()})
    }
    method esGrande() {
      empleados >=40 && flota.size() > 5
    }

}
