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
    const pedidos= []

    method agregarPedidos(unPedido) {
      pedidos.add(unPedido)
    }
    method totalPasajerosenPedidos() {
      return pedidos.sum({p=>p.cantidadDePasajeros()})
    }
    method pedidosQueNoPuedenSerSatisfechos() {
      return pedidos.filter({p=>self.pedidosQuePuedenSerSatisfechosPor(p)})
    }
    method pedidosQuePuedenSerSatisfechosPor(unPedido) {
      return pedidos.any({a=>unPedido.puedeSatisfacerlo(a)})
    }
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

class Pedido{
    const distancia
    var property tiempoMaximo
    var property cantidadDePasajeros
    const property coloresIncompatibles= #{}
    method velocidadRequerida() {
      return distancia.div(tiempoMaximo)
    }
    method puedeSatisfacerlo(unAuto) {
      return unAuto.velocidad()>= self.velocidadRequerida()+ 10 
      && unAuto.capacidad() >= cantidadDePasajeros 
      && not coloresIncompatibles.contains(unAuto.color())
    }
    method agregarColorIncompatible(unColor) {
      coloresIncompatibles.add(unColor)
    }
    method acelerar() {
      tiempoMaximo =(tiempoMaximo-1).max(0)
    }
    method relajar() {
      tiempoMaximo= tiempoMaximo + 1
    }
}