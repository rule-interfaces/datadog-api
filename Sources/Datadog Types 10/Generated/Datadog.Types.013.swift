public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseViewCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseViewCreateAttributes
        public let type: Datadog.CaseViewCreate.TypeValue

        public init(attributes: Datadog.CaseViewCreateAttributes) {
            self.attributes = attributes
            self.type = .view
        }

        private init(attributes: Datadog.CaseViewCreateAttributes, type: Datadog.CaseViewCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseViewCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseViewCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case view
    }
}
