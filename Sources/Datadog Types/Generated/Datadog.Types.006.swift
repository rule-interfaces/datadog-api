public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAppRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateAppRequestData.TypeValue
        public var attributes: Datadog.CreateAppRequestDataAttributes?

        public init(attributes: Datadog.CreateAppRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .appDefinitions
        }

        private init(type: Datadog.CreateAppRequestData.TypeValue, attributes: Datadog.CreateAppRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CreateAppRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateAppRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appDefinitions
    }
}
