public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TraceData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TraceAttributes
        public var id: String
        public let type: Datadog.TraceData.TypeValue

        public init(attributes: Datadog.TraceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .trace
        }

        private init(attributes: Datadog.TraceAttributes, id: String, type: Datadog.TraceData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TraceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TraceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case trace
    }
}
