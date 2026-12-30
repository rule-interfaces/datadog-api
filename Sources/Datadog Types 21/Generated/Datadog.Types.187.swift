public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrunedTraceData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PrunedTraceAttributes
        public var id: String
        public let type: Datadog.PrunedTraceData.TypeValue

        public init(attributes: Datadog.PrunedTraceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .prunedTrace
        }

        private init(attributes: Datadog.PrunedTraceAttributes, id: String, type: Datadog.PrunedTraceData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.PrunedTraceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PrunedTraceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prunedTrace = "pruned_trace"
    }
}
