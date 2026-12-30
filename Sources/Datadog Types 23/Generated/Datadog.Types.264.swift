public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSample: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IssueSampleAttributes
        public var id: String
        public let type: Datadog.IssueSample.TypeValue

        public init(attributes: Datadog.IssueSampleAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .errorTrackingIssueSample
        }

        private init(attributes: Datadog.IssueSampleAttributes, id: String, type: Datadog.IssueSample.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.IssueSample.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IssueSample {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case errorTrackingIssueSample = "error_tracking_issue_sample"
    }
}
