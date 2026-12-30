public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateFormDataAttributes: Hashable, Sendable, JSON.Coded {
        public var formUpdate: Datadog.FormUpdateAttributes

        public init(formUpdate: Datadog.FormUpdateAttributes) {
            self.formUpdate = formUpdate
        }
    }
}
