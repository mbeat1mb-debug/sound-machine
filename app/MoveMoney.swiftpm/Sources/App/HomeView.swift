import SwiftUI
import MoveCore

struct HomeView: View {
    @Environment(MoveModel.self) private var model
    @State private var showSettings = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 32) {
                if let stage = model.nextStage, let item = model.nextItem {
                    NavigationLink(value: stage) {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("NEXT STEP")
                                .font(.caption.weight(.semibold))
                                .foregroundStyle(.secondary)
                            Text(item.text)
                                .font(.title2.bold())
                                .multilineTextAlignment(.leading)
                            Text(stage.title)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(20)
                        .background(.background.secondary, in: RoundedRectangle(cornerRadius: 20))
                    }
                    .buttonStyle(.plain)
                } else {
                    Text("Every step is checked off.")
                        .font(.title2.bold())
                }

                Section {
                    VStack(spacing: 0) {
                        ForEach(model.stages) { stage in
                            NavigationLink(value: stage) { StageRow(stage: stage) }
                                .buttonStyle(.plain)
                            if stage.id != model.stages.last?.id { Divider().padding(.leading, 44) }
                        }
                    }
                } header: {
                    Text("Your move").font(.title3.bold())
                }

                Section {
                    if model.deadlines.isEmpty {
                        Button("Add your delivery date to see claim deadlines") { showSettings = true }
                            .font(.subheadline)
                    } else {
                        VStack(spacing: 12) {
                            ForEach(model.deadlines) { DeadlineRow(deadline: $0) }
                        }
                    }
                } header: {
                    Text("Deadlines").font(.title3.bold())
                }
            }
            .padding(20)
        }
        .navigationTitle("Move")
        .navigationDestination(for: Stage.self) { StageView(stage: $0) }
        .toolbar {
            Button { showSettings = true } label: { Image(systemName: "gearshape") }
                .accessibilityLabel("Settings")
        }
        .sheet(isPresented: $showSettings) { SettingsView() }
    }
}

struct StageRow: View {
    @Environment(MoveModel.self) private var model
    let stage: Stage

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: model.isDone(stage) ? "checkmark.circle.fill" : "circle")
                .font(.title2)
                .foregroundStyle(model.isDone(stage) ? Color.accentColor : .secondary)
            VStack(alignment: .leading, spacing: 2) {
                Text(stage.title).font(.body.weight(.medium))
                Text("\(model.doneCount(stage)) of \(stage.checklist.count) done")
                    .font(.subheadline).foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.footnote.weight(.semibold)).foregroundStyle(.tertiary)
        }
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }
}

struct DeadlineRow: View {
    let deadline: Deadline

    private var daysLeft: Int { Day.daysBetween(MoveModel.day(from: Date()), deadline.due) }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline) {
                Text(deadline.title).font(.body.weight(.medium))
                Spacer()
                Text(daysLeft >= 0 ? "\(daysLeft) days" : "Passed")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(daysLeft < 0 ? Color.red : (daysLeft <= 30 ? Color.orange : Color.secondary))
            }
            Text(MoveModel.local(from: deadline.due), format: .dateTime.month(.wide).day().year())
                .font(.subheadline).foregroundStyle(.secondary)
            if let note = deadline.note {
                Text(note).font(.footnote).foregroundStyle(.secondary)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background.secondary, in: RoundedRectangle(cornerRadius: 16))
    }
}
