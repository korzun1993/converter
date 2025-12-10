//
//  CurrencyConverterView.swift
//  LemFiAssignment
//
//  Created by Vlad Korzun on 18/11/2025.
//

import SwiftUI

struct CurrencyConverterView: View {
    
    @StateObject private var viewModel: CurrencyConverterViewModel
    
    private let currencies = ["USD", "EUR", "NGN", "GBP", "JPY"]
    
    init(viewModel: CurrencyConverterViewModel? = nil) {
        if let viewModel {
            _viewModel = StateObject(wrappedValue: viewModel)
        } else {
            _viewModel = StateObject(wrappedValue: CurrencyConverterViewModel())
        }
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Convert From")) {
                    Picker("From", selection: $viewModel.fromCurrency) {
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
                    Picker("To", selection: $viewModel.toCurrency) {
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
                        Text(String(format: "%.2f %@", amount, viewModel.toCurrency))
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
        CurrencyConverterView()
    }
}
