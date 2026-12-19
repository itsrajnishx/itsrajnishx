# MediBook

**Appointment booking prototype for iPhone** · Swift · SwiftUI · MVVM

A patient who needs a dermatologist may not know which doctor to search for. I put the specialty filters above the doctor list so that a name is optional.

<p align="center"><img src="medibook.png" width="570" alt="Sample doctor list and a booking screen with a date, time and visit summary"></p>

*Interface mockups with fictional doctors and sample appointment times.*

## From specialty to appointment

1. **Find a doctor.** Choose a specialty or search by name. Each result shows the doctor’s name and specialty together.
2. **Choose a time.** The doctor stays visible while the patient compares dates and time slots.
3. **Review the visit.** The selected day and time appear directly above the confirmation button. Patients can review or cancel a visit in Appointments.

The prototype uses sample slots. It does not book visits with a real clinic.

## What if the patient changes the date?

Wednesday and Thursday both show 10:00 as available. In the [standalone SwiftUI demo](../Sources/PortfolioDemos/AppointmentPicker.swift), switching to Thursday clears Wednesday’s selection. A refresh on Wednesday keeps the selection unless the time is no longer available.

The [selection model](../Sources/PortfolioDemos/AppointmentSelection.swift) owns those rules. The [tests](../Tests/PortfolioDemosTests/AppointmentSelectionTests.swift) cover date changes, refreshed availability and a day with no slots.

[Run the demos](../DEMOS.md) · [See the clothing store](Store.md) · [Back to my profile](https://github.com/itsrajnishx)
