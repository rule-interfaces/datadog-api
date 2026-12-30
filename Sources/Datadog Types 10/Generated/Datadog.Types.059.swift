public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCampaignRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateCampaignRequestAttributes
        public let type: Datadog.CreateCampaignRequestData.TypeValue

        public init(attributes: Datadog.CreateCampaignRequestAttributes) {
            self.attributes = attributes
            self.type = .campaign
        }

        private init(attributes: Datadog.CreateCampaignRequestAttributes, type: Datadog.CreateCampaignRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateCampaignRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateCampaignRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case campaign
    }
}
