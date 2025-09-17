//
//  String+Extensions.swift
//  SmartShop
//
//  Created by Thiago Serrão Braule Pinto on 9/16/25.
//

import Foundation

extension String{
    var isEmptyWhiteSpace: Bool{
        self.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
