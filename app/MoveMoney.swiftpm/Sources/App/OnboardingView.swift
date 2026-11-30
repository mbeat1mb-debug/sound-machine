import SwiftUI

struct OnboardingView: View {
    @Environment(MoveModel.self) private var model
    @State private var type: MoveType?
    @State private var pickup = Date()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 36) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Keep every dollar\nof your move.")
                        .font(.largeTitle.bold())
                    Text("Deadlines, checklists, and claims for your PCS, from official sources.")
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 48)

                VStack(alignment: .leading, spacing: 12) {
                    Text("How are you moving?").font(.headline)
                    ForEach(MoveType.allCases) { option in
                        Button { type = option } label: {
                            HStack(alignment: .top, spacing: 14) {
                                Image(systemName: type == option ? "checkmark.circle.fill" : "circle")
                                    .font(.title2)
                                    .foregroundStyle(type == option ? Color.accentColor : .secondary)
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(option.title).font(.body.weight(.semibold))
                                    Text(option.detail).font(.subheadline).foregroundStyle(.secondary)
                                }
                                Spacer(minLength: 0)
                            }
                            .padding(16)
                            .background(.background.secondary, in: RoundedRectangle(cornerRadius: 16))
                        }
                        .buttonStyle(.plain)
                    }
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("When is pickup?").font(.headline)
                    DatePicker("Pickup date", selection: $pickup, displayedComponents: .date)
                        .datePickerStyle(.compact)
                }

                Button {
                    guard let type else { return }
                    model.setup = MoveSetup(type: type, pickup: MoveModel.day(from: pickup), delivery: nil)
                    model.completed.insert("orders.setup")
                } label: {
                    Text("Continue")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .disabled(type == nil)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 32)
        }
    }
}
