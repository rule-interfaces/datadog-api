import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SBOMMetadataComponent: Hashable, Sendable, JSON.Coded {
        @Named("bom-ref")
        public var bomRef: String?
        public var name: String?
        public var type: String?

        public init(bomRef: String? = nil, name: String? = nil, type: String? = nil) {
            self.bomRef = bomRef
            self.name = name
            self.type = type
        }
    }
}
