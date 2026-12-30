public import Coder
public import Datadog_Types_1
public import Datadog_Types_14
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SavedFilterAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var creationType: Datadog.SavedFilterAttributes.CreationType
        public var name: String
        public var targetingRules: [Datadog.SavedFilterTargetingRule]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var migrationMetadata: JSON?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            creationType: Datadog.SavedFilterAttributes.CreationType,
            name: String,
            targetingRules: [Datadog.SavedFilterTargetingRule],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            migrationMetadata: JSON? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.creationType = creationType
            self.name = name
            self.targetingRules = targetingRules
            self.updatedAt = updatedAt
            self.archivedAt = archivedAt
            self.description = description
            self.migrationMetadata = migrationMetadata
        }
    }
}

extension Datadog.SavedFilterAttributes.CreationType {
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

extension Datadog.SavedFilterAttributes {
    public enum CreationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rules
        case list
        case other(String)
    }
}
