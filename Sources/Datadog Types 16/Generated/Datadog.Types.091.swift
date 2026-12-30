public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOrUpdateWidgetRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateOrUpdateWidgetRequestAttributes
        public var type: String

        public init(attributes: Datadog.CreateOrUpdateWidgetRequestAttributes, type: String) {
            self.attributes = attributes
            self.type = type
        }
    }
}
