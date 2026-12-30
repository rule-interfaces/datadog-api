public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CampaignResponseAttributes
        public var id: String
        public let type: Datadog.CampaignResponseData.TypeValue

        public init(attributes: Datadog.CampaignResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .campaign
        }

        private init(attributes: Datadog.CampaignResponseAttributes, id: String, type: Datadog.CampaignResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CampaignResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CampaignResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case campaign
    }
}
