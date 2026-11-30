import SwiftUI

struct SettingsView: View {
    @Environment(MoveModel.self) private var model
    @Environment(\.dismiss) private var dismiss
    @State private var confirmReset = false

    var body: some View {
        NavigationStack {
            Form {
                if let setup = model.setup {
                    Section("Your move") {
                        Picker("Move type", selection: Binding(
                            get: { setup.type },
                            set: { model.setup?.type = $0 })) {
                            ForEach(MoveType.allCases) { Text($0.title).tag($0) }
                        }
                        DatePicker("Pickup", selection: Binding(
                            get: { MoveModel.local(from: setup.pickup) },
                            set: { model.setup?.pickup = MoveModel.day(from: $0) }),
                            displayedComponents: .date)
                        Toggle("Delivered", isOn: Binding(
                            get: { setup.delivery != nil },
                            set: { model.setup?.delivery = $0 ? MoveModel.day(from: Date()) : nil }))
                        if let delivery = setup.delivery {
                            DatePicker("Delivery", selection: Binding(
                                get: { MoveModel.local(from: delivery) },
                                set: { model.setup?.delivery = MoveModel.day(from: $0) }),
                                displayedComponents: .date)
                        }
                    }
                }

                Section {
                    Text("Not affiliated with or endorsed by the U.S. Department of Defense or any military service. Information comes from official public sources. Confirm details with your transportation office.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                } header: { Text("About") }

                Section {
                    Button("Start over", role: .destructive) { confirmReset = true }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar { Button("Done") { dismiss() } }
            .confirmationDialog("Erase this move and start over?", isPresented: $confirmReset, titleVisibility: .visible) {
                Button("Erase move", role: .destructive) { model.reset(); dismiss() }
            }
        }
    }
}
