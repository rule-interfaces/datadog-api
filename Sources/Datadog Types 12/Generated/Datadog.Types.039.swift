public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaxSessionDurationUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MaxSessionDurationUpdateAttributes
        public let type: Datadog.MaxSessionDurationUpdateData.TypeValue

        public init(attributes: Datadog.MaxSessionDurationUpdateAttributes) {
            self.attributes = attributes
            self.type = .maxSessionDuration
        }

        private init(attributes: Datadog.MaxSessionDurationUpdateAttributes, type: Datadog.MaxSessionDurationUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MaxSessionDurationUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MaxSessionDurationUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maxSessionDuration = "max_session_duration"
    }
}
