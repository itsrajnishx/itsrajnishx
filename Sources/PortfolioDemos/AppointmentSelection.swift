/// The clinic supplies local labels. A slot ID is only unique within its day.
public struct ClinicDay: Identifiable, Equatable {
    public let id: String
    public let label: String
    public let slots: [String]

    public init(id: String, label: String, slots: [String]) {
        self.id = id
        self.label = label
        self.slots = slots
    }
}

/// A local draft. The server would still need to reserve the selected slot.
public struct AppointmentSelection {
    public private(set) var day: ClinicDay
    public private(set) var time: String?

    public init(day: ClinicDay) {
        self.day = day
    }

    /// A change of date always requires an explicit time choice, even if
    /// both days have a 10:00 slot. Refreshing the same day keeps valid choices.
    public mutating func selectDay(_ updated: ClinicDay) {
        if let chosen = time, day.id != updated.id || !updated.slots.contains(chosen) {
            time = nil
        }
        day = updated
    }

    public mutating func selectTime(_ requested: String) {
        time = day.slots.contains(requested) ? requested : nil
    }

    public var summary: String? {
        guard let time else { return nil }
        return "\(day.label) at \(time)"
    }
}
