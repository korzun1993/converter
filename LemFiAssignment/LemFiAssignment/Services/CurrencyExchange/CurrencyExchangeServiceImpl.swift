//
//  CurrencyExchangeServiceImpl.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import Foundation

struct CurrencyExchangeServiceImpl: CurrencyExchangeService {
    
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
