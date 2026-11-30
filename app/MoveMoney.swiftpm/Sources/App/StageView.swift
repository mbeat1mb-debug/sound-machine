import SwiftUI
import MoveCore

struct StageView: View {
    @Environment(MoveModel.self) private var model
    let stage: Stage

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 28) {
                Text(stage.summary)
                    .font(.title3)
                    .foregroundStyle(.secondary)

                VStack(spacing: 0) {
                    ForEach(stage.checklist) { item in
                        Button { model.toggle(item) } label: {
                            HStack(alignment: .top, spacing: 14) {
                                Image(systemName: model.completed.contains(item.id) ? "checkmark.circle.fill" : "circle")
                                    .font(.title2)
                                    .foregroundStyle(model.completed.contains(item.id) ? Color.accentColor : .secondary)
                                Text(item.text)
                                    .font(.body)
                                    .strikethrough(model.completed.contains(item.id), color: .secondary)
                                    .multilineTextAlignment(.leading)
                                Spacer(minLength: 0)
                            }
                            .padding(.vertical, 12)
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .accessibilityAddTraits(model.completed.contains(item.id) ? .isSelected : [])
                    }
                }

                let tips = model.content.tips(for: stage)
                if !tips.isEmpty {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Know this").font(.title3.bold())
                        ForEach(tips) { TipCard(tip: $0) }
                    }
                }
            }
            .padding(20)
        }
        .navigationTitle(stage.title)
    }
}

struct TipCard: View {
    let tip: Tip

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(tip.headline).font(.headline)
            Text(tip.body).font(.body)
            Text(tip.why).font(.subheadline).foregroundStyle(.secondary)
            HStack(spacing: 6) {
                if let url = tip.source.url {
                    Link(tip.source.title, destination: url).font(.footnote)
                } else {
                    Text(tip.source.title).font(.footnote).foregroundStyle(.secondary)
                }
                Spacer()
                Text(statusText).font(.footnote).foregroundStyle(tip.isShippable ? Color.secondary : Color.orange)
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.background.secondary, in: RoundedRectangle(cornerRadius: 16))
    }

    private var statusText: String {
        if tip.isShippable, let v = tip.verified { return "Verified \(v)" }
        return "Draft · being verified"
    }
}
