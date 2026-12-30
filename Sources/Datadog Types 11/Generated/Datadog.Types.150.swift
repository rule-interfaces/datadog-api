public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagChangeEventAttributes: Hashable, Sendable, JSON.Coded {
        public var action: Datadog.FeatureFlagChangeEventAttributes.Action
        public var featureFlag: Datadog.FeatureFlagChangeEventFlag
        public var property: Datadog.FeatureFlagChangeEventAttributes.Property
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var versionNumber: Int64
        public var changeMetadata: String?
        public var creationSource: Datadog.FeatureFlagChangeEventAttributes.CreationSource?
        public var description: String?
        public var environment: Datadog.FeatureFlagChangeEventEnvironment?
        public var newValue: String?
        public var previousValue: String?
        public var suggestionReview: Datadog.FeatureFlagChangeEventSuggestionReview?
        public var userId: String?

        public init(
            action: Datadog.FeatureFlagChangeEventAttributes.Action,
            featureFlag: Datadog.FeatureFlagChangeEventFlag,
            property: Datadog.FeatureFlagChangeEventAttributes.Property,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            versionNumber: Int64,
            changeMetadata: String? = nil,
            creationSource: Datadog.FeatureFlagChangeEventAttributes.CreationSource? = nil,
            description: String? = nil,
            environment: Datadog.FeatureFlagChangeEventEnvironment? = nil,
            newValue: String? = nil,
            previousValue: String? = nil,
            suggestionReview: Datadog.FeatureFlagChangeEventSuggestionReview? = nil,
            userId: String? = nil
        ) {
            self.action = action
            self.featureFlag = featureFlag
            self.property = property
            self.timestamp = timestamp
            self.versionNumber = versionNumber
            self.changeMetadata = changeMetadata
            self.creationSource = creationSource
            self.description = description
            self.environment = environment
            self.newValue = newValue
            self.previousValue = previousValue
            self.suggestionReview = suggestionReview
            self.userId = userId
        }
    }
}

extension Datadog.FeatureFlagChangeEventAttributes.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "updated": .updated
            case "deleted": .deleted
            case "archived": .archived
            case "unarchived": .unarchived
            case "scheduled": .scheduled
            case "started": .started
            case "paused": .paused
            case "unpaused": .unpaused
            case "stopped": .stopped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .updated: "updated"
        case .deleted: "deleted"
        case .archived: "archived"
        case .unarchived: "unarchived"
        case .scheduled: "scheduled"
        case .started: "started"
        case .paused: "paused"
        case .unpaused: "unpaused"
        case .stopped: "stopped"
        case .other(let value): value
        }
    }
}

extension Datadog.FeatureFlagChangeEventAttributes.CreationSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UI": .ui
            case "MCP": .mcp
            case "TF": .tf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ui: "UI"
        case .mcp: "MCP"
        case .tf: "TF"
        case .other(let value): value
        }
    }
}

extension Datadog.FeatureFlagChangeEventAttributes.Property {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FLAG": .flag
            case "FLAG_NAME": .flagName
            case "FLAG_DESCRIPTION": .flagDescription
            case "JSON_SCHEMA": .jsonSchema
            case "DISTRIBUTION_CHANNEL": .distributionChannel
            case "REQUIRE_APPROVAL": .requireApproval
            case "VARIANT": .variant
            case "VARIANT_NAME": .variantName
            case "VARIANT_VALUE": .variantValue
            case "ALLOCATIONS": .allocations
            case "ROLLOUT": .rollout
            case "ENVIRONMENT_STATUS": .environmentStatus
            case "DEFAULT_VARIANT": .defaultVariant
            case "OVERRIDE_VARIANT": .overrideVariant
            case "STALENESS_STATUS": .stalenessStatus
            case "SAVED_FILTER": .savedFilter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .flag: "FLAG"
        case .flagName: "FLAG_NAME"
        case .flagDescription: "FLAG_DESCRIPTION"
        case .jsonSchema: "JSON_SCHEMA"
        case .distributionChannel: "DISTRIBUTION_CHANNEL"
        case .requireApproval: "REQUIRE_APPROVAL"
        case .variant: "VARIANT"
        case .variantName: "VARIANT_NAME"
        case .variantValue: "VARIANT_VALUE"
        case .allocations: "ALLOCATIONS"
        case .rollout: "ROLLOUT"
        case .environmentStatus: "ENVIRONMENT_STATUS"
        case .defaultVariant: "DEFAULT_VARIANT"
        case .overrideVariant: "OVERRIDE_VARIANT"
        case .stalenessStatus: "STALENESS_STATUS"
        case .savedFilter: "SAVED_FILTER"
        case .other(let value): value
        }
    }
}

extension Datadog.FeatureFlagChangeEventAttributes {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case deleted
        case archived
        case unarchived
        case scheduled
        case started
        case paused
        case unpaused
        case stopped
        case other(String)
    }
}

extension Datadog.FeatureFlagChangeEventAttributes {
    public enum CreationSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ui
        case mcp
        case tf
        case other(String)
    }
}

extension Datadog.FeatureFlagChangeEventAttributes {
    public enum Property: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case flag
        case flagName
        case flagDescription
        case jsonSchema
        case distributionChannel
        case requireApproval
        case variant
        case variantName
        case variantValue
        case allocations
        case rollout
        case environmentStatus
        case defaultVariant
        case overrideVariant
        case stalenessStatus
        case savedFilter
        case other(String)
    }
}
