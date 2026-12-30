public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipFeedbackRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OwnershipFeedbackRequestAttributes
        public let type: Datadog.OwnershipFeedbackRequestData.TypeValue

        public init(attributes: Datadog.OwnershipFeedbackRequestAttributes) {
            self.attributes = attributes
            self.type = .ownershipFeedback
        }

        private init(attributes: Datadog.OwnershipFeedbackRequestAttributes, type: Datadog.OwnershipFeedbackRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OwnershipFeedbackRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OwnershipFeedbackRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ownershipFeedback = "ownership_feedback"
    }
}
