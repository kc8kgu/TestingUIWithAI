//
//  TodoSampleData.swift
//  TestingUIWithAI
//
//  Created by Daniel Carter on 7/6/26.
//

import SwiftUI

struct TodoTask: Identifiable {
    let id = UUID()
    let title: String
    let notes: String
    let dueLabel: String
    let section: TodoSection
    let priority: TodoPriority
    let isCompleted: Bool
}

enum TodoSection: String, CaseIterable {
    case inbox = "Inbox"
    case today = "Today"
    case upcoming = "Upcoming"
    case completed = "Completed"
}

enum TodoPriority: String {
    case low = "Low"
    case normal = "Normal"
    case high = "High"

    var color: Color {
        switch self {
        case .low: Color.green
        case .normal: Color.blue
        case .high: Color.red
        }
    }

    var icon: String {
        switch self {
        case .low: "arrow.down.circle.fill"
        case .normal: "circle.fill"
        case .high: "exclamationmark.circle.fill"
        }
    }
}

struct TodoDay: Identifiable {
    let id = UUID()
    let weekday: String
    let number: String
    let taskCount: Int
}

enum TodoSampleData {
    static let tasks: [TodoTask] = [
        TodoTask(
            title: "Draft app feature list",
            notes: "Keep the first version focused and testable.",
            dueLabel: "9:30 AM",
            section: .today,
            priority: .high,
            isCompleted: false
        ),
        TodoTask(
            title: "Buy groceries",
            notes: "Fruit, coffee, and dinner ingredients.",
            dueLabel: "12:00 PM",
            section: .today,
            priority: .normal,
            isCompleted: false
        ),
        TodoTask(
            title: "Send project update",
            notes: "Include screenshots and open questions.",
            dueLabel: "3:00 PM",
            section: .today,
            priority: .high,
            isCompleted: false
        ),
        TodoTask(
            title: "Book dentist appointment",
            notes: "Check morning availability next week.",
            dueLabel: "Tomorrow",
            section: .upcoming,
            priority: .normal,
            isCompleted: false
        ),
        TodoTask(
            title: "Plan weekend hike",
            notes: "Pick trail and check weather.",
            dueLabel: "Friday",
            section: .upcoming,
            priority: .low,
            isCompleted: false
        ),
        TodoTask(
            title: "Clean desk",
            notes: "File receipts and clear cables.",
            dueLabel: "Done",
            section: .completed,
            priority: .low,
            isCompleted: true
        ),
        TodoTask(
            title: "Capture quick ideas",
            notes: "Inbox item ready to schedule.",
            dueLabel: "No date",
            section: .inbox,
            priority: .normal,
            isCompleted: false
        )
    ]

    static let days: [TodoDay] = [
        TodoDay(weekday: "Mon", number: "6", taskCount: 3),
        TodoDay(weekday: "Tue", number: "7", taskCount: 2),
        TodoDay(weekday: "Wed", number: "8", taskCount: 4),
        TodoDay(weekday: "Thu", number: "9", taskCount: 1),
        TodoDay(weekday: "Fri", number: "10", taskCount: 3)
    ]
}
