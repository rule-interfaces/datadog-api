public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelZdr: Hashable, Sendable, JSON.Coded {
        public var coverage: Datadog.AiGatewayModelZdr.Coverage
        public var coveredOperations: [String]?
        public var uncoveredOperations: [String]?

        public init(coverage: Datadog.AiGatewayModelZdr.Coverage, coveredOperations: [String]? = nil, uncoveredOperations: [String]? = nil) {
            self.coverage = coverage
            self.coveredOperations = coveredOperations
            self.uncoveredOperations = uncoveredOperations
        }
    }
}

extension Datadog.AiGatewayModelZdr.Coverage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "full": .full
            case "partial": .partial
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .full: "full"
        case .partial: "partial"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayModelZdr {
    public enum Coverage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case full
        case partial
        case none
        case other(String)
    }
}
