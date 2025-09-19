@MainActor
class TaskManager {
    private var tasks: [Task] = []

    func addTask(task: Task) {
        tasks.append(task)
    }

    func deleteTask(atIndex index: Int) {
        guard index >= 0 && index < tasks.count else {
            print("⚠️ Invalid task number!")
            return
        }
        let removed = tasks.remove(at: index)
        print("🗑️ Deleted \"\(removed.getTitle())\"")
    }

    func getTasks() -> [Task] {
        return tasks
    }

    func listTasks() {
        if tasks.isEmpty {
            print("📭 No tasks yet!\n")
            return
        }
        for (i, task) in tasks.enumerated() {
            let status = task.isDone() ? "✅" : "❌"
            print("\(i + 1). \(status) \(task.getTitle())")
        }
    }

    func renameTask(atIndex index: Int, to newTitle: String) {
        guard index >= 0 && index < tasks.count else {
            print("⚠️ Invalid task number.")
            return
        }
        let old = tasks[index].getTitle()
        tasks[index].changeTaskName(newTitle: newTitle)
        print("✅ Renamed \"\(old)\" → \"\(newTitle)\"")
    }

    func setTask(atIndex index: Int, status: Bool) {
        guard index >= 0 && index < tasks.count else {
            print("⚠️ Invalid task number.")
            return
        }
        tasks[index].setStatus(status: status)
       let completion = status ? "complete ✅" : "incomplete ❌"
       print("✅ Status set to \"\(completion)\" successfully.")
    }
}
