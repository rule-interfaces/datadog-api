public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsUpdateExperimentHoldoutOrderV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsUpdateExperimentHoldoutOrderV2RequestDataAttributes
        public let type: Datadog.ExperimentsUpdateExperimentHoldoutOrderV2RequestData.TypeValue

        public init(attributes: Datadog.ExperimentsUpdateExperimentHoldoutOrderV2RequestDataAttributes) {
            self.attributes = attributes
            self.type = .experimentHoldoutOrders
        }

        private init(attributes: Datadog.ExperimentsUpdateExperimentHoldoutOrderV2RequestDataAttributes, type: Datadog.ExperimentsUpdateExperimentHoldoutOrderV2RequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ExperimentsUpdateExperimentHoldoutOrderV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsUpdateExperimentHoldoutOrderV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case experimentHoldoutOrders = "experiment-holdout-orders"
    }
}
