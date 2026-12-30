public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationForwardDestinationSplunk: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public var endpoint: String
        public let type: Datadog.CustomDestinationForwardDestinationSplunk.TypeValue
        public var sourcetype: String?

        public init(accessToken: String, endpoint: String, sourcetype: String? = nil) {
            self.accessToken = accessToken
            self.endpoint = endpoint
            self.sourcetype = sourcetype
            self.type = .splunkHec
        }

        private init(accessToken: String, endpoint: String, type: Datadog.CustomDestinationForwardDestinationSplunk.TypeValue, sourcetype: String?) {
            self.accessToken = accessToken
            self.endpoint = endpoint
            self.type = type
            self.sourcetype = sourcetype
        }
    }
}

extension Datadog.CustomDestinationForwardDestinationSplunk.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationForwardDestinationSplunk {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splunkHec = "splunk_hec"
    }
}
