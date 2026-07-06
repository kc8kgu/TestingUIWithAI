//
//  CalendarPrototype.swift
//  TestingUIWithAI
//
//  Created by Daniel Carter on 7/6/26.
//

import SwiftUI

struct CalendarPrototype: View {
    let tasks: [TodoTask]
    let days: [TodoDay]
    @State private var selectedDateIndex = 0

    private var selectedDayTasks: [TodoTask] {
        tasks.filter { $0.section == .today || $0.section == .upcoming }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("This week")
                        .font(.largeTitle.bold())
                    Text("Choose a date to focus the list.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.horizontal)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(Array(days.enumerated()), id: \.element.id) { index, day in
                            DayChip(day: day, isSelected: index == selectedDateIndex)
                                .onTapGesture {
                                    selectedDateIndex = index
                                }
                        }
                    }
                    .padding(.horizontal)
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("Scheduled")
                        .font(.headline)
                        .padding(.horizontal)

                    ForEach(selectedDayTasks) { task in
                        CalendarTaskRow(task: task)
                            .padding(.horizontal)
                    }
                }

                VStack(alignment: .leading, spacing: 10) {
                    Text("No date")
                        .font(.headline)

                    ForEach(tasks.filter { $0.section == .inbox }) { task in
                        CalendarTaskRow(task: task)
                    }
                }
                .padding(16)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .padding(.horizontal)
            }
            .padding(.vertical, 16)
        }
    }
}

private struct DayChip: View {
    let day: TodoDay
    let isSelected: Bool

    var body: some View {
        VStack(spacing: 8) {
            Text(day.weekday)
                .font(.caption.weight(.semibold))
                .foregroundStyle(isSelected ? .white.opacity(0.78) : .secondary)
            Text(day.number)
                .font(.title3.bold())
                .foregroundStyle(isSelected ? .white : .primary)
            Text("\(day.taskCount)")
                .font(.caption2.bold())
                .foregroundStyle(isSelected ? .black : .white)
                .frame(width: 22, height: 22)
                .background(isSelected ? Color.white : Color.black)
                .clipShape(Circle())
        }
        .frame(width: 72, height: 104)
        .background(isSelected ? Color.black : Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .shadow(color: .black.opacity(isSelected ? 0.18 : 0.06), radius: 8, x: 0, y: 4)
    }
}

private struct CalendarTaskRow: View {
    let task: TodoTask

    var body: some View {
        HStack(spacing: 12) {
            VStack(spacing: 4) {
                Circle()
                    .fill(task.priority.color)
                    .frame(width: 10, height: 10)
                Rectangle()
                    .fill(Color.secondary.opacity(0.24))
                    .frame(width: 2, height: 42)
            }

            VStack(alignment: .leading, spacing: 5) {
                Text(task.dueLabel)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(task.priority.color)
                Text(task.title)
                    .font(.body.weight(.semibold))
                Text(task.notes)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer()
        }
        .padding(14)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .shadow(color: .black.opacity(0.05), radius: 6, x: 0, y: 3)
    }
}
