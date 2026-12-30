public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var enabled: Bool
        public var isTemplate: Bool
        public var mode: Datadog.AiGatewayRateLimitAttributes.Mode
        public var name: String
        public var revision: Int64
        public var tags: [String: String]
        public var templateSplitDims: [String]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedBy: String
        public var canQueryMatchingTraffic: Bool?
        public var canQueryWindowUsage: Bool?
        public var costMicrocentsPerMinute: Int64?
        public var inputTokensPerMinute: Int64?
        public var monitorId: Int64?
        public var outputTokensPerMinute: Int64?
        public var requestsPerMinute: Int64?
        public var scopeRestricted: Bool?
        public var selector: [Datadog.AiGatewayRateLimitSelectorEntry]?
        public var teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var windowLimits: [Datadog.AiGatewayRateLimitWindowLimit]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            enabled: Bool,
            isTemplate: Bool,
            mode: Datadog.AiGatewayRateLimitAttributes.Mode,
            name: String,
            revision: Int64,
            tags: [String: String],
            templateSplitDims: [String],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedBy: String,
            canQueryMatchingTraffic: Bool? = nil,
            canQueryWindowUsage: Bool? = nil,
            costMicrocentsPerMinute: Int64? = nil,
            inputTokensPerMinute: Int64? = nil,
            monitorId: Int64? = nil,
            outputTokensPerMinute: Int64? = nil,
            requestsPerMinute: Int64? = nil,
            scopeRestricted: Bool? = nil,
            selector: [Datadog.AiGatewayRateLimitSelectorEntry]? = nil,
            teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            windowLimits: [Datadog.AiGatewayRateLimitWindowLimit]? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.enabled = enabled
            self.isTemplate = isTemplate
            self.mode = mode
            self.name = name
            self.revision = revision
            self.tags = tags
            self.templateSplitDims = templateSplitDims
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.canQueryMatchingTraffic = canQueryMatchingTraffic
            self.canQueryWindowUsage = canQueryWindowUsage
            self.costMicrocentsPerMinute = costMicrocentsPerMinute
            self.inputTokensPerMinute = inputTokensPerMinute
            self.monitorId = monitorId
            self.outputTokensPerMinute = outputTokensPerMinute
            self.requestsPerMinute = requestsPerMinute
            self.scopeRestricted = scopeRestricted
            self.selector = selector
            self.teamId = teamId
            self.userId = userId
            self.windowLimits = windowLimits
        }
    }
}

extension Datadog.AiGatewayRateLimitAttributes.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALERT": .alert
            case "ENFORCE": .enforce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alert: "ALERT"
        case .enforce: "ENFORCE"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayRateLimitAttributes {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case enforce
        case other(String)
    }
}
