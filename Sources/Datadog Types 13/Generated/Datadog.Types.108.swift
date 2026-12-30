public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipFeedbackResultData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OwnershipFeedbackResultAttributes
        public var id: String
        public let type: Datadog.OwnershipFeedbackResultData.TypeValue

        public init(attributes: Datadog.OwnershipFeedbackResultAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ownershipFeedbackResult
        }

        private init(attributes: Datadog.OwnershipFeedbackResultAttributes, id: String, type: Datadog.OwnershipFeedbackResultData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OwnershipFeedbackResultData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OwnershipFeedbackResultData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownershipFeedbackResult = "ownership_feedback_result"
    }
}
