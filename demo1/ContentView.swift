import SwiftUI
import Foundation

struct Book: Identifiable, Hashable {
    let id = UUID()

    let title: String
    let author: String
}



extension Book {
    static let books: [Book] = [
        .init(title: "title1", author: "author1"),
        .init(title: "title2", author: "author2"),
        .init(title: "title3", author: "author3"),
        .init(title: "title4", author: "author4"),
        .init(title: "title5", author: "author5")
    ]
}


// MARK: - Route
enum Route: Hashable {
    case book(Book)
    case info
}

// MARK: - ContentView
struct ContentView: View {
    @State private var message: String = "Welcome!"
    @State private var path: [Route] = []

    var body: some View {
        NavigationStack(path: $path) {
            List {
                Section {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("SwiftUI demo screen \n navigation")
                            .font(.title)
                            .fontWeight(.bold)

                        Text(message)
                            .foregroundStyle(.green)
                    }
                    .padding(.vertical, 8)
                }

                Section("Books") {
                    ForEach(Book.books) { book in
                        Button {
                            path.append(.book(book))
                        } label: {
                            VStack(alignment: .leading) {
                                Text(book.title).font(.headline)
                                Text(book.author).font(.subheadline)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Home")
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .book(let book):
                    BookDetailView(
                        book: book,
                        goInfo: { path.append(.info) }
                    )

                case .info:
                    InfoView(goHome: {
                        path.removeAll()
                    })
                }
            }
        }
    }
}

// MARK: - BookDetailView
struct BookDetailView: View {
    let book: Book              

    let goInfo: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            Text(book.title).font(.title2).bold()
            Text(book.author).foregroundStyle(.secondary)

            Button("Go to the info screen") {
                goInfo()
            }
            .padding(.top, 20)

            Spacer()
        }
        .padding()
        .navigationTitle("Detail")
    }
}

// MARK: - InfoView
struct InfoView: View {
    let goHome: () -> Void

    var body: some View {
        VStack(spacing: 20) {
            Text("Brief description of the app").font(.largeTitle).bold()

            Button("Go to Home") {
                goHome()
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Info")
    }
}
