public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import Datadog_Types_9
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var key: String
        public var name: String
        public var valueType: Datadog.FeatureFlagAttributes.ValueType
        public var variants: [Datadog.Variant]
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var bucketingMode: Datadog.FeatureFlagAttributes.BucketingMode?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var distributionChannel: String?
        public var featureFlagEnvironments: [Datadog.FeatureFlagEnvironment]?
        public var isFavorite: Bool?
        public var jsonSchema: String?
        public var lastUpdatedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requireApproval: Bool?
        public var stalenessDetails: Datadog.FeatureFlagStalenessDetails?
        public var stalenessStatus: String?
        public var stalenessStatusOverride: Datadog.FeatureFlagAttributes.StalenessStatusOverride?
        public var tags: [String]?
        public var terraformManaged: Bool?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            description: String,
            key: String,
            name: String,
            valueType: Datadog.FeatureFlagAttributes.ValueType,
            variants: [Datadog.Variant],
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            bucketingMode: Datadog.FeatureFlagAttributes.BucketingMode? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            distributionChannel: String? = nil,
            featureFlagEnvironments: [Datadog.FeatureFlagEnvironment]? = nil,
            isFavorite: Bool? = nil,
            jsonSchema: String? = nil,
            lastUpdatedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requireApproval: Bool? = nil,
            stalenessDetails: Datadog.FeatureFlagStalenessDetails? = nil,
            stalenessStatus: String? = nil,
            stalenessStatusOverride: Datadog.FeatureFlagAttributes.StalenessStatusOverride? = nil,
            tags: [String]? = nil,
            terraformManaged: Bool? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.description = description
            self.key = key
            self.name = name
            self.valueType = valueType
            self.variants = variants
            self.archivedAt = archivedAt
            self.bucketingMode = bucketingMode
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.distributionChannel = distributionChannel
            self.featureFlagEnvironments = featureFlagEnvironments
            self.isFavorite = isFavorite
            self.jsonSchema = jsonSchema
            self.lastUpdatedBy = lastUpdatedBy
            self.requireApproval = requireApproval
            self.stalenessDetails = stalenessDetails
            self.stalenessStatus = stalenessStatus
            self.stalenessStatusOverride = stalenessStatusOverride
            self.tags = tags
            self.terraformManaged = terraformManaged
            self.updatedAt = updatedAt
        }
    }
}

extension Datadog.FeatureFlagAttributes.BucketingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATADOG": .datadog
            case "EPPO": .eppo
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .datadog: "DATADOG"
        case .eppo: "EPPO"
        case .other(let value): value
        }
    }
}

extension Datadog.FeatureFlagAttributes.StalenessStatusOverride {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STALE": .stale
            case "PERMANENT": .permanent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stale: "STALE"
        case .permanent: "PERMANENT"
        case .other(let value): value
        }
    }
}

extension Datadog.FeatureFlagAttributes.ValueType {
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

extension Datadog.FeatureFlagAttributes {
    public enum BucketingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case datadog
        case eppo
        case other(String)
    }
}

extension Datadog.FeatureFlagAttributes {
    public enum StalenessStatusOverride: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stale
        case permanent
        case other(String)
    }
}

extension Datadog.FeatureFlagAttributes {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case integer
        case numeric
        case string
        case json
        case other(String)
    }
}
