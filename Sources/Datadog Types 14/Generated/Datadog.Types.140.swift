import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Span: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.Span.TypeValue.spans)
        public let type: Datadog.Span.TypeValue
        public var attributes: Datadog.SpansAttributes?
        public var id: String?

        public init(attributes: Datadog.SpansAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .spans
        }

        private init(type: Datadog.Span.TypeValue, attributes: Datadog.SpansAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.Span.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Span {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case spans
    }
}
