public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertAndPublishFormVersionDataAttributes: Hashable, Sendable, JSON.Coded {
        public var dataDefinition: Datadog.FormDataDefinition
        public var uiDefinition: Datadog.FormUiDefinition
        public var upsertParams: Datadog.UpsertAndPublishFormVersionUpsertParams

        public init(dataDefinition: Datadog.FormDataDefinition, uiDefinition: Datadog.FormUiDefinition, upsertParams: Datadog.UpsertAndPublishFormVersionUpsertParams) {
            self.dataDefinition = dataDefinition
            self.uiDefinition = uiDefinition
            self.upsertParams = upsertParams
        }
    }
}
