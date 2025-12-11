//
//  CurrencyDataStore.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import Foundation

typealias SelectedCurrencies = (baseCurrency: String?, targetCurrency: String?)

protocol CurrencyDataStore {
    func loadSelectedCurrencies() -> SelectedCurrencies
    func save(baseCurrency: String, targetCurrency: String)
    
    func saveRates(_ rates: [String: Double], for baseCurrency: String)
    func loadRate(baseCurrency: String, targetCurrency: String) -> Double?
    func hasRates(for baseCurrency: String) -> Bool
}
