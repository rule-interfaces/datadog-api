public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardMeta: Hashable, Sendable, JSON.Coded {
        public var codingAgent: String?
        public var confidenceThreshold: Datadog.AIGuardConfidenceThresholdOverride?
        public var env: String?
        public var isSdsEnabledOverride: Bool?
        public var service: String?
        public var toolPolicies: [String: Datadog.AIGuardMeta.ToolPolicies]?

        public init(
            codingAgent: String? = nil,
            confidenceThreshold: Datadog.AIGuardConfidenceThresholdOverride? = nil,
            env: String? = nil,
            isSdsEnabledOverride: Bool? = nil,
            service: String? = nil,
            toolPolicies: [String: Datadog.AIGuardMeta.ToolPolicies]? = nil
        ) {
            self.codingAgent = codingAgent
            self.confidenceThreshold = confidenceThreshold
            self.env = env
            self.isSdsEnabledOverride = isSdsEnabledOverride
            self.service = service
            self.toolPolicies = toolPolicies
        }
    }
}

extension Datadog.AIGuardMeta.ToolPolicies {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PASS": .pass
            case "BLOCK": .block
            case "EVALUATE": .evaluate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pass: "PASS"
        case .block: "BLOCK"
        case .evaluate: "EVALUATE"
        case .other(let value): value
        }
    }
}

extension Datadog.AIGuardMeta {
    public enum ToolPolicies: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pass
        case block
        case evaluate
        case other(String)
    }
}
