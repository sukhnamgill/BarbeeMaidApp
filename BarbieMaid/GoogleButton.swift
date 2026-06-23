//
//  GoogleButton.swift
//  BarbieMaid
//
//  Created by Sukhnam on 2026-06-11.
//
import SwiftUI

struct GoogleButton: View {

    var action: () -> Void

    var body: some View {

        Button(action: action) {

            HStack(spacing: 12) {

                Image("googlelogo") // Add Google logo in Assets
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)

                Text("Continue with Google")
                    .font(.system(size: 16, weight: .semibold))

            }
            .foregroundColor(.black)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
            )
            .cornerRadius(14)
            .shadow(color: Color.black.opacity(0.08), radius: 6, x: 0, y: 3)
        }
    }
}
