public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCampaignRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpdateCampaignRequestAttributes
        public let type: Datadog.UpdateCampaignRequestData.TypeValue

        public init(attributes: Datadog.UpdateCampaignRequestAttributes) {
            self.attributes = attributes
            self.type = .campaign
        }

        private init(attributes: Datadog.UpdateCampaignRequestAttributes, type: Datadog.UpdateCampaignRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.UpdateCampaignRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateCampaignRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case campaign
    }
}
