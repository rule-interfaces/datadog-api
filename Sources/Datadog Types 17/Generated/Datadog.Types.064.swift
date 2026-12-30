public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSearchSpansRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsSearchSpansRequestAttributes
        public let type: Datadog.LLMObsSearchSpansRequestData.TypeValue

        public init(attributes: Datadog.LLMObsSearchSpansRequestAttributes) {
            self.attributes = attributes
            self.type = .spans
        }

        private init(attributes: Datadog.LLMObsSearchSpansRequestAttributes, type: Datadog.LLMObsSearchSpansRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsSearchSpansRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsSearchSpansRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case spans
    }
}
