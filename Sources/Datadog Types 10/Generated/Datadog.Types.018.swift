public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseUpdateAttributesAttributes
        public let type: Datadog.CaseUpdateAttributes.TypeValue

        public init(attributes: Datadog.CaseUpdateAttributesAttributes) {
            self.attributes = attributes
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseUpdateAttributesAttributes, type: Datadog.CaseUpdateAttributes.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseUpdateAttributes.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseUpdateAttributes {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}
