public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyServiceData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.FastlyServiceData.TypeValue
        public var attributes: Datadog.FastlyServiceAttributes?

        public init(id: String, attributes: Datadog.FastlyServiceAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .fastlyServices
        }

        private init(id: String, type: Datadog.FastlyServiceData.TypeValue, attributes: Datadog.FastlyServiceAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.FastlyServiceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FastlyServiceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fastlyServices = "fastly-services"
    }
}
