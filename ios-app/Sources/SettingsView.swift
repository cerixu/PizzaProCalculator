import SwiftUI
import UniformTypeIdentifiers

struct SettingsView: View {
    @EnvironmentObject private var store: DoughStore
    @Environment(\.dismiss) private var dismiss
    @State private var document = JSONBackupDocument(data: Data())
    @State private var showingExporter = false
    @State private var showingImporter = false
    @State private var showingResetConfirmation = false
    @State private var statusMessage: String?
    @ObservedObject private var notifications = PizzaLabNotifications.shared

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 15) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Pracownia").font(.system(size: 28, weight: .regular, design: .serif)).foregroundStyle(Palette.text)
                        Text("PizzaLab zapisuje wszystko w pliku na tym iPhonie. Nie potrzebuje konta ani internetu.")
                            .font(.system(size: 11, design: .rounded))
                            .foregroundStyle(Palette.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    VStack(spacing: 0) {
                        Button {
                            do {
                                document = JSONBackupDocument(data: try store.backupData())
                                showingExporter = true
                            } catch {
                                statusMessage = "Nie udało się przygotować kopii."
                            }
                        } label: {
                            SettingsRow(icon: "square.and.arrow.up", title: "Eksportuj kopię", detail: "Zapisz recepturę, dziennik i archiwum jako plik.")
                        }
                        Divider().overlay(Palette.line)
                        Button { showingImporter = true } label: {
                            SettingsRow(icon: "square.and.arrow.down", title: "Przywróć kopię", detail: "Wybierz zapisany wcześniej plik PizzaLab JSON.")
                        }
                    }
                    .buttonStyle(.plain)
                    .padding(.horizontal, 13)
                    .background(Palette.surface, in: RoundedRectangle(cornerRadius: Palette.corner, style: .continuous))

                    VStack(alignment: .leading, spacing: 10) {
                        Text("POWIADOMIENIA I ALARMY").sectionEyebrow()
                        HStack(spacing: 8) {
                            Image(systemName: notifications.permissionGranted ? "bell.badge.fill" : "bell.slash")
                                .foregroundStyle(notifications.permissionGranted ? Palette.basil : Palette.gold)
                            VStack(alignment: .leading, spacing: 3) {
                                Text(notifications.permissionGranted ? "Powiadomienia dozwolone" : "Powiadomienia wyłączone")
                                    .font(.system(size: 12, weight: .semibold, design: .rounded))
                                    .foregroundStyle(Palette.text)
                                Text(notifications.alarmKitAvailable ? "Powiadomienia i alarmy systemowe dostępne" : "Alarm systemowy wymaga zgody AlarmKit.")
                                    .font(.system(size: 10, design: .rounded))
                                    .foregroundStyle(Palette.secondary)
                            }
                            Spacer()
                        }
                        Button {
                            Task {
                                _ = await notifications.requestPermissions()
                                notifications.refreshPermissions()
                            }
                        } label: {
                            Label("Włącz powiadomienia i alarmy", systemImage: "alarm")
                                .font(.system(size: 12, weight: .semibold, design: .rounded))
                                .foregroundStyle(Palette.dough)
                                .frame(maxWidth: .infinity, minHeight: 42)
                                .background(Palette.raised, in: RoundedRectangle(cornerRadius: 12))
                        }
                        .buttonStyle(.plain)
                    }
                    .padding(13)
                    .background(Palette.surface, in: RoundedRectangle(cornerRadius: Palette.corner, style: .continuous))

                    VStack(alignment: .leading, spacing: 8) {
                        Text("LOKALNE ARCHIWUM").sectionEyebrow()
                        HStack {
                            Label("\(store.archives.count) poprzednich partii", systemImage: "archivebox")
                                .font(.system(size: 12, weight: .medium, design: .rounded))
                            Spacer()
                            Text("TEN IPHONE").font(.system(size: 11, weight: .bold, design: .rounded)).tracking(1).foregroundStyle(Palette.basil)
                        }
                        .foregroundStyle(Palette.text)
                        if let last = store.archives.first {
                            Text("Ostatnia partia · \(last.savedAt.formatted(date: .abbreviated, time: .shortened)) · \(last.events.count) zapisanych etapów")
                                .font(.system(size: 11, design: .rounded))
                                .foregroundStyle(Palette.secondary)
                        }
                    }
                    .labCard()

                    VStack(alignment: .leading, spacing: 8) {
                        Text("O APLIKACJI").sectionEyebrow()
                        Text("PizzaLab")
                            .font(.system(size: 22, weight: .regular, design: .serif))
                            .foregroundStyle(Palette.text)
                        Text("Asystent ciasta do pizzy · offline")
                            .font(.system(size: 11, design: .rounded))
                            .foregroundStyle(Palette.secondary)
                        HStack(spacing: 6) {
                            Text("DESIGNED BY").foregroundStyle(Palette.muted)
                            Text("RekinLudojad").foregroundStyle(Palette.dough)
                        }
                        .font(.system(size: 11, weight: .semibold, design: .rounded))
                        .padding(.top, 4)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .labCard()

                    Button(role: .destructive) {
                        showingResetConfirmation = true
                    } label: {
                        Label("Usuń lokalne dane", systemImage: "trash")
                            .font(.system(size: 11, weight: .semibold, design: .rounded))
                            .foregroundStyle(Palette.tomatoPale)
                            .frame(maxWidth: .infinity, minHeight: 44)
                            .background(Palette.tomato.opacity(0.09), in: RoundedRectangle(cornerRadius: 13))
                    }

                    if let statusMessage {
                        Text(statusMessage).font(.system(size: 11, design: .rounded)).foregroundStyle(Palette.gold)
                    }
                }
                .padding(20)
            }
            .background(PaperBackground())
            .navigationTitle("Menu")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Gotowe") { dismiss() }.foregroundStyle(Palette.tomatoPale)
                }
            }
        }
        .preferredColorScheme(.dark)
        .fileExporter(
            isPresented: $showingExporter,
            document: document,
            contentType: .json,
            defaultFilename: "PizzaLab-kopia"
        ) { result in
            switch result {
            case .success: statusMessage = "Kopia zapisana."
            case .failure: statusMessage = "Nie udało się zapisać kopii."
            }
        }
        .fileImporter(isPresented: $showingImporter, allowedContentTypes: [.json], allowsMultipleSelection: false) { result in
            do {
                guard let url = try result.get().first else { return }
                let scoped = url.startAccessingSecurityScopedResource()
                defer { if scoped { url.stopAccessingSecurityScopedResource() } }
                try store.importBackup(Data(contentsOf: url))
                statusMessage = "Kopia przywrócona. Dane są zapisane lokalnie."
            } catch {
                statusMessage = "Nie udało się odczytać tego pliku kopii."
            }
        }
        .confirmationDialog("Usunąć wszystkie lokalne dane?", isPresented: $showingResetConfirmation, titleVisibility: .visible) {
            Button("Usuń dane i archiwum", role: .destructive) {
                store.resetAllData()
                dismiss()
            }
            Button("Anuluj", role: .cancel) {}
        } message: {
            Text("Receptura, temperatury, dziennik i poprzednie partie zostaną usunięte z tego iPhone’a.")
        }
    }
}

struct SettingsRow: View {
    var icon: String
    var title: String
    var detail: String
    var body: some View {
        HStack(spacing: 11) {
            Image(systemName: icon)
                .font(.system(size: 15))
                .foregroundStyle(Palette.gold)
                .frame(width: 31, height: 31)
                .background(Palette.raised, in: RoundedRectangle(cornerRadius: 10))
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.system(size: 13, weight: .semibold, design: .rounded)).foregroundStyle(Palette.text)
                Text(detail).font(.system(size: 11, design: .rounded)).foregroundStyle(Palette.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right").font(.system(size: 11, weight: .semibold)).foregroundStyle(Palette.muted)
        }
        .padding(.vertical, 12)
        .contentShape(Rectangle())
    }
}

struct JSONBackupDocument: FileDocument {
    static var readableContentTypes: [UTType] { [.json] }
    var data: Data

    init(data: Data) { self.data = data }
    init(configuration: ReadConfiguration) throws { data = configuration.file.regularFileContents ?? Data() }
    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        FileWrapper(regularFileWithContents: data)
    }
}

