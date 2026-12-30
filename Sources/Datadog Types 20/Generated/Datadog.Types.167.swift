public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorTrackingSkipReason: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ErrorTrackingSkipReasonAttributes
        public var id: String
        public let type: Datadog.ErrorTrackingSkipReason.TypeValue

        public init(attributes: Datadog.ErrorTrackingSkipReasonAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .errorTrackingSkipReason
        }

        private init(attributes: Datadog.ErrorTrackingSkipReasonAttributes, id: String, type: Datadog.ErrorTrackingSkipReason.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ErrorTrackingSkipReason.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ErrorTrackingSkipReason {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingSkipReason = "error_tracking_skip_reason"
    }
}
