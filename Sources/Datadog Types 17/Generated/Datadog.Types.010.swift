public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPUsageCostConfigPatchData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GCPUsageCostConfigPatchRequestAttributes
        public let type: Datadog.GCPUsageCostConfigPatchData.TypeValue

        public init(attributes: Datadog.GCPUsageCostConfigPatchRequestAttributes) {
            self.attributes = attributes
            self.type = .gcpUcConfigPatchRequest
        }

        private init(attributes: Datadog.GCPUsageCostConfigPatchRequestAttributes, type: Datadog.GCPUsageCostConfigPatchData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.GCPUsageCostConfigPatchData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GCPUsageCostConfigPatchData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcpUcConfigPatchRequest = "gcp_uc_config_patch_request"
    }
}
