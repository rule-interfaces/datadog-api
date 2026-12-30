public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RerouteOnCallPageRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RerouteOnCallPageRequestDataAttributes
        public let type: Datadog.RerouteOnCallPageRequestData.TypeValue

        public init(attributes: Datadog.RerouteOnCallPageRequestDataAttributes) {
            self.attributes = attributes
            self.type = .reroute
        }

        private init(attributes: Datadog.RerouteOnCallPageRequestDataAttributes, type: Datadog.RerouteOnCallPageRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RerouteOnCallPageRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RerouteOnCallPageRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reroute
    }
}
