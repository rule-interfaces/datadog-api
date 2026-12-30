public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBatchResult: Hashable, Sendable, JSON.Coded {
        public var device: String?
        public var duration: Double?
        public var executionRule: Datadog.SyntheticsBatchResult.ExecutionRule?
        public var location: String?
        public var resultId: String?
        public var retries: Double?
        public var status: Datadog.SyntheticsBatchResult.Status?
        public var testName: String?
        public var testPublicId: String?
        public var testType: Datadog.SyntheticsBatchResult.TestType?

        public init(
            device: String? = nil,
            duration: Double? = nil,
            executionRule: Datadog.SyntheticsBatchResult.ExecutionRule? = nil,
            location: String? = nil,
            resultId: String? = nil,
            retries: Double? = nil,
            status: Datadog.SyntheticsBatchResult.Status? = nil,
            testName: String? = nil,
            testPublicId: String? = nil,
            testType: Datadog.SyntheticsBatchResult.TestType? = nil
        ) {
            self.device = device
            self.duration = duration
            self.executionRule = executionRule
            self.location = location
            self.resultId = resultId
            self.retries = retries
            self.status = status
            self.testName = testName
            self.testPublicId = testPublicId
            self.testType = testType
        }
    }
}

extension Datadog.SyntheticsBatchResult.ExecutionRule {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blocking": .blocking
            case "non_blocking": .nonBlocking
            case "skipped": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocking: "blocking"
        case .nonBlocking: "non_blocking"
        case .skipped: "skipped"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsBatchResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "passed": .passed
            case "skipped": .skipped
            case "failed": .failed
            case "in_progress": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .passed: "passed"
        case .skipped: "skipped"
        case .failed: "failed"
        case .inProgress: "in_progress"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsBatchResult.TestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "browser": .browser
            case "mobile": .mobile
            case "network": .network
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .browser: "browser"
        case .mobile: "mobile"
        case .network: "network"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsBatchResult {
    public enum ExecutionRule: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocking
        case nonBlocking
        case skipped
        case other(String)
    }
}

extension Datadog.SyntheticsBatchResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case passed
        case skipped
        case failed
        case inProgress
        case other(String)
    }
}

extension Datadog.SyntheticsBatchResult {
    public enum TestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case browser
        case mobile
        case network
        case other(String)
    }
}
