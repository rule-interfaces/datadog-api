import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Finding: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.Finding.TypeValue.finding)
        public let type: Datadog.Finding.TypeValue
        public var attributes: Datadog.FindingAttributes?
        public var id: String?

        public init(attributes: Datadog.FindingAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .finding
        }

        private init(type: Datadog.Finding.TypeValue, attributes: Datadog.FindingAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.Finding.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Finding {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case finding
    }
}
