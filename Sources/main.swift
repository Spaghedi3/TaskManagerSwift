let manager = TaskManager()
var run = true

while run {
    if manager.getTasks().isEmpty {
        print(
            """
            ┌──────────────────────────────────────────────┐
            │ ✅ All done for today!                        │
            │ Type 'new' to create a new task.              │
            └──────────────────────────────────────────────┘

            """
        )
    } else {
        print(
            """
            ┌──────────────────────────────────────────────┐
            │                  MAIN MENU                   │
            ├──────────────────────────────────────────────┤
            │ Commands:                                    │
            │                                              │
            │  ➕  new        - Add a new task              │
            │  ❌  delete     - Remove a task               │
            │  📋  list       - Show all tasks              │
            │  ✏️  rename     - Change a task’s title       │
            │  ✅  complete   - Mark a task as done         │
            │  ↩️  incomplete - Mark a task as not done     │
            │  🚪  leave      - Exit the program            │
            └──────────────────────────────────────────────┘

            """
        )
    }

    if let input = readLine()?.lowercased() {
        switch input {
        case "new":
            print("Add a name: ")
            if let nameInput = readLine() {
                let task = Task(title: nameInput)
                manager.addTask(task: task)
                print("Task added successfully!")
            }

        case "list":
            print("These are your tasks for today:\n")
            manager.listTasks()

        case "delete":
            manager.listTasks()
            print("Type in the number of the task you want to delete: ")
            if let deleteInput = readLine(), let index = Int(deleteInput) {
                manager.deleteTask(atIndex: index - 1)
            }

        case "rename":
            manager.listTasks()
            print("Type the number of the task you want to rename: ")
            if let renameInput = readLine(), let index = Int(renameInput) {
                print("Type in the new name for the task: ")
                if let newName = readLine() {
                    manager.renameTask(atIndex: index - 1, to: newName)
                }
            }

        case "complete":
            manager.listTasks()
            print("Type in the number of the task that you want to mark complete: ")
            if let completeInput = readLine(), let index = Int(completeInput) {
                manager.setTask(atIndex: index - 1, status: true)
            }

        case "incomplete":
            manager.listTasks()
            print("Type in the number of the task that you want to mark incomplete: ")
            if let incompleteInput = readLine(), let index = Int(incompleteInput) {
                manager.setTask(atIndex: index - 1, status: false)
            }

        case "leave":
            run = false

        default:
            print("❌ Unknown command, please try again.")
        }
    }
}
