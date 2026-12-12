public import IETF_RFC_8259

extension LinuxFoundation.ModelContextProtocol.Initialize {
    @frozen public struct Result: Sendable, Hashable {
        public var protocolVersion: LinuxFoundation.ModelContextProtocol.Version
        public var capabilities: LinuxFoundation.ModelContextProtocol.Capabilities
        public var serverInfo: LinuxFoundation.ModelContextProtocol.Implementation
        public var instructions: String?

        public init(
            protocolVersion: LinuxFoundation.ModelContextProtocol.Version,
            capabilities: LinuxFoundation.ModelContextProtocol.Capabilities,
            serverInfo: LinuxFoundation.ModelContextProtocol.Implementation,
            instructions: String? = nil
        ) {
            self.protocolVersion = protocolVersion
            self.capabilities = capabilities
            self.serverInfo = serverInfo
            self.instructions = instructions
        }
    }
}

extension LinuxFoundation.ModelContextProtocol.Initialize.Result {
    public var value: IETF.RFC.`8259`.Value {
        var members: [(key: String, value: IETF.RFC.`8259`.Value)] = []
        members.reserveCapacity(4)
        members.append(("protocolVersion", protocolVersion.value))
        members.append(("capabilities", capabilities.value))
        members.append(("serverInfo", serverInfo.value))
        if let instructions { members.append(("instructions", .string(instructions))) }
        return .object(IETF.RFC.`8259`.Object(members))
    }
}
