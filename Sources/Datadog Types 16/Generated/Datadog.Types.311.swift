public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationResponseForwardDestinationHttp: Hashable, Sendable, JSON.Coded {
        public var auth: Datadog.CustomDestinationResponseHttpDestinationAuth
        public var endpoint: String
        public let type: Datadog.CustomDestinationResponseForwardDestinationHttp.TypeValue

        public init(auth: Datadog.CustomDestinationResponseHttpDestinationAuth, endpoint: String) {
            self.auth = auth
            self.endpoint = endpoint
            self.type = .http
        }

        private init(auth: Datadog.CustomDestinationResponseHttpDestinationAuth, endpoint: String, type: Datadog.CustomDestinationResponseForwardDestinationHttp.TypeValue) {
            self.auth = auth
            self.endpoint = endpoint
            self.type = type
        }
    }
}

extension Datadog.CustomDestinationResponseForwardDestinationHttp.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationResponseForwardDestinationHttp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}
