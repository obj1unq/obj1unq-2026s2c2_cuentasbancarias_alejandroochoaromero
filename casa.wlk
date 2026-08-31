object casa {
    var cuentaBancaria = cuentaCorriente
    var gastosDelMes = 0
    var mesActual = 1

    method cuentaBancaria() {
      return cuentaBancaria
    }
    method cuentaBancaria(_cuentaBancaria) {
      cuentaBancaria = _cuentaBancaria
    }

    method gastoEnLaCasa(cantGasto) {
        cuentaBancaria.retirarSaldo(cantGasto)
        gastosDelMes = gastosDelMes + cantGasto
    }

    method mesActual() {
        mesActual = mesActual + 1
        gastosDelMes = 0
    }

    method gastoDelMes() {
        return gastosDelMes
    } 
}


object cuentaCorriente {
    var saldo = 0

    method saldo() {
        return saldo
    }

    method retirarSaldo(cantSaldo) {
        saldo = saldo - cantSaldo
    }

    method depositarSaldo(cantSaldo) {
        saldo = saldo + cantSaldo
    }  

}

object cuentaGastosDeMantenimiento {
    var saldo = 0
    var costeOperacion = 0

    method saldo() {
        return saldo
    }

    method retirarSaldo(cantSaldo) {
        saldo = saldo - cantSaldo
    }

    method depositarSaldo(cantSaldo) {
        self.validarDeposito(cantSaldo)
        saldo = saldo + cantSaldo - costeOperacion
    }  

    method costeOperacion() {
        return costeOperacion
      
    }
    method costeOperacion(_costeOperacion) {
        costeOperacion = _costeOperacion
    
    }

    method validarDeposito(cantSaldo) {
        if (cantSaldo <= costeOperacion) {
             self.error("El depósito debe ser mayor que el coste de la operación")
        }
    }
}

object cuentaCombinada {
  
}