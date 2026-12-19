import SwiftUI

private enum RKTab: String, CaseIterable {
    case toolbox = "Toolbox"
    case logs = "Logs"

    var icon: String { self == .toolbox ? "square.grid.2x2.fill" : "terminal.fill" }
}

struct ContentView: View {
    @State private var selectedTab: RKTab = .toolbox
    @State private var loadedModules: Set<String> = []
    @State private var activeModule = "Corone"
    @State private var logLines: [String] = []
    @State private var isGenerating = false

    private let modules = ["Octane", "Madoka", "Rokori", "Corone", "Delta", "Labaka", "HappyTad"]

    var body: some View {
        ZStack {
            RKStyle.background.ignoresSafeArea()
            backgroundGlow

            VStack(spacing: 0) {
                header
                Group {
                    switch selectedTab {
                    case .toolbox:
                        toolboxView
                    case .logs:
                        logsView
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                bottomBar
            }
        }
        .tint(RKStyle.cyan)
        .preferredColorScheme(.dark)
    }

    private var backgroundGlow: some View {
        GeometryReader { proxy in
            Circle()
                .fill(RKStyle.cyan.opacity(0.10))
                .frame(width: 260, height: 260)
                .blur(radius: 90)
                .position(x: proxy.size.width * 0.92, y: 80)
            Circle()
                .fill(Color.blue.opacity(0.08))
                .frame(width: 220, height: 220)
                .blur(radius: 85)
                .position(x: 0, y: proxy.size.height * 0.68)
        }
        .ignoresSafeArea()
        .allowsHitTesting(false)
    }

    private var header: some View {
        HStack(alignment: .center) {
            VStack(alignment: .leading, spacing: 5) {
                Text("RobloxKit")
                    .font(.system(size: 31, weight: .bold, design: .rounded))
                    .tracking(-0.8)
                Text(selectedTab == .toolbox ? "TOOLBOX  •  MODULE LIBRARY" : "LIVE CONSOLE  •  SIMULATED OUTPUT")
                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                    .tracking(1.5)
                    .foregroundStyle(.white.opacity(0.42))
            }
            Spacer()
            Image(systemName: "cube.transparent")
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(RKStyle.cyan)
                .frame(width: 46, height: 46)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.12), lineWidth: 1))
        }
        .padding(.horizontal, 22)
        .padding(.top, 14)
        .padding(.bottom, 22)
    }

    private var toolboxView: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("Modules")
                        .font(.system(size: 21, weight: .bold, design: .rounded))
                    Spacer()
                    Text("\(modules.count) ITEMS")
                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                        .foregroundStyle(.white.opacity(0.38))
                }
                .padding(.horizontal, 2)

                VStack(spacing: 9) {
                    ForEach(modules, id: \.self) { module in
                        moduleRow(module)
                    }
                }
            }
            .padding(.horizontal, 18)
            .padding(.bottom, 24)
        }
    }

    private func moduleRow(_ module: String) -> some View {
        let isLoaded = loadedModules.contains(module)

        return HStack(spacing: 13) {
            ZStack {
                RoundedRectangle(cornerRadius: 13, style: .continuous)
                    .fill(isLoaded ? RKStyle.green.opacity(0.13) : RKStyle.cyan.opacity(0.10))
                Image(systemName: "shippingbox.fill")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(isLoaded ? RKStyle.green : RKStyle.cyan)
            }
            .frame(width: 43, height: 43)

            VStack(alignment: .leading, spacing: 4) {
                Text(module)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)
                Text(isLoaded ? "READY TO OPEN" : "AVAILABLE MODULE")
                    .font(.system(size: 9, weight: .bold, design: .monospaced))
                    .tracking(0.8)
                    .foregroundStyle(isLoaded ? RKStyle.green.opacity(0.85) : .white.opacity(0.34))
            }

            Spacer(minLength: 4)

            Button {
                if isLoaded {
                    openModule(module)
                } else {
                    withAnimation(.iconUpdate) {
                        loadedModules.insert(module)
                    }
                }
            } label: {
                HStack(spacing: 6) {
                    if isLoaded {
                        Image(systemName: "arrow.up.right")
                            .font(.system(size: 10, weight: .bold))
                    }
                    Text(isLoaded ? "Open" : "Load")
                        .font(.system(size: 12, weight: .bold))
                }
                .foregroundStyle(isLoaded ? Color.black : Color.black.opacity(0.9))
                .padding(.horizontal, 17)
                .frame(height: 35)
                .background(isLoaded ? RKStyle.green : RKStyle.cyan, in: Capsule())
            }
            .buttonStyle(.plain)
        }
        .padding(13)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(.white.opacity(0.075), lineWidth: 1)
        }
    }

    private var logsView: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Circle().fill(RKStyle.green).frame(width: 7, height: 7)
                Text("CONSOLE")
                    .font(.system(size: 11, weight: .bold, design: .monospaced))
                    .tracking(1.2)
                Spacer()
                Text("\(logLines.count) / 5,000")
                    .font(.system(size: 10, weight: .medium, design: .monospaced))
                    .foregroundStyle(.white.opacity(0.45))
            }

            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 5) {
                        ForEach(Array(logLines.enumerated()), id: \.offset) { index, line in
                            Text(line)
                                .font(.system(size: 10, weight: .medium, design: .monospaced))
                                .foregroundStyle(line.contains("[SUCCESS]") ? RKStyle.green : (line.contains("[ERROR]") ? .red : Color(red: 0.55, green: 0.91, blue: 0.72)))
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .id(index)
                        }
                    }
                    .padding(13)
                }
                .onChange(of: logLines.count) { _, count in
                    if count > 0 { proxy.scrollTo(count - 1, anchor: .bottom) }
                }
            }
        }
        .padding(14)
        .background(Color.black.opacity(0.68), in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 22).stroke(RKStyle.green.opacity(0.18), lineWidth: 1))
        .padding(.horizontal, 16)
        .padding(.bottom, 16)
        .overlay(alignment: .bottomTrailing) {
            if isGenerating {
                Text("DEMO LOGS")
                    .font(.system(size: 8, weight: .bold, design: .monospaced))
                    .foregroundStyle(.black)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 5)
                    .background(RKStyle.green, in: Capsule())
                    .padding(.trailing, 27)
                    .padding(.bottom, 28)
            }
        }
    }

    private var bottomBar: some View {
        HStack(spacing: 8) {
            ForEach(RKTab.allCases, id: \.self) { tab in
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) { selectedTab = tab }
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: tab.icon)
                        Text(tab.rawValue)
                    }
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(selectedTab == tab ? RKStyle.cyan : .white.opacity(0.48))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background {
                        if selectedTab == tab {
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(.white.opacity(0.09))
                                .overlay(RoundedRectangle(cornerRadius: 16).stroke(.white.opacity(0.08), lineWidth: 1))
                        }
                    }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(7)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 23, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 23).stroke(.white.opacity(0.10), lineWidth: 1))
        .padding(.horizontal, 20)
        .padding(.top, 8)
        .padding(.bottom, 8)
    }

    private func openModule(_ module: String) {
        activeModule = module
        selectedTab = .logs
        isGenerating = true
        logLines = makeDemoLogs(for: module)
    }

    private func makeDemoLogs(for module: String) -> [String] {
        let templates = [
            "[BOOT] RobloxKit console initialized",
            "[INFO] Selected module: \(module)",
            "[CHECK] Verifying local demo environment",
            "[INSTALL] Preparing interface components",
            "[BLOCK] Processing module metadata",
            "[UPDATE] Checking package manifest",
            "[CACHE] Reading local configuration",
            "[NETWORK] External actions are disabled in this demo",
            "[STATUS] Updating progress state",
            "[VERIFY] Demo sequence checkpoint passed"
        ]

        var output = templates
        for index in 11...4999 {
            let message = templates[index % templates.count]
            output.append(String(format: "[%04d] %@", index, message))
        }
        output.append("[SUCCESS] \(module) demo sequence completed")
        output.append("[NOTE] These are simulated UI logs; no module was installed or executed.")
        return output
    }
}
