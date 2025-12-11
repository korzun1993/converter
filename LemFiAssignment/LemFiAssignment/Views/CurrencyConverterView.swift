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
                Section(header: Text("Convert From")) {
                    Picker("From", selection: $viewModel.baseCurrency) {
                        ForEach(currencies, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                    
                    TextField("Amount", text: $viewModel.amountString)
#if os(iOS)
                        .keyboardType(.decimalPad)
#endif
                }
                
                Section(header: Text("Convert To")) {
                    Picker("To", selection: $viewModel.targetCurrency) {
                        ForEach(currencies, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section {
                    Button("Convert") {
                        viewModel.convert()
                    }
                    .disabled(viewModel.isLoading)
                }
                
                Section(header: Text("Result")) {
                    if viewModel.isLoading {
                        ProgressView()
                    } else if let amount = viewModel.convertedAmount {
                        Text(String(format: "%.2f %@", amount, viewModel.targetCurrency))
                            .font(.largeTitle)
                    } else if let error = viewModel.errorMessage {
                        Text(error)
                            .foregroundColor(.red)
                    } else {
                        Text("Press 'Convert'")
                    }
                }
            }
            .navigationTitle("Currency Exchange")
        }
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
