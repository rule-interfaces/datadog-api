public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateBanditV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsCreateBanditV2RequestDataAttributes
        public let type: Datadog.ExperimentsCreateBanditV2RequestData.TypeValue

        public init(attributes: Datadog.ExperimentsCreateBanditV2RequestDataAttributes) {
            self.attributes = attributes
            self.type = .bandits
        }

        private init(attributes: Datadog.ExperimentsCreateBanditV2RequestDataAttributes, type: Datadog.ExperimentsCreateBanditV2RequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ExperimentsCreateBanditV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsCreateBanditV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bandits
    }
}
