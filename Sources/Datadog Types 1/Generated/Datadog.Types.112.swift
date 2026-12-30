public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppEventAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON?
        public var tags: [String]?
        public var testLevel: Datadog.CIAppEventAttributes.TestLevel?

        public init(attributes: JSON? = nil, tags: [String]? = nil, testLevel: Datadog.CIAppEventAttributes.TestLevel? = nil) {
            self.attributes = attributes
            self.tags = tags
            self.testLevel = testLevel
        }
    }
}

extension Datadog.CIAppEventAttributes.TestLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "session": .session
            case "module": .module
            case "suite": .suite
            case "test": .test
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .session: "session"
        case .module: "module"
        case .suite: "suite"
        case .test: "test"
        case .other(let value): value
        }
    }
}

extension Datadog.CIAppEventAttributes {
    public enum TestLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case session
        case module
        case suite
        case test
        case other(String)
    }
}
