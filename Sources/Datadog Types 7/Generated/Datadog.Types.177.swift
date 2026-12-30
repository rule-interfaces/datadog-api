public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributesFilesItems: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var purl: String?

        public init(name: String? = nil, purl: String? = nil) {
            self.name = name
            self.purl = purl
        }
    }
}
