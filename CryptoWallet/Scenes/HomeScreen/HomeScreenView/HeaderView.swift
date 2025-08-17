//
//  HeaderView.swift
//  CryptoWallet
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        HStack {
            Button {
                HapticGenerator.generate(.heavy)
            } label: {
                Image(.listIcon)
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 24, height: 24)
                    .foregroundStyle(.white)
            }
            Spacer()
            Button {
                HapticGenerator.generate(.heavy)
                self.sendLocalNotification(title: "HI USER",
                                           body: "This is a sample notification\n 📢")
            } label: {
                Image(.bellIcon)
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 24, height: 24)
                    .foregroundStyle(.white)
            }
        }
        .padding(.top, SafeArea.safeAreaTop)
        .padding(.horizontal)
        .frame(maxHeight: .infinity, alignment: .top)
        .background(.clear)
    }
    
    func sendLocalNotification(title: String, body: String) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .defaultRingtone

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Failed to add notification: \(error.localizedDescription)")
            }
        }
    }
}
