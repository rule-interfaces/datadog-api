public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFeatureFlagAttributes: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var name: String
        public var valueType: Datadog.CreateFeatureFlagAttributes.ValueType
        public var variants: [Datadog.CreateVariant]
        public var defaultVariantKey: String?
        public var description: String?
        public var distributionChannel: Datadog.CreateFeatureFlagAttributes.DistributionChannel?
        public var jsonSchema: String?
        public var requireApproval: Bool?
        public var stalenessStatus: Datadog.CreateFeatureFlagAttributes.StalenessStatus?
        public var tags: [String]?

        public init(
            key: String,
            name: String,
            valueType: Datadog.CreateFeatureFlagAttributes.ValueType,
            variants: [Datadog.CreateVariant],
            defaultVariantKey: String? = nil,
            description: String? = nil,
            distributionChannel: Datadog.CreateFeatureFlagAttributes.DistributionChannel? = nil,
            jsonSchema: String? = nil,
            requireApproval: Bool? = nil,
            stalenessStatus: Datadog.CreateFeatureFlagAttributes.StalenessStatus? = nil,
            tags: [String]? = nil
        ) {
            self.key = key
            self.name = name
            self.valueType = valueType
            self.variants = variants
            self.defaultVariantKey = defaultVariantKey
            self.description = description
            self.distributionChannel = distributionChannel
            self.jsonSchema = jsonSchema
            self.requireApproval = requireApproval
            self.stalenessStatus = stalenessStatus
            self.tags = tags
        }
    }
}

extension Datadog.CreateFeatureFlagAttributes.DistributionChannel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "CLIENT": .client
            case "SERVER": .server
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .client: "CLIENT"
        case .server: "SERVER"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateFeatureFlagAttributes.StalenessStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "PERMANENT": .permanent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .permanent: "PERMANENT"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateFeatureFlagAttributes.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOOLEAN": .boolean
            case "INTEGER": .integer
            case "NUMERIC": .numeric
            case "STRING": .string
            case "JSON": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "BOOLEAN"
        case .integer: "INTEGER"
        case .numeric: "NUMERIC"
        case .string: "STRING"
        case .json: "JSON"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateFeatureFlagAttributes {
    public enum DistributionChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case client
        case server
        case other(String)
    }
}

extension Datadog.CreateFeatureFlagAttributes {
    public enum StalenessStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case permanent
        case other(String)
    }
}

extension Datadog.CreateFeatureFlagAttributes {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case integer
        case numeric
        case string
        case json
        case other(String)
    }
}
