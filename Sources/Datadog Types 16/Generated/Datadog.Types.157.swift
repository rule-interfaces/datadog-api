import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetailedFinding: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.DetailedFinding.TypeValue.detailedFinding)
        public let type: Datadog.DetailedFinding.TypeValue
        public var attributes: Datadog.DetailedFindingAttributes?
        public var id: String?

        public init(attributes: Datadog.DetailedFindingAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .detailedFinding
        }

        private init(type: Datadog.DetailedFinding.TypeValue, attributes: Datadog.DetailedFindingAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.DetailedFinding.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DetailedFinding {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case detailedFinding = "detailed_finding"
    }
}
