public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayDeletionReviewData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayDeletionReviewAttributes
        public var id: String
        public let type: Datadog.AiGatewayDeletionReviewData.TypeValue

        public init(attributes: Datadog.AiGatewayDeletionReviewAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .deletionReviews
        }

        private init(attributes: Datadog.AiGatewayDeletionReviewAttributes, id: String, type: Datadog.AiGatewayDeletionReviewData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayDeletionReviewData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayDeletionReviewData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deletionReviews = "deletion-reviews"
    }
}
