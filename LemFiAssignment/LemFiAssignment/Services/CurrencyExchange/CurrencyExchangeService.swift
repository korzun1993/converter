//
//  CurrencyExchangeService.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import Foundation

enum CurrencyExchangeError: LocalizedError {
    case invalidAmount
    case invalidResponse
    case missingRate
    
    var errorDescription: String? {
        switch self {
        case .invalidAmount:
            return "Enter a valid amount."
        case .invalidResponse:
            return "Unexpected response from the server."
        case .missingRate:
            return "Exchange rate not available."
        }
    }
}

protocol CurrencyExchangeService {
    func fetchRates(baseCurrency: String) async throws -> ExchangeRateResponse
}
