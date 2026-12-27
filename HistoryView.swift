import SwiftUI

struct HistoryView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "Операций пока нет",
                systemImage: "clock",
                description: Text("История появится после подключения поддерживаемого платёжного провайдера.")
            )
            .navigationTitle("История")
        }
    }
}
