-- Shared dependencies injected by StudioTools
export type Deps = {
	Session: any,
	Workspace: Workspace,
	Lighting: Lighting,
	ReplicatedStorage: ReplicatedStorage,
	ServerScriptService: ServerScriptService,
	StarterGui: StarterGui,
	StarterPlayer: StarterPlayer,
	CollectionService: CollectionService,
	Terrain: Terrain,
	resolvePath: (path: string?) -> Instance?,
	resolveOrCreatePath: (path: string) -> Instance,
	instancePath: (inst: Instance) -> string,
	track: (session: any, inst: Instance) -> (),
	okResult: (data: any) -> string,
	errResult: (msg: string) -> string,
	withRecording: (label: string, fn: () -> ()) -> (boolean, any),
	toVector3: (v: any, fb: Vector3) -> Vector3,
	toColor3: (v: any) -> Color3,
	defaultParent: (session: any, path: string?) -> string,
	MATERIALS: { [string]: Enum.Material },
}

return nil
