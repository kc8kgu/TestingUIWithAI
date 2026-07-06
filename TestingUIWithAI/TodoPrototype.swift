//
//  TodoPrototype.swift
//  TestingUIWithAI
//
//  Created by Daniel Carter on 7/6/26.
//

import SwiftUI

enum TodoPrototype: String, CaseIterable, Identifiable {
    case cleanList
    case dashboard
    case calendar
    case kanban

    var id: String { rawValue }

    var title: String {
        switch self {
        case .cleanList: "List"
        case .dashboard: "Dashboard"
        case .calendar: "Dates"
        case .kanban: "Flow"
        }
    }

    var subtitle: String {
        switch self {
        case .cleanList: "A clean grouped checklist"
        case .dashboard: "Stats, priorities, and quick actions"
        case .calendar: "A weekly schedule layout"
        case .kanban: "Horizontal task columns"
        }
    }

    var icon: String {
        switch self {
        case .cleanList: "checklist"
        case .dashboard: "gauge.with.dots.needle.67percent"
        case .calendar: "calendar"
        case .kanban: "rectangle.3.group"
        }
    }

    var tint: Color {
        switch self {
        case .cleanList: .blue
        case .dashboard: .cyan
        case .calendar: .green
        case .kanban: .orange
        }
    }

    var background: Color {
        switch self {
        case .cleanList: Color(.systemGroupedBackground)
        case .dashboard: Color(red: 0.06, green: 0.07, blue: 0.09)
        case .calendar: Color(red: 0.96, green: 0.97, blue: 0.95)
        case .kanban: Color(red: 0.93, green: 0.95, blue: 0.98)
        }
    }

    @ViewBuilder
    func destination(tasks: [TodoTask], days: [TodoDay]) -> some View {
        switch self {
        case .cleanList:
            CleanListPrototype(tasks: tasks)
        case .dashboard:
            DashboardPrototype(tasks: tasks)
        case .calendar:
            CalendarPrototype(tasks: tasks, days: days)
        case .kanban:
            KanbanPrototype(tasks: tasks)
        }
    }
}
