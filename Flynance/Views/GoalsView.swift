import SwiftUI
import SwiftData

struct GoalsView: View {
    @Query var goals: [Goal]
    @State private var showingForm = false

    var body: some View {
        NavigationStack {
            List(goals) { goal in
                VStack(alignment: .leading) {
                    Text(goal.name)
                    ProgressView(value: progress(goal))
                }
            }
            .navigationTitle("Objectifs")
            .toolbar { Button(action: { showingForm = true }) { Image(systemName: "plus") } }
            .sheet(isPresented: $showingForm) { GoalFormView() }
        }
    }

    func progress(_ goal: Goal) -> Double {
        Double(truncating: goal.currentAmount as NSNumber) / Double(truncating: goal.targetAmount as NSNumber)
    }
}
