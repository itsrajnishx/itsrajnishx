import SwiftUI

/// Fictional availability for a local demo. No patient details or network calls.
public struct AppointmentPicker: View {
    private static let days = [
        ClinicDay(id: "13", label: "Wed 13 Jan", slots: ["09:00", "10:00", "14:30"]),
        ClinicDay(id: "14", label: "Thu 14 Jan", slots: ["10:00", "11:30", "15:00"]),
        ClinicDay(id: "15", label: "Fri 15 Jan", slots: [])
    ]
    @State private var draft = AppointmentSelection(day: AppointmentPicker.days[0])

    public init() {}

    public var body: some View {
        Form {
            Section("Dermatology · Sample schedule") {
                Picker("Date", selection: Binding(
                    get: { draft.day.id },
                    set: { id in
                        if let day = Self.days.first(where: { $0.id == id }) {
                            draft.selectDay(day)
                        }
                    }
                )) {
                    ForEach(Self.days) { day in
                        Text(day.label).tag(day.id)
                    }
                }
                .pickerStyle(.menu)
            }
            Section("Choose a time") {
                if draft.day.slots.isEmpty {
                    Label("No times left. Try a different date.", systemImage: "calendar.badge.minus")
                        .foregroundStyle(.secondary)
                }
                ForEach(draft.day.slots, id: \.self) { slot in
                    Button {
                        draft.selectTime(slot)
                    } label: {
                        HStack {
                            Text(slot).monospacedDigit()
                            Spacer()
                            if draft.time == slot {
                                Image(systemName: "checkmark").accessibilityHidden(true)
                            }
                        }
                        .contentShape(Rectangle())
                    }
                    .accessibilityAddTraits(draft.time == slot ? .isSelected : [])
                }
            }
            if let summary = draft.summary {
                Section("Your selection") {
                    Label(summary, systemImage: "calendar.badge.checkmark")
                }
            }
        }
        .formStyle(.grouped)
        .tint(.teal)
    }
}

#Preview("Appointment picker") {
    AppointmentPicker()
}
