{
  config,
  pkgs,
  lib,
  username,
  ...
}:

{
  environment.systemPackages = with pkgs; [
    sops
    age
    ssh-to-age
  ];
  sops = {
    validateSopsFiles = true;
    age = {
      keyFile = "/var/lib/sops-nix/key.txt";
    };
    secrets = {
      # SSH keys
      "id_rsa_personal" = {
        sopsFile = ./../secrets/ssh.yaml;
        # TODO: Make the uid not hard-coded
        uid = 1000;
        path = "/home/${username}/.ssh/id_rsa_personal";
        mode = "0600";
      };
      "id_rsa_personal_pub" = {
        sopsFile = ./../secrets/ssh.yaml;
        uid = 1000;
        path = "/home/${username}/.ssh/id_rsa_personal.pub";
        mode = "0600";
      };
      "id_rsa_work" = {
        sopsFile = ./../secrets/ssh.yaml;
        # TODO: Make the uid not hard-coded
        uid = 1000;
        path = "/home/${username}/.ssh/id_rsa_work";
        mode = "0600";
      };
      "id_rsa_work_pub" = {
        sopsFile = ./../secrets/ssh.yaml;
        uid = 1000;
        path = "/home/${username}/.ssh/id_rsa_work.pub";
        mode = "0600";
      };
      "github_commit_signing" = {
        sopsFile = ./../secrets/ssh.yaml;
        uid = 1000;
        path = "/home/${username}/.ssh/github_signing";
        mode = "0600";
      };
      "github_commit_signing_pub" = {
        sopsFile = ./../secrets/ssh.yaml;
        uid = 1000;
        path = "/home/${username}/.ssh/github_signing.pub";
        mode = "0600";
      };
      # SSH configuration
      "config" = {
        sopsFile = ./../secrets/ssh.yaml;
        uid = 1000;
        path = "/home/${username}/.ssh/config";
        mode = "0644";
      };
      # Git configuration
      "gitconfig" = {
        sopsFile = ./../secrets/git.yaml;
        uid = 1000;
        path = "/home/${username}/.gitconfig";
        mode = "0644";
      };
      "gitconfig_work" = {
        sopsFile = ./../secrets/git.yaml;
        uid = 1000;
        path = "/home/${username}/.gitconfig-work";
        mode = "0644";
      };
    };
  };
}
