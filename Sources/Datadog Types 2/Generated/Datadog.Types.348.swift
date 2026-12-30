public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomDestinationResponseForwardDestinationMicrosoftSentinel: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var dataCollectionEndpoint: String
        public var dataCollectionRuleId: String
        public var streamName: String
        public var tenantId: String
        public let type: Datadog.CustomDestinationResponseForwardDestinationMicrosoftSentinel.TypeValue

        public init(clientId: String, dataCollectionEndpoint: String, dataCollectionRuleId: String, streamName: String, tenantId: String) {
            self.clientId = clientId
            self.dataCollectionEndpoint = dataCollectionEndpoint
            self.dataCollectionRuleId = dataCollectionRuleId
            self.streamName = streamName
            self.tenantId = tenantId
            self.type = .microsoftSentinel
        }

        private init(
            clientId: String,
            dataCollectionEndpoint: String,
            dataCollectionRuleId: String,
            streamName: String,
            tenantId: String,
            type: Datadog.CustomDestinationResponseForwardDestinationMicrosoftSentinel.TypeValue
        ) {
            self.clientId = clientId
            self.dataCollectionEndpoint = dataCollectionEndpoint
            self.dataCollectionRuleId = dataCollectionRuleId
            self.streamName = streamName
            self.tenantId = tenantId
            self.type = type
        }
    }
}

extension Datadog.CustomDestinationResponseForwardDestinationMicrosoftSentinel.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomDestinationResponseForwardDestinationMicrosoftSentinel {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case microsoftSentinel = "microsoft_sentinel"
    }
}
