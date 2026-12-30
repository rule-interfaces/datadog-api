public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdatePriority: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseUpdatePriorityAttributes
        public let type: Datadog.CaseUpdatePriority.TypeValue

        public init(attributes: Datadog.CaseUpdatePriorityAttributes) {
            self.attributes = attributes
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseUpdatePriorityAttributes, type: Datadog.CaseUpdatePriority.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseUpdatePriority.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseUpdatePriority {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
