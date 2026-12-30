public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseViewUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CaseViewUpdate.TypeValue
        public var attributes: Datadog.CaseViewUpdateAttributes?

        public init(attributes: Datadog.CaseViewUpdateAttributes? = nil) {
            self.attributes = attributes
            self.type = .view
        }

        private init(type: Datadog.CaseViewUpdate.TypeValue, attributes: Datadog.CaseViewUpdateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CaseViewUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseViewUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case view
    }
}
