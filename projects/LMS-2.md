# LMS 2

**Student planner for iPhone** · Swift · SwiftUI · MVVM

I designed LMS 2 around two things I do on campus. Between lectures, I check where to go. When I plan the rest of my week, I need to see a whole day at once.

<p align="center"><img src="lms-2.png" width="570" alt="SwiftUI previews showing attendance on Home and the selected day’s timetable in Calendar"></p>

*SwiftUI previews with sample student and course data.*

## Two ways to check a timetable

- **Home** puts the time and room on the same card as the class name. Attendance and shortcuts to the student ID and downloads stay on the same screen.
- **Calendar** keeps the selected date visible above the timetable. I can move between days without losing the week I’m looking at.

## Which class is next?

Suppose it’s 10:15 and the timetable arrives in the order 14:00, 09:00, 11:00. Taking the first future class would send me to the wrong room. The [standalone Swift example](../examples/NextClass.swift) checks the start times in one pass and picks 11:00. If today’s classes are over, it returns `nil` so the view can show an empty state.

To run the example from the repository root on a Mac with Swift installed, use `swift examples/NextClass.swift`.

The script treats a class starting right now as upcoming. It ignores tomorrow’s classes until midnight in the campus time zone. When two classes start at the same time, the first one in the timetable wins.

[Run the demos](../DEMOS.md) · [See MediBook](MediBook.md) · [Back to my profile](https://github.com/itsrajnishx)
