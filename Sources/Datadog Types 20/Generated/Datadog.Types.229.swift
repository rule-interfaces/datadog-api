public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardEvaluateAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.AIGuardEvaluateAttributesResponse.Action
        public var isBlockingEnabled: Bool
        public var reason: String
        public var tags: [String]
        public var extraTags: [Datadog.AIGuardExtraTag]?
        public var globalProb: Double?
        public var redactionReplacements: [Datadog.AIGuardRedactionReplacement]?
        public var scfwFindings: Datadog.AIGuardScfwFindings?
        public var sdsFindings: [Datadog.AIGuardSdsFinding]?
        public var tagProbs: [String: Double]?

        public init(
            action: Datadog.AIGuardEvaluateAttributesResponse.Action,
            isBlockingEnabled: Bool,
            reason: String,
            tags: [String],
            extraTags: [Datadog.AIGuardExtraTag]? = nil,
            globalProb: Double? = nil,
            redactionReplacements: [Datadog.AIGuardRedactionReplacement]? = nil,
            scfwFindings: Datadog.AIGuardScfwFindings? = nil,
            sdsFindings: [Datadog.AIGuardSdsFinding]? = nil,
            tagProbs: [String: Double]? = nil
        ) {
            self.action = action
            self.isBlockingEnabled = isBlockingEnabled
            self.reason = reason
            self.tags = tags
            self.extraTags = extraTags
            self.globalProb = globalProb
            self.redactionReplacements = redactionReplacements
            self.scfwFindings = scfwFindings
            self.sdsFindings = sdsFindings
            self.tagProbs = tagProbs
        }
    }
}

extension Datadog.AIGuardEvaluateAttributesResponse.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "DENY": .deny
            case "ABORT": .abort
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .deny: "DENY"
        case .abort: "ABORT"
        case .other(let value): value
        }
    }
}

extension Datadog.AIGuardEvaluateAttributesResponse {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case abort
        case other(String)
    }
}
