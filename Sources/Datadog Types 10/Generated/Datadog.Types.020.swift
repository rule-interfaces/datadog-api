public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateDueDate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseUpdateDueDateAttributes
        public let type: Datadog.CaseUpdateDueDate.TypeValue

        public init(attributes: Datadog.CaseUpdateDueDateAttributes) {
            self.attributes = attributes
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseUpdateDueDateAttributes, type: Datadog.CaseUpdateDueDate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseUpdateDueDate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseUpdateDueDate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
