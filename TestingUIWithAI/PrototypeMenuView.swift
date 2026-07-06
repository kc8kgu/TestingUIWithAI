//
//  PrototypeMenuView.swift
//  TestingUIWithAI
//
//  Created by Daniel Carter on 7/6/26.
//

import SwiftUI

struct PrototypeMenuView: View {
    private let tasks = TodoSampleData.tasks
    private let days = TodoSampleData.days

    var body: some View {
        NavigationStack {
            List(TodoPrototype.allCases) { prototype in
                NavigationLink {
                    prototype.destination(tasks: tasks, days: days)
                        .navigationTitle(prototype.title)
                        .navigationBarTitleDisplayMode(.inline)
                        .background(prototype.background)
                } label: {
                    PrototypeMenuRow(prototype: prototype)
                }
            }
            .navigationTitle("Todo Concepts")
        }
    }
}

private struct PrototypeMenuRow: View {
    let prototype: TodoPrototype

    var body: some View {
        Label {
            VStack(alignment: .leading, spacing: 4) {
                Text(prototype.title)
                    .font(.headline)
                Text(prototype.subtitle)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        } icon: {
            Image(systemName: prototype.icon)
                .foregroundStyle(prototype.tint)
                .frame(width: 28)
        }
        .padding(.vertical, 6)
    }
}

struct PrototypeMenuView_Previews: PreviewProvider {
    static var previews: some View {
        PrototypeMenuView()
    }
}
