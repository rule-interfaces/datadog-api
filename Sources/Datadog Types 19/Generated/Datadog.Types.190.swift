public import Coder
public import Datadog_Types_1
public import Datadog_Types_14
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SavedFilterSummaryAttributes: Hashable, Sendable, JSON.Coded {
        public var activeFlagCount: Int32
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var creationType: Datadog.SavedFilterSummaryAttributes.CreationType
        public var name: String
        public var productionFlagCount: Int32
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var migrationMetadata: JSON?
        public var targetingRules: [Datadog.SavedFilterTargetingRule]?

        public init(
            activeFlagCount: Int32,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            creationType: Datadog.SavedFilterSummaryAttributes.CreationType,
            name: String,
            productionFlagCount: Int32,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            migrationMetadata: JSON? = nil,
            targetingRules: [Datadog.SavedFilterTargetingRule]? = nil
        ) {
            self.activeFlagCount = activeFlagCount
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.creationType = creationType
            self.name = name
            self.productionFlagCount = productionFlagCount
            self.updatedAt = updatedAt
            self.archivedAt = archivedAt
            self.description = description
            self.migrationMetadata = migrationMetadata
            self.targetingRules = targetingRules
        }
    }
}

extension Datadog.SavedFilterSummaryAttributes.CreationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RULES": .rules
            case "LIST": .list
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rules: "RULES"
        case .list: "LIST"
        case .other(let value): value
        }
    }
}

extension Datadog.SavedFilterSummaryAttributes {
    public enum CreationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rules
        case list
        case other(String)
    }
}
