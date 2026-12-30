public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SBOM: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SBOMAttributes?
        public var id: String?
        public var type: String?

        public init(attributes: Datadog.SBOMAttributes? = nil, id: String? = nil, type: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}
