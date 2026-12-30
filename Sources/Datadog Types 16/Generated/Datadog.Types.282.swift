public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationForwardDestinationHttp: Hashable, Sendable, JSON.Coded {
        public var auth: Datadog.CustomDestinationHttpDestinationAuth
        public var endpoint: String
        public let type: Datadog.CustomDestinationForwardDestinationHttp.TypeValue

        public init(auth: Datadog.CustomDestinationHttpDestinationAuth, endpoint: String) {
            self.auth = auth
            self.endpoint = endpoint
            self.type = .http
        }

        private init(auth: Datadog.CustomDestinationHttpDestinationAuth, endpoint: String, type: Datadog.CustomDestinationForwardDestinationHttp.TypeValue) {
            self.auth = auth
            self.endpoint = endpoint
            self.type = type
        }
    }
}

extension Datadog.CustomDestinationForwardDestinationHttp.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationForwardDestinationHttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}
