public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsStopBanditV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsStopBanditV2RequestDataAttributes
        public let type: Datadog.ExperimentsStopBanditV2RequestData.TypeValue

        public init(attributes: Datadog.ExperimentsStopBanditV2RequestDataAttributes) {
            self.attributes = attributes
            self.type = .stopBanditRequest
        }

        private init(attributes: Datadog.ExperimentsStopBanditV2RequestDataAttributes, type: Datadog.ExperimentsStopBanditV2RequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ExperimentsStopBanditV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsStopBanditV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stopBanditRequest = "stop-bandit-request"
    }
}
