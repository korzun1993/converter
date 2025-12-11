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
    
    @Published var baseCurrency: String 
    @Published var targetCurrency: String
    @Published var amountString: String
    
    @Published private(set) var convertedAmount: Double?
    @Published private(set) var isLoading = false
    @Published var errorMessage: String?
    
    private let loadExchangeRates: LoadExchangeRatesUseCase
    private let convertCurrency: ConvertCurrencyUseCase
    private let loadSelectedCurrenciesUseCase: LoadSelectedCurrenciesUseCase
    private let saveSelectedCurrenciesUseCase: SaveSelectedCurrenciesUseCase
    
    private var cancellables = Set<AnyCancellable>()
    private var conversionTask: Task<Void, Never>?
    
    init(
        loadExchangeRates: LoadExchangeRatesUseCase,
        convertCurrency: ConvertCurrencyUseCase,
        loadSelectedCurrencies: LoadSelectedCurrenciesUseCase,
        saveSelectedCurrencies: SaveSelectedCurrenciesUseCase,
        defaultAmount: String = "100.00"
    ) {
        self.loadExchangeRates = loadExchangeRates
        self.convertCurrency = convertCurrency
        self.loadSelectedCurrenciesUseCase = loadSelectedCurrencies
        self.saveSelectedCurrenciesUseCase = saveSelectedCurrencies
        
        let selection = self.loadSelectedCurrenciesUseCase.execute()
        self.baseCurrency = selection.baseCurrency ?? "USD"
        self.targetCurrency = selection.targetCurrency ?? "EUR"
        self.amountString = defaultAmount
        
        observeConversionInputs()
    }
    
    private func observeConversionInputs() {
        Publishers.CombineLatest3($baseCurrency, $targetCurrency, $amountString)
            .sink { [weak self] baseCurrency, targetCurrency, amountString in
                self?.convert(
                    baseCurrency: baseCurrency,
                    targetCurrency: targetCurrency,
                    amountString: amountString
                )
            }
            .store(in: &cancellables)
    }
    
    func convert(baseCurrency: String, targetCurrency: String, amountString: String) {
        conversionTask?.cancel()
        conversionTask = nil
        
        guard let amount = Double(amountString) else {
            convertedAmount = nil
            errorMessage = CurrencyExchangeError.invalidAmount.localizedDescription
            return
        }
        conversionTask = Task {
            await performConversion(
                baseCurrency: baseCurrency,
                targetCurrency: targetCurrency,
                amount: amount
            )
        }
    }
    
    private func performConversion(baseCurrency: String, targetCurrency: String, amount: Double) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            try await loadExchangeRates.execute(baseCurrency: baseCurrency)
            convertedAmount = try convertCurrency.execute(
                amount: amount,
                baseCurrency: baseCurrency,
                targetCurrency: targetCurrency
            )
            saveSelectedCurrenciesUseCase.execute(
                baseCurrency: baseCurrency,
                targetCurrency: targetCurrency
            )
        } catch {
            convertedAmount = nil
            errorMessage = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
        }
    }
}
