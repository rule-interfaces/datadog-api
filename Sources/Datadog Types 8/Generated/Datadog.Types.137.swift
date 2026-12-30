import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsDevice: Hashable, Sendable, JSON.Coded {
        public var height: Int64
        public var id: String
        public var name: String
        public var width: Int64
        @Named("isMobile")
        public var isMobile: Bool?

        public init(height: Int64, id: String, name: String, width: Int64, isMobile: Bool? = nil) {
            self.height = height
            self.id = id
            self.name = name
            self.width = width
            self.isMobile = isMobile
        }
    }
}
