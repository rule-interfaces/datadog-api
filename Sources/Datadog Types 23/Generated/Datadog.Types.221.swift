public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSpanData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsSpanAttributes
        public var id: String
        public let type: Datadog.LLMObsSpanData.TypeValue

        public init(attributes: Datadog.LLMObsSpanAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .span
        }

        private init(attributes: Datadog.LLMObsSpanAttributes, id: String, type: Datadog.LLMObsSpanData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsSpanData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsSpanData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case span
    }
}
