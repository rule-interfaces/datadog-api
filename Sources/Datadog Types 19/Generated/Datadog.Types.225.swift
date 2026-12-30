public import Coder
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignalGroupingStrategyAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var definition: Datadog.SignalGroupingStrategyDefinition
        public var description: String
        public var longDescription: String
        public var name: String
        public var strategyType: Datadog.SignalGroupingStrategyAttributes.StrategyType
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var configuration: Datadog.SignalGroupingStrategyConfiguration?
        public var configurationSchema: JSON?
        public var createdBy: String?
        public var spec: Datadog.SignalGroupingStrategySpec?
        public var updatedBy: String?
        public var version: Int64?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            definition: Datadog.SignalGroupingStrategyDefinition,
            description: String,
            longDescription: String,
            name: String,
            strategyType: Datadog.SignalGroupingStrategyAttributes.StrategyType,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            configuration: Datadog.SignalGroupingStrategyConfiguration? = nil,
            configurationSchema: JSON? = nil,
            createdBy: String? = nil,
            spec: Datadog.SignalGroupingStrategySpec? = nil,
            updatedBy: String? = nil,
            version: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.definition = definition
            self.description = description
            self.longDescription = longDescription
            self.name = name
            self.strategyType = strategyType
            self.updatedAt = updatedAt
            self.configuration = configuration
            self.configurationSchema = configurationSchema
            self.createdBy = createdBy
            self.spec = spec
            self.updatedBy = updatedBy
            self.version = version
        }
    }
}

extension Datadog.SignalGroupingStrategyAttributes.StrategyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system_defined": .systemDefined
            case "user_defined": .userDefined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .systemDefined: "system_defined"
        case .userDefined: "user_defined"
        case .other(let value): value
        }
    }
}

extension Datadog.SignalGroupingStrategyAttributes {
    public enum StrategyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case systemDefined
        case userDefined
        case other(String)
    }
}
