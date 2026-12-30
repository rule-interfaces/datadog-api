public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var costsToAllocate: [Datadog.ArbitraryRuleResponseDataAttributesCostsToAllocateItems]
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var orderId: Int64
        public var provider: [String]
        public var ruleName: String
        public var strategy: Datadog.ArbitraryRuleResponseDataAttributesStrategy
        public var type: String
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var version: Int32
        public var isOotb: Bool?
        public var lastModifiedUserUuid: String?
        public var processingStatus: String?
        public var rejected: Bool?
        public var ruleCategory: Datadog.ArbitraryRuleResponseDataAttributes.RuleCategory?
        public var validFromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var validThroughDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(
            costsToAllocate: [Datadog.ArbitraryRuleResponseDataAttributesCostsToAllocateItems],
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            orderId: Int64,
            provider: [String],
            ruleName: String,
            strategy: Datadog.ArbitraryRuleResponseDataAttributesStrategy,
            type: String,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            version: Int32,
            isOotb: Bool? = nil,
            lastModifiedUserUuid: String? = nil,
            processingStatus: String? = nil,
            rejected: Bool? = nil,
            ruleCategory: Datadog.ArbitraryRuleResponseDataAttributes.RuleCategory? = nil,
            validFromDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            validThroughDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
        ) {
            self.costsToAllocate = costsToAllocate
            self.created = created
            self.enabled = enabled
            self.orderId = orderId
            self.provider = provider
            self.ruleName = ruleName
            self.strategy = strategy
            self.type = type
            self.updated = updated
            self.version = version
            self.isOotb = isOotb
            self.lastModifiedUserUuid = lastModifiedUserUuid
            self.processingStatus = processingStatus
            self.rejected = rejected
            self.ruleCategory = ruleCategory
            self.validFromDate = validFromDate
            self.validThroughDate = validThroughDate
        }
    }
}

extension Datadog.ArbitraryRuleResponseDataAttributes.RuleCategory {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "ai_gateway": .aiGateway
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .aiGateway: "ai_gateway"
        case .other(let value): value
        }
    }
}

extension Datadog.ArbitraryRuleResponseDataAttributes {
    public enum RuleCategory: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case aiGateway
        case other(String)
    }
}
