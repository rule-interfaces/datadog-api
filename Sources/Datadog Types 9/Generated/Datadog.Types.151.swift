public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationRuleTrigger: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.AutomationRuleTrigger.TypeValue
        public var data: Datadog.AutomationRuleTriggerData?

        public init(type: Datadog.AutomationRuleTrigger.TypeValue, data: Datadog.AutomationRuleTriggerData? = nil) {
            self.type = type
            self.data = data
        }
    }
}

extension Datadog.AutomationRuleTrigger.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CASE_CREATED": .caseCreated
            case "STATUS_TRANSITIONED": .statusTransitioned
            case "ATTRIBUTE_VALUE_CHANGED": .attributeValueChanged
            case "EVENT_CORRELATION_SIGNAL_CORRELATED": .eventCorrelationSignalCorrelated
            case "CASE_REVIEW_APPROVED": .caseReviewApproved
            case "COMMENT_ADDED": .commentAdded
            case "CASE_MOVED_TO_PROJECT": .caseMovedToProject
            case "CASE_UPDATED": .caseUpdated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .caseCreated: "CASE_CREATED"
        case .statusTransitioned: "STATUS_TRANSITIONED"
        case .attributeValueChanged: "ATTRIBUTE_VALUE_CHANGED"
        case .eventCorrelationSignalCorrelated: "EVENT_CORRELATION_SIGNAL_CORRELATED"
        case .caseReviewApproved: "CASE_REVIEW_APPROVED"
        case .commentAdded: "COMMENT_ADDED"
        case .caseMovedToProject: "CASE_MOVED_TO_PROJECT"
        case .caseUpdated: "CASE_UPDATED"
        case .other(let value): value
        }
    }
}

extension Datadog.AutomationRuleTrigger {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case caseCreated
        case statusTransitioned
        case attributeValueChanged
        case eventCorrelationSignalCorrelated
        case caseReviewApproved
        case commentAdded
        case caseMovedToProject
        case caseUpdated
        case other(String)
    }
}
