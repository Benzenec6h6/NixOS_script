{
  inputs,
  vars,
  ...
}: {
  programs.shojiwm = {
    enable = true;
    package = inputs.shojiwm.packages.${vars.system}.default;

    # 初期設定ファイル (~/.config/shojiwm/src/index.tsx など) を自動生成したい場合
    initConfig = {
      enable = true;
      users = [vars.user.name];
    };

    # 画面キャプチャや共有のためのポータル (デフォルトでtrueですが明示も可能)
    portal.enable = true;
  };
}
