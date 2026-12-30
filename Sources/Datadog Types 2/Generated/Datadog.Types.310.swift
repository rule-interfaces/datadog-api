public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerImageFlavor: Hashable, Sendable, JSON.Coded {
        public var builtAt: String?
        public var osArchitecture: String?
        public var osName: String?
        public var osVersion: String?
        public var size: Int64?

        public init(builtAt: String? = nil, osArchitecture: String? = nil, osName: String? = nil, osVersion: String? = nil, size: Int64? = nil) {
            self.builtAt = builtAt
            self.osArchitecture = osArchitecture
            self.osName = osName
            self.osVersion = osVersion
            self.size = size
        }
    }
}
