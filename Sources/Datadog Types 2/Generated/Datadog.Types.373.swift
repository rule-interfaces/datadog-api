import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3APISpecInterfaceFileRef: Hashable, Sendable, JSON.Coded {
        @Named("fileRef")
        public var fileRef: String

        public init(fileRef: String) {
            self.fileRef = fileRef
        }
    }
}
