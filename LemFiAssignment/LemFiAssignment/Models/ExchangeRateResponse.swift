//
//  ExchangeRateResponse.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import Foundation

struct ExchangeRateResponse: Decodable {
    let result: String
    let rates: [String: Double]
}
