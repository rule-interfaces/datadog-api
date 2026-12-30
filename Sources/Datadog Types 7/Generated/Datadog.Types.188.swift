import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceListDataAttributesMetadataItems: Hashable, Sendable, JSON.Coded {
        @Named("isTraced")
        public var isTraced: Bool?
        @Named("isUsm")
        public var isUsm: Bool?

        public init(isTraced: Bool? = nil, isUsm: Bool? = nil) {
            self.isTraced = isTraced
            self.isUsm = isUsm
        }
    }
}
