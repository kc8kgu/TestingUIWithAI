//
//  CleanListPrototype.swift
//  TestingUIWithAI
//
//  Created by Daniel Carter on 7/6/26.
//

import SwiftUI

struct CleanListPrototype: View {
    let tasks: [TodoTask]

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 18) {
                ForEach([TodoSection.today, .upcoming, .completed], id: \.self) { section in
                    let sectionTasks = tasks.filter { $0.section == section }
                    if !sectionTasks.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack {
                                Text(section.rawValue)
                                    .font(.headline)
                                Spacer()
                                Text("\(sectionTasks.count)")
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.horizontal)

                            VStack(spacing: 0) {
                                ForEach(sectionTasks) { task in
                                    CleanTaskRow(task: task)

                                    if task.id != sectionTasks.last?.id {
                                        Divider()
                                            .padding(.leading, 56)
                                    }
                                }
                            }
                            .background(.background)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .padding(.horizontal)
                        }
                    }
                }
            }
            .padding(.vertical, 16)
        }
    }
}

private struct CleanTaskRow: View {
    let task: TodoTask

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: task.isCompleted ? "checkmark.circle.fill" : "circle")
                .font(.title3)
                .foregroundStyle(task.isCompleted ? .green : .secondary)
                .frame(width: 28, height: 44)

            VStack(alignment: .leading, spacing: 4) {
                Text(task.title)
                    .font(.body.weight(.medium))
                    .strikethrough(task.isCompleted)
                    .foregroundStyle(task.isCompleted ? .secondary : .primary)

                Text(task.notes)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)
            }

            Spacer(minLength: 8)

            Text(task.dueLabel)
                .font(.caption.weight(.medium))
                .foregroundStyle(.secondary)
                .lineLimit(1)
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 10)
    }
}
