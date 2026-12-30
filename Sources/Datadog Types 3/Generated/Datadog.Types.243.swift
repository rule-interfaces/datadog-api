public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMetaInstallMethod: Hashable, Sendable, JSON.Coded {
        public var installerVersion: String?
        public var tool: String?
        public var toolVersion: String?

        public init(installerVersion: String? = nil, tool: String? = nil, toolVersion: String? = nil) {
            self.installerVersion = installerVersion
            self.tool = tool
            self.toolVersion = toolVersion
        }
    }
}
