public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateCustomAttribute: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomAttributeValue
        public let type: Datadog.CaseUpdateCustomAttribute.TypeValue

        public init(attributes: Datadog.CustomAttributeValue) {
            self.attributes = attributes
            self.type = .`case`
        }

        private init(attributes: Datadog.CustomAttributeValue, type: Datadog.CaseUpdateCustomAttribute.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseUpdateCustomAttribute.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseUpdateCustomAttribute {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
