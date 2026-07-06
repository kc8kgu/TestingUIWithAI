//
//  DashboardPrototype.swift
//  TestingUIWithAI
//
//  Created by Daniel Carter on 7/6/26.
//

import SwiftUI

struct DashboardPrototype: View {
    let tasks: [TodoTask]

    private var openTasks: [TodoTask] {
        tasks.filter { !$0.isCompleted }
    }

    private var highPriorityTasks: [TodoTask] {
        openTasks.filter { $0.priority == .high }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                VStack(alignment: .leading, spacing: 18) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Today")
                                .font(.largeTitle.bold())
                                .foregroundStyle(.white)
                            Text("\(openTasks.count) open tasks")
                                .font(.subheadline.weight(.medium))
                                .foregroundStyle(.white.opacity(0.72))
                        }

                        Spacer()

                        ZStack {
                            Circle()
                                .stroke(.white.opacity(0.18), lineWidth: 8)
                            Circle()
                                .trim(from: 0, to: 0.62)
                                .stroke(Color.cyan, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                                .rotationEffect(.degrees(-90))
                            Text("62%")
                                .font(.caption.bold())
                                .foregroundStyle(.white)
                        }
                        .frame(width: 66, height: 66)
                    }

                    HStack(spacing: 10) {
                        StatPill(title: "High", value: "\(highPriorityTasks.count)", color: .red)
                        StatPill(title: "Done", value: "1", color: .green)
                        StatPill(title: "Later", value: "2", color: .orange)
                    }
                }
                .padding(18)
                .background(
                    LinearGradient(
                        colors: [Color(red: 0.18, green: 0.22, blue: 0.30), Color(red: 0.09, green: 0.11, blue: 0.16)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .clipShape(RoundedRectangle(cornerRadius: 8))

                VStack(alignment: .leading, spacing: 12) {
                    Text("Priority queue")
                        .font(.headline)
                        .foregroundStyle(.white)

                    ForEach(openTasks.prefix(4)) { task in
                        DashboardTaskRow(task: task)
                    }
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("Quick actions")
                        .font(.headline)
                        .foregroundStyle(.white)

                    HStack(spacing: 10) {
                        ActionButton(title: "Add", icon: "plus", color: .cyan)
                        ActionButton(title: "Search", icon: "magnifyingglass", color: .yellow)
                        ActionButton(title: "Done", icon: "checkmark", color: .green)
                    }
                }
            }
            .padding(16)
        }
        .background(Color(red: 0.06, green: 0.07, blue: 0.09))
    }
}

private struct StatPill: View {
    let title: String
    let value: String
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(value)
                .font(.title3.bold())
            Text(title)
                .font(.caption.weight(.medium))
                .foregroundStyle(.white.opacity(0.72))
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(color.opacity(0.22))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

private struct DashboardTaskRow: View {
    let task: TodoTask

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: task.priority.icon)
                .foregroundStyle(task.priority.color)
                .frame(width: 28, height: 28)

            VStack(alignment: .leading, spacing: 3) {
                Text(task.title)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(.white)
                Text(task.dueLabel)
                    .font(.caption.weight(.medium))
                    .foregroundStyle(.white.opacity(0.58))
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption.bold())
                .foregroundStyle(.white.opacity(0.45))
        }
        .padding(14)
        .background(Color.white.opacity(0.08))
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }
}

private struct ActionButton: View {
    let title: String
    let icon: String
    let color: Color

    var body: some View {
        Button {
        } label: {
            VStack(spacing: 8) {
                Image(systemName: icon)
                    .font(.headline)
                Text(title)
                    .font(.caption.weight(.semibold))
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 70)
            .background(color.opacity(0.18))
            .clipShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
    }
}
