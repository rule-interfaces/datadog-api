public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationResponseForwardDestinationSplunk: Hashable, Sendable, JSON.Coded {
        public var endpoint: String
        public let type: Datadog.CustomDestinationResponseForwardDestinationSplunk.TypeValue
        public var sourcetype: String?

        public init(endpoint: String, sourcetype: String? = nil) {
            self.endpoint = endpoint
            self.sourcetype = sourcetype
            self.type = .splunkHec
        }

        private init(endpoint: String, type: Datadog.CustomDestinationResponseForwardDestinationSplunk.TypeValue, sourcetype: String?) {
            self.endpoint = endpoint
            self.type = type
            self.sourcetype = sourcetype
        }
    }
}

extension Datadog.CustomDestinationResponseForwardDestinationSplunk.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationResponseForwardDestinationSplunk {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splunkHec = "splunk_hec"
    }
}
