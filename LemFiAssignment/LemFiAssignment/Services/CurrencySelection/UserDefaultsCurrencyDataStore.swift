//
//  UserDefaultsCurrencyDataStore.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import Foundation

final class UserDefaultsCurrencyDataStore: CurrencyDataStore {
    
    private let userDefaults: UserDefaults
    
    private enum Keys {
        static let baseCurrency = "baseCurrency_last"
        static let targetCurrency = "targetCurrency_last"
        static let cachedRates = "cachedExchangeRates_cache"
    }
    
    private typealias CachedRates = [String: [String: Double]]
    
    init(userDefaults: UserDefaults = .standard) {
        self.userDefaults = userDefaults
    }
    
    func loadSelectedCurrencies() -> SelectedCurrencies {
        (
            userDefaults.string(forKey: Keys.baseCurrency),
            userDefaults.string(forKey: Keys.targetCurrency)
        )
    }
    
    func save(baseCurrency: String, targetCurrency: String) {
        userDefaults.set(baseCurrency, forKey: Keys.baseCurrency)
        userDefaults.set(targetCurrency, forKey: Keys.targetCurrency)
    }
    
    func saveRates(_ rates: [String: Double], for baseCurrency: String) {
        var cached = cachedRates
        cached[baseCurrency] = rates
        guard let data = try? JSONEncoder().encode(cached) else { return }
        userDefaults.set(data, forKey: Keys.cachedRates)
    }
    
    func loadRate(baseCurrency: String, targetCurrency: String) -> Double? {
        cachedRates[baseCurrency]?[targetCurrency]
    }
    
    func hasRates(for baseCurrency: String) -> Bool {
        cachedRates[baseCurrency] != nil
    }
    
    private var cachedRates: CachedRates {
        guard
            let data = userDefaults.data(forKey: Keys.cachedRates),
            let decoded = try? JSONDecoder().decode(CachedRates.self, from: data)
        else {
            return [:]
        }
        return decoded
    }
}
