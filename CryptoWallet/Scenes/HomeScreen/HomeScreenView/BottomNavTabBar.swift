//
//  BottomNavTabBar.swift
//  CryptoWallet
//

import SwiftUI

struct BottomNavTabBar: View {
    @Binding var selectedTab: CustomTabMenuType
    
    let menuTypes: [CustomTabMenuType] = CustomTabMenuType.allCases
    
    var body: some View {
        HStack(spacing: 0) {
            HStack(spacing: 0) {
                ForEach(menuTypes, id: \.self) { menu in
                    if menu != .addButton {
                        Button {
                            HapticGenerator.generate(.heavy)
                            selectedTab = menu
                        } label: {
                            VStack(spacing: 4) {
                                Image(menu.image)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 24, height: 24)
                                Text(menu.title)
                                    .font(.customFont(font: .interDisplay, type: selectedTab == menu ? .semibold : .medium, size: .footnote))
                                    .foregroundStyle(selectedTab == menu ? Color.colorFFFFFF : Color.colorD7D7D7)
                                    .lineLimit(1)
                            }
                            .foregroundColor(selectedTab == menu ? .white : .black.opacity(0.6))
                            .padding(EdgeInsets(top: 8, leading: 18, bottom: 8, trailing: 18))
                            .background(
                                selectedTab == menu ? .color222DEC : Color.clear
                            )
                            .cornerRadius(44)
                            .contentShape(.rect)
                            .padding(3)
                        }
                        if menuTypes.last != menu {
                            Spacer()
                        }
                    }
                }
            }
            .frame(maxHeight: 62, alignment: .center)
            .frame(maxWidth: .infinity)
            .background(Color.color0B0B0B)
            .clipShape(Capsule())
            Spacer()
            addButton
        }
        .padding(.bottom, SafeArea.safeAreaBottom)
        .padding(.horizontal, 16)
        .padding(.top, 32)
        .background {
            LinearGradient(gradient: Gradient(colors: [Color.color222DEC.opacity(0.25), Color.color222DEC.opacity(0.25), Color.color222DEC.opacity(0.25), .clear]),
                           startPoint: .bottom,
                           endPoint: .top)
        }
    }
    
    @ViewBuilder
    private var addButton: some View {
        if selectedTab == .analytics {
            VStack {
                Button {
                    HapticGenerator.generate(.heavy)
                    //selectedTab = .addButton
                } label: {
                    Image(.plusIcon)
                        .resizable()
                        .renderingMode(.template)
                        .scaledToFit()
                        .foregroundColor(.blue)
                        .frame(width: 24, height: 24)
                }
            }
            .frame(width: 62, height: 62)
            .background(Color.white)
            .clipShape(Circle())
        }
    }
}
