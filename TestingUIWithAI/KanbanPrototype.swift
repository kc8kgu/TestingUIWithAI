//
//  KanbanPrototype.swift
//  TestingUIWithAI
//
//  Created by Daniel Carter on 7/6/26.
//

import SwiftUI

struct KanbanPrototype: View {
    let tasks: [TodoTask]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .top, spacing: 14) {
                KanbanColumn(
                    title: "Inbox",
                    color: .blue,
                    tasks: tasks.filter { $0.section == .inbox }
                )
                KanbanColumn(
                    title: "Today",
                    color: .orange,
                    tasks: tasks.filter { $0.section == .today }
                )
                KanbanColumn(
                    title: "Done",
                    color: .green,
                    tasks: tasks.filter { $0.section == .completed }
                )
            }
            .padding(16)
        }
    }
}

private struct KanbanColumn: View {
    let title: String
    let color: Color
    let tasks: [TodoTask]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Circle()
                    .fill(color)
                    .frame(width: 10, height: 10)
                Text(title)
                    .font(.headline)
                Spacer()
                Text("\(tasks.count)")
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
            }

            ForEach(tasks) { task in
                KanbanTaskCard(task: task, accent: color)
            }

            Button {
            } label: {
                Label("Add task", systemImage: "plus")
                    .font(.caption.weight(.semibold))
                    .frame(maxWidth: .infinity, minHeight: 38)
            }
            .buttonStyle(.bordered)
        }
        .padding(14)
        .frame(width: 260, alignment: .top)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .shadow(color: .black.opacity(0.07), radius: 8, x: 0, y: 4)
    }
}

private struct KanbanTaskCard: View {
    let task: TodoTask
    let accent: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: task.isCompleted ? "checkmark.circle.fill" : task.priority.icon)
                    .foregroundStyle(task.isCompleted ? .green : task.priority.color)
                Spacer()
                Text(task.dueLabel)
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.secondary)
            }

            Text(task.title)
                .font(.body.weight(.semibold))
                .foregroundStyle(.primary)
                .fixedSize(horizontal: false, vertical: true)

            Text(task.notes)
                .font(.caption)
                .foregroundStyle(.secondary)
                .lineLimit(2)

            Capsule()
                .fill(accent.opacity(0.18))
                .frame(height: 6)
        }
        .padding(12)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}
