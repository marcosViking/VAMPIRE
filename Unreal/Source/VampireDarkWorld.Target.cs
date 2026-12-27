using UnrealBuildTool;

public class VampireDarkWorldTarget : TargetRules
{
    public VampireDarkWorldTarget(TargetInfo Target) : base(Target)
    {
        Type = TargetType.Game;
        DefaultBuildSettings = BuildSettingsVersion.V5;
        ExtraModuleNames.Add("VampireDarkWorld");
    }
}
