//
//  InvoiceTab.swift
//  RajdeepEnterprise
//
//  Created by Priya Gajjar on 02/08/26.
//

enum InvoiceTab: Hashable {
    case invoiceForm
    case searchCustomer(selectedCustomer: Customer?)
    case addCustomer(selectedCustomer: Customer?)
}
