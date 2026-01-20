import Cocoa
import Foundation

//let semaphore = DispatchSemaphore(value: 4)
//
//for i in 1...12 {
//    DispatchQueue.global().async() {
//        semaphore.wait()
//        defer { semaphore.signal() }
//        print("Downloading image \(i)")
//        // Simulate a network wait
//        Thread.sleep(forTimeInterval: Double.random(in: 3...4))
//        print("Finished \(i)")
//    }
//}

//race condition: cuando varios threads o procesos estan echando carreras para ejecutar algo o leer un valor, provocando que la ejecucion sea incorrecta o el valor se corrompa
//
//thread safety: asegurarse que el codigo puede soportar muchos hilos tratando de ejecutarlo, de manera segura

// simular la lectura de un archivo desde varios hilos
let lector = LectorDeArchivos()

for i in 1...10 {
    DispatchQueue.global().async() {
        lector.leerArchivoPesado()
    }
}

class LectorDeArchivos {
    let semaphore = DispatchSemaphore(value: 1)
    var archivoLeido = false
    
    func leerArchivoPesado() {
        semaphore.wait()
        defer { semaphore.signal() }

        if archivoLeido {
            print("archivo en cache")
            return
        }
        print("Leyendo archivo desde disco")
        Thread.sleep(forTimeInterval: Double.random(in: 3...4))
        archivoLeido = true
        print("Finished")
    }
}
