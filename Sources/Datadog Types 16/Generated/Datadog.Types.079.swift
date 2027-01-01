public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CampaignResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CampaignResponseData

        public init(data: Datadog.CampaignResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignSeatsUserResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AssignSeatsUserResponseData?

        public init(data: Datadog.AssignSeatsUserResponseData? = nil) {
            self.data = data
        }
    }
}
