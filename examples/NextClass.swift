// Standalone Swift example for a campus timetable.
// From the repository root, run `swift examples/NextClass.swift`.

import Foundation

struct Lesson: Equatable {
    let subject: String
    let room: String
    let start: Date
}

/// Finds the earliest class starting now or later on the same campus day.
/// If two classes start together, the first entry in the timetable wins.
func nextClass(in lessons: [Lesson], at now: Date, calendar: Calendar) -> Lesson? {
    guard let today = calendar.dateInterval(of: .day, for: now) else { return nil }

    var next: Lesson?
    for lesson in lessons where lesson.start >= now && lesson.start < today.end {
        if let current = next, current.start <= lesson.start { continue }
        next = lesson
    }
    return next
}

// A fixed campus time zone makes the example independent of the device clock.
guard let campusZone = TimeZone(identifier: "Asia/Kolkata") else {
    fatalError("Campus time zone is unavailable")
}
var campus = Calendar(identifier: .gregorian)
campus.timeZone = campusZone

func time(_ hour: Int, _ minute: Int = 0, day: Int = 5) -> Date {
    let parts = DateComponents(year: 2026, month: 11, day: day, hour: hour, minute: minute)
    guard let date = campus.date(from: parts) else { fatalError("Invalid sample time") }
    return date
}

let morning = Lesson(subject: "Databases", room: "Room 201", start: time(9))
let lab = Lesson(subject: "Computer Vision", room: "Lab 3", start: time(11))
let afternoon = Lesson(subject: "AI", room: "Auditorium B", start: time(14))
let tomorrow = Lesson(subject: "Networks", room: "Room 105", start: time(0, day: 6))
let timetable = [afternoon, tomorrow, morning, lab]

let upcoming = nextClass(in: timetable, at: time(10, 15), calendar: campus)
precondition(upcoming == lab)
precondition(nextClass(in: timetable, at: time(11), calendar: campus) == lab)
precondition(nextClass(in: timetable, at: time(11, 1), calendar: campus) == afternoon)
precondition(nextClass(in: timetable, at: time(15), calendar: campus) == nil)
precondition(nextClass(in: [], at: time(8), calendar: campus) == nil)
precondition(nextClass(in: [tomorrow], at: time(23, 59), calendar: campus) == nil)
precondition(nextClass(in: timetable, at: tomorrow.start, calendar: campus) == tomorrow)
let otherLab = Lesson(subject: "Robotics", room: "Lab 4", start: time(11))
precondition(nextClass(in: [lab, otherLab], at: time(10), calendar: campus) == lab)

if let lesson = upcoming {
    print("Next class: \(lesson.subject) in \(lesson.room)")
}
