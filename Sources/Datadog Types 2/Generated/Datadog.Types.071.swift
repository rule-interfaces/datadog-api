import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CycloneDXMetadataComponent: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("bom-ref")
        public var bomRef: String?
        public var type: String?

        public init(name: String, bomRef: String? = nil, type: String? = nil) {
            self.name = name
            self.bomRef = bomRef
            self.type = type
        }
    }
}
