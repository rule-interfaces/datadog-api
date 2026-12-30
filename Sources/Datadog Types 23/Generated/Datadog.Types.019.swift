public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateHoldoutV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsCreateHoldoutV2RequestDataAttributes
        public let type: Datadog.ExperimentsCreateHoldoutV2RequestData.TypeValue

        public init(attributes: Datadog.ExperimentsCreateHoldoutV2RequestDataAttributes) {
            self.attributes = attributes
            self.type = .holdouts
        }

        private init(attributes: Datadog.ExperimentsCreateHoldoutV2RequestDataAttributes, type: Datadog.ExperimentsCreateHoldoutV2RequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ExperimentsCreateHoldoutV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsCreateHoldoutV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case holdouts
    }
}
