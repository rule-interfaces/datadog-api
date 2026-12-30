public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagSuggestionAttributes: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var baseFlagHistoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var currentStatus: Datadog.FeatureFlagSuggestionAttributes.CurrentStatus
        public var currentValue: String
        public var featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var lifecycleStatus: Datadog.FeatureFlagSuggestionAttributes.LifecycleStatus
        public var property: String
        public var suggestion: String
        public var comment: String?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var message: String?
        public var suggestionMetadata: Datadog.FeatureFlagSuggestionMetadata?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            action: String,
            baseFlagHistoryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            currentStatus: Datadog.FeatureFlagSuggestionAttributes.CurrentStatus,
            currentValue: String,
            featureFlagId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            lifecycleStatus: Datadog.FeatureFlagSuggestionAttributes.LifecycleStatus,
            property: String,
            suggestion: String,
            comment: String? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            environmentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            message: String? = nil,
            suggestionMetadata: Datadog.FeatureFlagSuggestionMetadata? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.action = action
            self.baseFlagHistoryId = baseFlagHistoryId
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.currentStatus = currentStatus
            self.currentValue = currentValue
            self.featureFlagId = featureFlagId
            self.lifecycleStatus = lifecycleStatus
            self.property = property
            self.suggestion = suggestion
            self.comment = comment
            self.deletedAt = deletedAt
            self.deletedBy = deletedBy
            self.environmentId = environmentId
            self.message = message
            self.suggestionMetadata = suggestionMetadata
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension Datadog.FeatureFlagSuggestionAttributes.CurrentStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "approved": .approved
            case "rejected": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .approved: "approved"
        case .rejected: "rejected"
        case .other(let value): value
        }
    }
}

extension Datadog.FeatureFlagSuggestionAttributes.LifecycleStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "approved": .approved
            case "applied": .applied
            case "rejected": .rejected
            case "discarded": .discarded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .approved: "approved"
        case .applied: "applied"
        case .rejected: "rejected"
        case .discarded: "discarded"
        case .other(let value): value
        }
    }
}

extension Datadog.FeatureFlagSuggestionAttributes {
    public enum CurrentStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case other(String)
    }
}

extension Datadog.FeatureFlagSuggestionAttributes {
    public enum LifecycleStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case applied
        case rejected
        case discarded
        case other(String)
    }
}
