public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseAssign: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseAssignAttributes
        public let type: Datadog.CaseAssign.TypeValue

        public init(attributes: Datadog.CaseAssignAttributes) {
            self.attributes = attributes
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseAssignAttributes, type: Datadog.CaseAssign.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseAssign.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseAssign {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
