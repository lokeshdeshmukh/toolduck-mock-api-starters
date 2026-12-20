import Foundation

/// Swift URLSession starter for ToolDuck Mock API (https://toolduck.in/mock-api/).
/// Generate Swift Codable models directly from JSON via https://toolduck.in/json-to-swift/
struct MockUser: Codable, Identifiable {
    let id: Int
    let name: String
    let email: String
}

enum MockApiError: Error {
    case invalidURL
    case httpStatus(Int, String)
}

final class MockApiClient {
    private let baseURL: String

    init(baseURL: String) {
        self.baseURL = baseURL.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
    }

    func fetchUser(id: Int, scenario: String? = nil) async throws -> MockUser {
        guard let url = URL(string: "\(baseURL)/users/\(id)") else {
            throw MockApiError.invalidURL
        }

        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        if let scenario = scenario, !scenario.isEmpty {
            request.setValue(scenario, forHTTPHeaderField: "X-Mock-Scenario")
        }

        let (data, response) = try await URLSession.shared.data(for: request)
        if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
            let body = String(data: data, encoding: .utf8) ?? ""
            throw MockApiError.httpStatus(http.statusCode, body)
        }

        return try JSONDecoder().decode(MockUser.self, from: data)
    }
}
