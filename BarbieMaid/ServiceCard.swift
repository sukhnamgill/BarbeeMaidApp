//
//  ServiceCard.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-05-31.
//
import SwiftUI

struct ServiceCard: View {
    let title: String
    let icon: String
    let color: Color

    var body: some View {
        RoundedRectangle(cornerRadius: 12)
            .fill(color)
            .frame(height: 120)
            .overlay {
                VStack(spacing: 10) {
                    Image(systemName: icon)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 40, height: 40)
                        .foregroundStyle(.white)

                    Text(title)
                        .font(.headline)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white)
                        .bold()
                }
                .padding()
            }
    }
}
