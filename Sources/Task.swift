@MainActor
class Task {
    private var title: String
    private var status: Bool = false
    private var ID: Int
    static var lastID = 0

    init(title: String) {
        self.title = title
        Task.lastID += 1
        self.ID = Task.lastID
    }

    func getTitle() -> String {
        return title
    }

    func getID() -> Int {
        return ID
    }

    func isDone() -> Bool {
        return status
    }

    func setStatus(status status: Bool) {
        self.status = status
    }

    func changeTaskName(newTitle: String) {
        title = newTitle
    }
}
