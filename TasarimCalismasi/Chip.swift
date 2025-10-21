//
//  Chip.swift
//  TasarimCalismasi
//
//  Created by Meryem Demir on 20.10.2025.
//

import SwiftUI

struct Chip: View {
    
    var icerik = ""
    
    var body: some View {
        Button(icerik) {
            
        }.padding(10)
            .foregroundStyle(Color("yazıRenkWhite"))
            .background(Color("anarenk"))
            .cornerRadius(15)
        // özelleştirilmiş widget 
    }
}

#Preview {
    Chip()
}
