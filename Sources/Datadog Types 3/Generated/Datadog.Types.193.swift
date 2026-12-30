public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagChangeEventSuggestionReview: Hashable, Sendable, JSON.Coded {
        public var lifecycleStatus: Datadog.FeatureFlagChangeEventSuggestionReview.LifecycleStatus
        public var status: Datadog.FeatureFlagChangeEventSuggestionReview.Status
        public var requesterComment: String?
        public var reviewerComment: String?
        public var suggestionCreatedBy: String?

        public init(
            lifecycleStatus: Datadog.FeatureFlagChangeEventSuggestionReview.LifecycleStatus,
            status: Datadog.FeatureFlagChangeEventSuggestionReview.Status,
            requesterComment: String? = nil,
            reviewerComment: String? = nil,
            suggestionCreatedBy: String? = nil
        ) {
            self.lifecycleStatus = lifecycleStatus
            self.status = status
            self.requesterComment = requesterComment
            self.reviewerComment = reviewerComment
            self.suggestionCreatedBy = suggestionCreatedBy
        }
    }
}

extension Datadog.FeatureFlagChangeEventSuggestionReview.LifecycleStatus {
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

extension Datadog.FeatureFlagChangeEventSuggestionReview.Status {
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

extension Datadog.FeatureFlagChangeEventSuggestionReview {
    public enum LifecycleStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case applied
        case rejected
        case discarded
        case other(String)
    }
}

extension Datadog.FeatureFlagChangeEventSuggestionReview {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case rejected
        case other(String)
    }
}
