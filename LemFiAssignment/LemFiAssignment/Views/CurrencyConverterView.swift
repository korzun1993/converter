//
//  CurrencyConverterView.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import SwiftUI

struct CurrencyConverterView: View {
    
    @StateObject var viewModel: CurrencyConverterViewModel
    
    private let currencies = ["USD", "EUR", "NGN", "GBP", "JPY"]
    
    var body: some View {
        NavigationView {
            Form {
                fromSection
                toSection
                resultSection
            }
            .navigationTitle("Currency Exchange")
        }
    }
    
    private var fromSection: some View {
        Section(header: Text("Convert From")) {
            currencyPicker(selection: $viewModel.baseCurrency)
            amountField
        }
    }
    
    private var toSection: some View {
        Section(header: Text("Convert To")) {
            currencyPicker(selection: $viewModel.targetCurrency)
        }
    }
    
    private var resultSection: some View {
        Section(header: Text("Result")) {
            if viewModel.isLoading {
                ProgressView()
            } else if let amount = viewModel.convertedAmount {
                Text(String(format: "%.2f %@", amount, viewModel.targetCurrency))
                    .font(.largeTitle)
            } else if viewModel.amountString.isEmpty {
                Text("Start typing to convert")
            } else if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
            } else {
                Text("Start typing to convert")
            }
        }
    }
    
    private func currencyPicker(selection: Binding<String>) -> some View {
        Picker("Currency", selection: selection) {
            ForEach(currencies, id: \.self) {
                Text($0)
            }
        }
        .pickerStyle(.segmented)
    }
    
    private var amountField: some View {
        TextField("Amount", text: $viewModel.amountString)
#if os(iOS)
            .keyboardType(.decimalPad)
#endif
    }
}

struct CurrencyConverterView_Previews: PreviewProvider {
    static var previews: some View {
        CurrencyConverterView(
            viewModel: CurrencyConverterViewModel(
                loadExchangeRates: DependencyContainer.shared.loadExchangeRatesUseCase,
                convertCurrency: DependencyContainer.shared.convertCurrencyUseCase,
                loadSelectedCurrencies: DependencyContainer.shared.loadSelectedCurrenciesUseCase,
                saveSelectedCurrencies: DependencyContainer.shared.saveSelectedCurrenciesUseCase
            )
        )
    }
}
