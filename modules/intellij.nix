{ pkgs, lib, ... }:

let
  extra-path = with pkgs; [
    jdk21
  ];

  extra-lib = with pkgs; [
    # Add any extra libraries you want accessible to Rider here
  ];

  idea = pkgs.jetbrains.idea.overrideAttrs (attrs: {
    # pname is "intellij-idea" (was "idea"); the launcher lives at $out/bin/<pname>
    # and the bundled files at $out/<pname>/, so derive both from it.
    postInstall = ''
      # Wrap idea with extra tools and libraries
      mv $out/bin/${attrs.pname} $out/bin/.${attrs.pname}-toolless
      makeWrapper $out/bin/.${attrs.pname}-toolless $out/bin/${attrs.pname} \
        --argv0 ${attrs.pname} \
        --prefix PATH : "${lib.makeBinPath extra-path}" \
        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath extra-lib}"

      # Making Unity plugin work!
      # The plugin expects the bundled files two directories up from the binary.
      # Our binary is at $out/bin/${attrs.pname}, so link $out/${attrs.pname}/ into $out/
      shopt -s extglob
      ln -s $out/${attrs.pname}/!(bin) $out/
      shopt -u extglob
    ''
    + attrs.postInstall or "";
  });
in
{
  environment.systemPackages = [
    idea
  ];
}
