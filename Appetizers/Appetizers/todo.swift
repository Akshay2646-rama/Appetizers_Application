import SwiftUI
import Combine



class TodoList: ObservableObject {
    @Published var items: [String] = []
    
    func addItem(_ newItem: String) {
        items.append(newItem)
    }
}
struct TodoListView: View {
    @StateObject private var todoList = TodoList()
    @State private var newTask = ""
    
    var body: some View {
        NavigationView {
            VStack {
                List {
                    ForEach(todoList.items, id: \.self) { item in
                        Text(item)
                            .font(.headline)           // Text styling
                            .padding(.vertical, 8)      // Space between rows
                            .foregroundColor(.blue)     // Text color
                    }
                    .onDelete { indexSet in
                        todoList.items.remove(atOffsets: indexSet)
                    }
                }
                .listStyle(InsetGroupedListStyle())      // 📌 Style choice
                .background(Color(.systemGroupedBackground))
                
                HStack {
                    TextField("Enter task", text: $newTask)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    Button(action: {
                        guard !newTask.isEmpty else { return }
                        todoList.addItem(newTask)
                        newTask = ""
                    }) {
                        Text("Add")
                            .padding(.horizontal)
                            .padding(.vertical, 6)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }
                }
                .padding()
            }
            .navigationTitle("My To-Do List")
        }
    }
}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        TodoListView()
    }
}
