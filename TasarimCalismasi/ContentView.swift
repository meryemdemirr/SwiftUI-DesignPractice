//
//  ContentView.swift
//  TasarimCalismasi
//
//  Created by Meryem Demir on 20.10.2025.
//

import SwiftUI

struct ContentView: View {
    
    init(){
        let appearance = UINavigationBarAppearance()
        appearance.backgroundColor = UIColor(named: "anarenk")
        appearance.titleTextAttributes = [.foregroundColor : UIColor(named: "yazıRenkWhite")!, .font : UIFont(name: "Pacifico-Regular", size: 22)!]
        
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        GeometryReader { geometry in
            //SwiftUI’de bir view’ın kendi alanının genişlik ve yüksekliğini ölçmeye yarayan özel bir yapıdır.
            //o view’ın konumunu ve boyutunu temsil eden bir geometry nesnesi verir.
            let ekranGenislik = geometry.size.width
            let ekranYukseklik = geometry.size.height
            
            
            NavigationStack {
                //dış yapı gibi şeyleri burada yaparız , başlık verme vs
                VStack(spacing: ekranYukseklik/12) {
                    Text("Beef Cheese")
                        .foregroundStyle(Color("anarenk"))
                        .bold()
                        .font(.system(size: ekranGenislik/15))
                    
                    Image("yemek_resim")
                    
                    HStack {
                        
                        Chip(icerik: "Cheese")
                        Chip(icerik: "Sausage")
                        Chip(icerik: "Pepper")
                       
                        /*
                        Button("peynirYazi") {
                            
                        }.padding(10)
                            .foregroundStyle(Color("yazıRenkWhite"))
                            .background(Color("anarenk"))
                            .cornerRadius(15)
                        
                        */
                       
                    }
                    
                    
                    VStack(spacing: ekranYukseklik/70) {
                        Text("teslimatSure")
                            .foregroundStyle(Color("anarenk"))
                            .bold()
                            .font(.system(size: ekranGenislik/18))
                        
                        Text("teslimatBaslik")
                            .foregroundStyle(Color("yazıRenk2"))
                            .bold()
                            .font(.system(size: ekranGenislik/18))
                        
                        Text("pizzaAciklama")
                            .foregroundStyle(Color("yazıRenk2"))
                            .font(.system(size: ekranGenislik/18))
                            .padding(.leading,20)
                            .padding(.trailing,20)
                            .multilineTextAlignment(.center)

                    }
                    
                    HStack {
                        Text("fiyat")
                            .foregroundStyle(Color("anarenk"))
                            .bold()
                            .font(.system(size: ekranGenislik/13))
                        
                        Spacer()
                        
                        Button("buttonYazi") {
                            
                        }.padding(10)
                            .foregroundStyle(Color("yazıRenkWhite"))
                            .background(Color("anarenk"))
                            .cornerRadius(5)
                    }.padding()
                    
                }.navigationTitle("Pizza").navigationBarTitleDisplayMode(.inline)
            }
            
            
        }
    }
}

#Preview {
    ContentView()
}
