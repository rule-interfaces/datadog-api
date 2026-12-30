import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProcessSummary: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.ProcessSummary.TypeValue.process)
        public let type: Datadog.ProcessSummary.TypeValue
        public var attributes: Datadog.ProcessSummaryAttributes?
        public var id: String?

        public init(attributes: Datadog.ProcessSummaryAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .process
        }

        private init(type: Datadog.ProcessSummary.TypeValue, attributes: Datadog.ProcessSummaryAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ProcessSummary.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ProcessSummary {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case process
    }
}
