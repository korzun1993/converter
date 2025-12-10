//
//  CurrencyConverterViewModel.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import Foundation
import Combine

@MainActor
final class CurrencyConverterViewModel: ObservableObject {
    
    @Published var fromCurrency: String {
        didSet { resetConversionOutput() }
    }
    @Published var toCurrency: String {
        didSet { resetConversionOutput() }
    }
    @Published var amountString: String
    
    @Published private(set) var convertedAmount: Double?
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?
    
    private let service: CurrencyExchangeServicing
    private let userDefaults: UserDefaults
    
    private enum Keys {
        static let fromCurrency = "fromCurrency_last"
        static let toCurrency = "toCurrency_last"
    }
    
    init(
        service: CurrencyExchangeServicing = CurrencyExchangeService(),
        userDefaults: UserDefaults = .standard,
        defaultAmount: String = "100.00"
    ) {
        self.service = service
        self.userDefaults = userDefaults
        self.fromCurrency = userDefaults.string(forKey: Keys.fromCurrency) ?? "USD"
        self.toCurrency = userDefaults.string(forKey: Keys.toCurrency) ?? "EUR"
        self.amountString = defaultAmount
    }
    
    func convert() {
        resetConversionOutput()
        
        guard let amount = Double(amountString) else {
            errorMessage = CurrencyExchangeError.invalidAmount.localizedDescription
            convertedAmount = nil
            return
        }
        
        Task {
            await performConversion(amount: amount)
        }
    }
    
    private func performConversion(amount: Double) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let response = try await service.fetchRates(baseCurrency: fromCurrency)
            guard let rate = response.rates[toCurrency] else {
                throw CurrencyExchangeError.missingRate
            }
            
            convertedAmount = amount * rate
            persistCurrencies()
        } catch {
            resetConversionOutput()
            errorMessage = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
        }
    }
    
    private func persistCurrencies() {
        userDefaults.set(fromCurrency, forKey: Keys.fromCurrency)
        userDefaults.set(toCurrency, forKey: Keys.toCurrency)
    }
    
    private func resetConversionOutput() {
        convertedAmount = nil
        errorMessage = nil
    }
}
