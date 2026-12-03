import SwiftUI

struct ContentView: View {
    @State private var page = 1
    @State private var minimized = false
    @State private var speed = 16.0
    @State private var jumpPower = 50.0
    @State private var flySpeed = 60.0

    @State private var fly = false
    @State private var infiniteJump = false
    @State private var noclip = false
    @State private var lowGravity = false
    @State private var teleportForward = false
    @State private var teleportSpawn = false

    private let red = Color(red: 0.95, green: 0.12, blue: 0.16)
    private let panel = Color(red: 0.075, green: 0.075, blue: 0.09)

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if minimized {
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                        minimized = false
                    }
                } label: {
                    ZStack {
                        RoundedRectangle(cornerRadius: 17)
                            .fill(red.gradient)
                            .frame(width: 64, height: 64)
                            .shadow(color: red.opacity(0.45), radius: 14)
                        Image(systemName: "bolt.fill")
                            .font(.system(size: 27, weight: .black))
                            .foregroundStyle(.white)
                    }
                }
                .accessibilityLabel("Reopen AdminPanel")
            } else {
                VStack(spacing: 0) {
                    header
                    pagePicker
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 13) {
                            if page == 1 {
                                sliderCard(title: "WALK SPEED", value: $speed, range: 0...250, suffix: "")
                                sliderCard(title: "JUMP POWER", value: $jumpPower, range: 0...250, suffix: "")
                                toggleCard("FLY", subtitle: "Flight control", isOn: $fly)
                                if fly {
                                    sliderCard(title: "FLY SPEED", value: $flySpeed, range: 10...300, suffix: "")
                                }
                                toggleCard("INFINITE JUMP", subtitle: "Repeat jumping while enabled", isOn: $infiniteJump)
                            } else {
                                toggleCard("NOCLIP", subtitle: "Pass through obstacles", isOn: $noclip)
                                toggleCard("LOW GRAVITY", subtitle: "Reduced gravity effect", isOn: $lowGravity)
                                toggleCard("TELEPORT FORWARD", subtitle: "Request a forward teleport", isOn: $teleportForward)
                                toggleCard("TELEPORT TO SPAWN", subtitle: "Return to the game spawn", isOn: $teleportSpawn)
                            }

                            Text("UI DEMO • CONNECT TO YOUR OWN ROBLOX STUDIO GAME")
                                .font(.system(size: 9, weight: .bold, design: .rounded))
                                .tracking(1.2)
                                .foregroundStyle(.white.opacity(0.32))
                                .padding(.top, 8)
                                .padding(.bottom, 14)
                        }
                        .padding(16)
                    }
                }
                .frame(maxWidth: 520)
                .background(panel)
                .clipShape(RoundedRectangle(cornerRadius: 24))
                .overlay {
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(red.opacity(0.8), lineWidth: 1.4)
                }
                .shadow(color: red.opacity(0.17), radius: 24)
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .transition(.scale.combined(with: .opacity))
            }
        }
    }

    private var header: some View {
        HStack(spacing: 11) {
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(red)
                    .frame(width: 37, height: 37)
                Image(systemName: "bolt.fill")
                    .font(.system(size: 18, weight: .black))
                    .foregroundStyle(.white)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text("ADMIN PANEL")
                    .font(.system(size: 17, weight: .black, design: .rounded))
                    .tracking(1.1)
                    .foregroundStyle(.white)
                Text("CONTROL CENTER")
                    .font(.system(size: 9, weight: .bold, design: .rounded))
                    .tracking(1.8)
                    .foregroundStyle(red)
            }
            Spacer()
            Button {
                withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                    minimized = true
                }
            } label: {
                Image(systemName: "minus")
                    .font(.system(size: 16, weight: .black))
                    .foregroundStyle(.white)
                    .frame(width: 34, height: 34)
                    .background(Color.white.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 9))
            }
            .accessibilityLabel("Minimise panel")
        }
        .padding(16)
    }

    private var pagePicker: some View {
        HStack(spacing: 8) {
            pageButton(1)
            pageButton(2)
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 4)
    }

    private func pageButton(_ number: Int) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.18)) { page = number }
        } label: {
            Text("PAGE \(number)")
                .font(.system(size: 11, weight: .black, design: .rounded))
                .tracking(1)
                .foregroundStyle(page == number ? .white : .white.opacity(0.48))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(page == number ? red : Color.white.opacity(0.055))
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }

    private func toggleCard(_ title: String, subtitle: String, isOn: Binding<Bool>) -> some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 13, weight: .black, design: .rounded))
                    .tracking(0.5)
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(.white.opacity(0.43))
            }
            Spacer()
            Toggle(title, isOn: isOn)
                .labelsHidden()
                .tint(red)
                .scaleEffect(0.92)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 14)
        .background(Color.white.opacity(0.045))
        .clipShape(RoundedRectangle(cornerRadius: 13))
        .overlay {
            RoundedRectangle(cornerRadius: 13)
                .stroke(isOn.wrappedValue ? red.opacity(0.65) : Color.white.opacity(0.07), lineWidth: 1)
        }
    }

    private func sliderCard(title: String, value: Binding<Double>, range: ClosedRange<Double>, suffix: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(title)
                    .font(.system(size: 12, weight: .black, design: .rounded))
                    .tracking(0.7)
                    .foregroundStyle(.white)
                Spacer()
                Text("\(Int(value.wrappedValue))\(suffix)")
                    .font(.system(size: 12, weight: .black, design: .rounded).monospacedDigit())
                    .foregroundStyle(red)
            }
            Slider(value: value, in: range)
                .tint(red)
        }
        .padding(14)
        .background(Color.white.opacity(0.045))
        .clipShape(RoundedRectangle(cornerRadius: 13))
        .overlay {
            RoundedRectangle(cornerRadius: 13)
                .stroke(Color.white.opacity(0.07), lineWidth: 1)
        }
    }
}
