public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseLinkCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseLinkAttributes
        public let type: Datadog.CaseLinkCreate.TypeValue

        public init(attributes: Datadog.CaseLinkAttributes) {
            self.attributes = attributes
            self.type = .link
        }

        private init(attributes: Datadog.CaseLinkAttributes, type: Datadog.CaseLinkCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseLinkCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseLinkCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case link
    }
}
