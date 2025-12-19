//
//  LoggingExample.swift
//  CurrencyLab
//
//  Created by Alex Ciprian lopez on 17/12/25.
//

import Foundation
import Logging

enum LoggingExample {
    static let logger = Logger(label: "com.example.simple")

    static func runDemo() {
        logger.trace("Un mensaje de traza (muy detallado)")
        logger.debug("Un mensaje de debug")
        logger.info("Un mensaje informativo")
        logger.notice("Algo a tener en cuenta")
        logger.warning("Algo no esperado pero no crítico")
        logger.error("Hubo un error en el sistema")
        logger.critical("ERROR MUY GRAVE: necesita atención inmediata")
    }
}

enum LoggingExampleWithTraceAndDebug {
    static var logger: Logger = {
        var l = Logger(label: "com.example.simple")
        l.logLevel = .trace  // Esto permite ver trace y debug
        return l
    }()

    static func run() {
        logger.trace("Mensaje de traza")
        logger.debug("Mensaje de debug")
        logger.info("Mensaje informativo")
        logger.notice("Algo a tener en cuenta")
        logger.warning("Algo no esperado pero no crítico")
        logger.error("Hubo un error en el sistema")
        logger.critical("ERROR MUY GRAVE")
    }
}
