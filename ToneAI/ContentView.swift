import SwiftUI

private enum ToneStyle {
    static let background = Color(red: 0.045, green: 0.047, blue: 0.055)
    static let panel = Color(red: 0.085, green: 0.088, blue: 0.10)
    static let raised = Color(red: 0.12, green: 0.125, blue: 0.14)
    static let accent = Color(red: 0.72, green: 0.82, blue: 0.78)
    static let muted = Color.white.opacity(0.48)
}

struct ContentView: View {
    @State private var prompt = ""
    @State private var selectedPreset = "New preset"
    @State private var showingInfo = false
    @State private var isConnected = false

    private let presets = ["New preset", "Modern Rock", "Clean Ambient"]

    var body: some View {
        HStack(spacing: 0) {
            sidebar
            mainContent
        }
        .frame(minWidth: 900, minHeight: 640)
        .background(ToneStyle.background)
        .preferredColorScheme(.dark)
        .alert("Not connected yet", isPresented: $showingInfo) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("Local AI inference and USB communication are not connected in this initial project scaffold.")
        }
    }

    private var sidebar: some View {
        VStack(alignment: .leading, spacing: 28) {
            HStack(spacing: 10) {
                Image(systemName: "waveform")
                    .font(.system(size: 19, weight: .semibold))
                    .foregroundStyle(ToneStyle.accent)
                    .frame(width: 38, height: 38)
                    .background(ToneStyle.raised, in: RoundedRectangle(cornerRadius: 12))
                VStack(alignment: .leading, spacing: 2) {
                    Text("TONE AI").font(.system(size: 15, weight: .bold, design: .rounded))
                    Text("GUITAR PRESET STUDIO")
                        .font(.system(size: 8, weight: .semibold))
                        .tracking(1.3)
                        .foregroundStyle(ToneStyle.muted)
                }
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("WORKSPACE")
                    .font(.system(size: 9, weight: .bold))
                    .tracking(1.5)
                    .foregroundStyle(ToneStyle.muted)
                    sidebarItem("AI Studio", icon: "sparkles", selected: true)
                    sidebarItem("My presets", icon: "slider.horizontal.3")
            }

            Spacer()

            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 8) {
                    Circle().fill(isConnected ? .green : .gray).frame(width: 7, height: 7)
                    Text(isConnected ? "NUX connected" : "NUX not connected")
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(ToneStyle.muted)
                }
                Text("Mighty 8BT MKII")
                    .font(.system(size: 12, weight: .semibold))
                Text("USB connection setup will be added after protocol verification.")
                    .font(.system(size: 10))
                    .foregroundStyle(ToneStyle.muted)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(ToneStyle.panel, in: RoundedRectangle(cornerRadius: 14))
        }
        .padding(22)
        .frame(width: 238)
        .background(Color.black.opacity(0.22))
    }

    private func sidebarItem(_ title: String, icon: String, selected: Bool = false) -> some View {
        HStack(spacing: 11) {
            Image(systemName: icon).frame(width: 17)
            Text(title)
            Spacer()
        }
        .font(.system(size: 12, weight: selected ? .semibold : .medium))
        .foregroundStyle(selected ? .white : ToneStyle.muted)
        .padding(.horizontal, 12)
        .padding(.vertical, 11)
        .background(selected ? ToneStyle.raised : .clear, in: RoundedRectangle(cornerRadius: 10))
    }

    private var mainContent: some View {
        VStack(alignment: .leading, spacing: 24) {
            header

            HStack(alignment: .top, spacing: 22) {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 7) {
                        Text("Describe your sound")
                            .font(.system(size: 23, weight: .bold, design: .rounded))
                        Text("Tell Tone AI what kind of guitar tone you want.")
                            .font(.system(size: 12))
                            .foregroundStyle(ToneStyle.muted)
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("YOUR INSTRUCTIONS")
                            .font(.system(size: 9, weight: .bold))
                            .tracking(1.2)
                            .foregroundStyle(ToneStyle.muted)
                        TextEditor(text: $prompt)
                            .font(.system(size: 13))
                            .scrollContentBackground(.hidden)
                            .frame(minHeight: 150)
                            .padding(8)
                            .background(ToneStyle.background, in: RoundedRectangle(cornerRadius: 12))
                            .overlay(alignment: .topLeading) {
                                if prompt.isEmpty {
                                    Text("Example: A tight modern metal rhythm tone with clear mids, controlled bass and a little room reverb…")
                                        .font(.system(size: 12))
                                        .foregroundStyle(.white.opacity(0.28))
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 16)
                                        .allowsHitTesting(false)
                                }
                            }

                        HStack {
                            Text("BASE PRESET")
                                .font(.system(size: 9, weight: .bold))
                                .tracking(1.1)
                                .foregroundStyle(ToneStyle.muted)
                            Spacer()
                            Picker("Base preset", selection: $selectedPreset) {
                                ForEach(presets, id: \.self) { preset in
                                    Text(preset).tag(preset)
                                }
                            }
                            .labelsHidden()
                            .frame(width: 180)
                        }

                        Button {
                            showingInfo = true
                        } label: {
                            HStack(spacing: 9) {
                                Image(systemName: "sparkles")
                                Text("Generate preset")
                            }
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(Color.black)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 13)
                            .background(ToneStyle.accent, in: RoundedRectangle(cornerRadius: 11))
                        }
                        .buttonStyle(.plain)
                        .disabled(prompt.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                        .opacity(prompt.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 0.45 : 1)
                    }
                    .padding(18)
                    .background(ToneStyle.panel, in: RoundedRectangle(cornerRadius: 17))
                }
                .frame(maxWidth: .infinity)

                presetPreview
                    .frame(width: 300)
            }
            Spacer(minLength: 0)
        }
        .padding(30)
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("AI STUDIO")
                    .font(.system(size: 9, weight: .bold))
                    .tracking(1.5)
                    .foregroundStyle(ToneStyle.muted)
                Text("Create a tone")
                    .font(.system(size: 17, weight: .semibold))
            }
            Spacer()
            HStack(spacing: 7) {
                Circle().fill(.orange).frame(width: 6, height: 6)
                Text("LOCAL MODEL NOT INSTALLED")
                    .font(.system(size: 9, weight: .bold))
                    .tracking(0.8)
                    .foregroundStyle(ToneStyle.muted)
            }
            .padding(.horizontal, 11)
            .padding(.vertical, 9)
            .background(ToneStyle.panel, in: Capsule())
        }
    }

    private var presetPreview: some View {
        VStack(alignment: .leading, spacing: 17) {
            HStack {
                Text("PRESET PREVIEW")
                    .font(.system(size: 9, weight: .bold))
                    .tracking(1.2)
                    .foregroundStyle(ToneStyle.muted)
                Spacer()
                Image(systemName: "waveform.path")
                    .foregroundStyle(ToneStyle.accent)
            }
            Text("Waiting for generation")
                .font(.system(size: 17, weight: .semibold))
            Text("Your generated amplifier and effect settings will appear here.")
                .font(.system(size: 11))
                .foregroundStyle(ToneStyle.muted)
                .fixedSize(horizontal: false, vertical: true)

            Divider().overlay(.white.opacity(0.08))

            parameterPlaceholder("Amplifier")
            parameterPlaceholder("Gain")
            parameterPlaceholder("Bass")
            parameterPlaceholder("Middle")
            parameterPlaceholder("Treble")
            parameterPlaceholder("Effects")

            Spacer(minLength: 8)

            Button {
                showingInfo = true
            } label: {
                Label("Apply to amplifier", systemImage: "cable.connector")
                    .font(.system(size: 11, weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(ToneStyle.raised, in: RoundedRectangle(cornerRadius: 10))
            }
            .buttonStyle(.plain)
            .disabled(true)
            .opacity(0.5)

            Text("Apply will be enabled after USB support is implemented.")
                .font(.system(size: 9))
                .foregroundStyle(ToneStyle.muted)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(ToneStyle.panel, in: RoundedRectangle(cornerRadius: 17))
    }

    private func parameterPlaceholder(_ title: String) -> some View {
        HStack {
            Text(title).font(.system(size: 11)).foregroundStyle(ToneStyle.muted)
            Spacer()
            Text("—").font(.system(size: 11, weight: .medium, design: .monospaced))
                .foregroundStyle(.white.opacity(0.65))
        }
    }
}
