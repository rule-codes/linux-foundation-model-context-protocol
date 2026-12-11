public import IETF_RFC_8259

extension LinuxFoundation.ModelContextProtocol {
    @frozen public struct Capabilities: Sendable, Hashable {
        public var tools: LinuxFoundation.ModelContextProtocol.Capabilities.Tools?

        public init(tools: LinuxFoundation.ModelContextProtocol.Capabilities.Tools? = nil) {
            self.tools = tools
        }
    }
}

extension LinuxFoundation.ModelContextProtocol.Capabilities {
    public var value: IETF.RFC.`8259`.Value {
        var members: [(key: String, value: IETF.RFC.`8259`.Value)] = []
        if let tools { members.append(("tools", tools.value)) }
        return .object(IETF.RFC.`8259`.Object(members))
    }
}
