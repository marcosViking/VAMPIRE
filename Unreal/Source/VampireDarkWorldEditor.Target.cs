using UnrealBuildTool;

public class VampireDarkWorldEditorTarget : TargetRules
{
    public VampireDarkWorldEditorTarget(TargetInfo Target) : base(Target)
    {
        Type = TargetType.Editor;
        DefaultBuildSettings = BuildSettingsVersion.V5;
        ExtraModuleNames.Add("VampireDarkWorld");
    }
}
