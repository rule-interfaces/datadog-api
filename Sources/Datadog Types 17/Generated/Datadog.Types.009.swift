public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPUsageCostConfigPostData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GCPUsageCostConfigPostData.TypeValue
        public var attributes: Datadog.GCPUsageCostConfigPostRequestAttributes?

        public init(attributes: Datadog.GCPUsageCostConfigPostRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .gcpUcConfigPostRequest
        }

        private init(type: Datadog.GCPUsageCostConfigPostData.TypeValue, attributes: Datadog.GCPUsageCostConfigPostRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.GCPUsageCostConfigPostData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GCPUsageCostConfigPostData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcpUcConfigPostRequest = "gcp_uc_config_post_request"
    }
}
