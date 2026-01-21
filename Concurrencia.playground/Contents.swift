import Cocoa
import Foundation


// Grand Central Dispatch

//let cargar = LectorDeMusica()
//
//for i in 1...10 {
//    DispatchQueue.global(qos: .utility).async  {
//        cargar.descargarMusica()
//        print("Descargando musica \(i)")
//    }
//}
//
//class LectorDeMusica {
//    
//    func descargarMusica()  {
//        Thread.sleep(forTimeInterval: Double.random(in: 3...4))
//        
//        DispatchQueue.main.async {
//            print("Se descargo la musica")
//        }
//        
//    }
//}


// MARK: Grand Central Dispatch + DispatchWorkItem
//
//
//class DescargarMusica {
//
//    func descargarMusica(id: Int) {
//        print("⬇️ Iniciando descarga \(id)")
//
//        // Simula descarga
//        Thread.sleep(forTimeInterval: Double.random(in: 3...4))
//
//        print("✅ Descarga \(id) completada")
//    }
//}
//
//let musica = DescargarMusica()
//var workItems: [DispatchWorkItem] = []
//
//for i in 1...5 {
//
//    let workItem = DispatchWorkItem {
//
//        // 1️⃣ Trabajo pesado (background)
//        musica.descargarMusica(id: i)
//    }
//
//    // 2️⃣ Notificación cuando termina (main thread)
//    workItem.notify(queue: .main) {
//        print("🎵 Música \(i) descargada (UI aquí)")
//
//    }
//
//    // Guardamos referencia (control del ciclo de vida)
//    workItems.append(workItem)
//
//    // 3️⃣ Ejecutamos en background
//    DispatchQueue.global(qos: .utility).async(execute: workItem)
//}


//race condition: cuando varios threads o procesos estan echando carreras para ejecutar algo o leer un valor, provocando que la ejecucion sea incorrecta o el valor se corrompa
//
//thread safety: asegurarse que el codigo puede soportar muchos hilos tratando de ejecutarlo, de manera segura

// simular la lectura de un archivo desde varios hilos
//let lector = LectorDeArchivos()
//
//for i in 1...10 {
//    DispatchQueue.global().async() {
//        lector.leerArchivoPesado()
//    }
//}
//
//class LectorDeArchivos {
//    let semaphore = DispatchSemaphore(value: 1)
//    var archivoLeido = false
//
//    func leerArchivoPesado() {
//        semaphore.wait()
//        defer { semaphore.signal() }
//
//        if archivoLeido {
//            print("archivo en cache")
//            return
//        }
//        print("Leyendo archivo desde disco")
//        Thread.sleep(forTimeInterval: Double.random(in: 3...4))
//        archivoLeido = true
//        print("Finished")
//    }
//}


let serviceGroup = StreamingService()
let group = DispatchGroup()

for i in 1...10 {
    
    group.enter() // 1️⃣ Aviso: empieza una tarea
    
    DispatchQueue.global(qos: .utility).async {
        
        serviceGroup.descargarMusica(id: i)
                
        group.leave()
    }
}

// 3️⃣ Se ejecuta SOLO cuando las 10 terminaron
group.notify(queue: .main) {
    print("🎉 TODAS las descargas terminaron")
}

class StreamingService {
    
    func descargarMusica(id: Int)  {
        Thread.sleep(forTimeInterval: Double.random(in: 3...4))
        print("Descargando musica \(id)")
        
    }
}
