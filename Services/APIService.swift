//
//  APIService.swift
//  Services
//
//  Lives in: Services/APIService.swift
//
//  Intentionally a STUB. Per project requirements, no real networking
//  is implemented — this file exists purely to show WHERE a real
//  networking layer would live, and to give ViewModels a consistent
//  interface to call once you're ready to wire up a backend.
//

import Foundation

protocol APIServiceProtocol {
    // Real implementations would define endpoints and return types here,
    // e.g. func fetchFeed() async throws -> [Post]
}

final class APIService: APIServiceProtocol {
    static let shared = APIService()
    private init() {}

    // Intentionally left unimplemented — UI-only project.
}
