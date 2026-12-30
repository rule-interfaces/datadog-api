public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct FolderItemParentResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FolderNullableResourceIdentifier?

        public init(data: Datadog.FolderNullableResourceIdentifier? = nil) {
            self.data = data
        }
    }
}
