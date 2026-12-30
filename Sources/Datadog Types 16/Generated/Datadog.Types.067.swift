public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePageRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreatePageRequestData.TypeValue
        public var attributes: Datadog.CreatePageRequestDataAttributes?

        public init(attributes: Datadog.CreatePageRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .pages
        }

        private init(type: Datadog.CreatePageRequestData.TypeValue, attributes: Datadog.CreatePageRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CreatePageRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreatePageRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pages
    }
}
