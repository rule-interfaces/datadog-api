public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceRepositoryInfoResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.ServiceRepositoryInfoResponseAttributes.Status
        public var commitSha: String?
        public var repositoryUrl: String?

        public init(status: Datadog.ServiceRepositoryInfoResponseAttributes.Status, commitSha: String? = nil, repositoryUrl: String? = nil) {
            self.status = status
            self.commitSha = commitSha
            self.repositoryUrl = repositoryUrl
        }
    }
}

extension Datadog.ServiceRepositoryInfoResponseAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "not_found": .notFound
            case "no_repository": .noRepository
            case "internal_error": .internalError
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .notFound: "not_found"
        case .noRepository: "no_repository"
        case .internalError: "internal_error"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.ServiceRepositoryInfoResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case notFound
        case noRepository
        case internalError
        case unknown
        case other(String)
    }
}
