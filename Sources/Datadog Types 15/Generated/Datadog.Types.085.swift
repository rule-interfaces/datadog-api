public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFeatureFlagAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var distributionChannel: Datadog.UpdateFeatureFlagAttributes.DistributionChannel?
        public var jsonSchema: String?
        public var name: String?
        public var requireApproval: Bool?
        public var stalenessStatus: Datadog.UpdateFeatureFlagAttributes.StalenessStatus?
        public var tags: [String]?
        public var variants: [Datadog.CreateVariant]?

        public init(
            description: String? = nil,
            distributionChannel: Datadog.UpdateFeatureFlagAttributes.DistributionChannel? = nil,
            jsonSchema: String? = nil,
            name: String? = nil,
            requireApproval: Bool? = nil,
            stalenessStatus: Datadog.UpdateFeatureFlagAttributes.StalenessStatus? = nil,
            tags: [String]? = nil,
            variants: [Datadog.CreateVariant]? = nil
        ) {
            self.description = description
            self.distributionChannel = distributionChannel
            self.jsonSchema = jsonSchema
            self.name = name
            self.requireApproval = requireApproval
            self.stalenessStatus = stalenessStatus
            self.tags = tags
            self.variants = variants
        }
    }
}

extension Datadog.UpdateFeatureFlagAttributes.DistributionChannel {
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

extension Datadog.UpdateFeatureFlagAttributes.StalenessStatus {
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

extension Datadog.UpdateFeatureFlagAttributes {
    public enum DistributionChannel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case client
        case server
        case other(String)
    }
}

extension Datadog.UpdateFeatureFlagAttributes {
    public enum StalenessStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case permanent
        case other(String)
    }
}
