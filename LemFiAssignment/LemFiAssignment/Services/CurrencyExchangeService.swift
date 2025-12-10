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

protocol CurrencyExchangeServicing {
    func fetchRates(baseCurrency: String) async throws -> ExchangeRateResponse
}

struct CurrencyExchangeService: CurrencyExchangeServicing {
    
    private let session: URLSession
    private let baseURL: URL
    
    init(
        session: URLSession = .shared,
        baseURL: URL = URL(string: "https://open.er-api.com/v6/latest/")!
    ) {
        self.session = session
        self.baseURL = baseURL
    }
    
    func fetchRates(baseCurrency: String) async throws -> ExchangeRateResponse {
        let url = baseURL.appendingPathComponent(baseCurrency)
        let (data, response) = try await session.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              200..<300 ~= httpResponse.statusCode else {
            throw CurrencyExchangeError.invalidResponse
        }
        
        return try JSONDecoder().decode(ExchangeRateResponse.self, from: data)
    }
}
