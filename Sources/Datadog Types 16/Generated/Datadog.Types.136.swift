public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSavedFilterAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var targetingRules: [Datadog.SavedFilterTargetingRuleRequest]
        public var creationType: Datadog.CreateSavedFilterAttributes.CreationType?
        public var description: String?
        public var migrationMetadata: JSON?

        public init(
            name: String,
            targetingRules: [Datadog.SavedFilterTargetingRuleRequest],
            creationType: Datadog.CreateSavedFilterAttributes.CreationType? = nil,
            description: String? = nil,
            migrationMetadata: JSON? = nil
        ) {
            self.name = name
            self.targetingRules = targetingRules
            self.creationType = creationType
            self.description = description
            self.migrationMetadata = migrationMetadata
        }
    }
}

extension Datadog.CreateSavedFilterAttributes.CreationType {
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

extension Datadog.CreateSavedFilterAttributes {
    public enum CreationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rules
        case list
        case other(String)
    }
}
