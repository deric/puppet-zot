# @summary Zot installation
# @param binary
# @param version
# @api private
class zot::install (
  String           $binary = $zot::binary,
  Stdlib::Unixpath $bin_path = $zot::bin_path,
  String           $version = $zot::version,
  Zot::Arch        $arch = $zot::arch,
  Zot::Os          $os = $zot::os,
  Stdlib::HTTPUrl  $download_mirror = $zot::download_mirror,
) {
  $zot_binary = "${bin_path}/${zot::binary}"
  # add suffix for specific version
  $_zot = "${zot_binary}-${version}"
  # creates must point at the versioned file, not the symlink, so a version bump triggers a download
  archive { $_zot:
    source          => "${zot::download_mirror}/v${version}/zot-${os}-${arch}",
    checksum_verify => false,
    extract         => true,
    extract_path    => $bin_path,
    extract_command => 'chmod +x %s',
    cleanup         => false,
    creates         => $_zot,
  }

  file { $zot_binary:
    ensure  => link,
    target  => $_zot,
    replace => true,
  }

  if $zot::manage_zli {
    $zli_binary = "${bin_path}/zli"
    $_zli = "${zli_binary}-${version}"
    archive { $_zli:
      source          => "${zot::download_mirror}/v${version}/zli-${os}-${arch}",
      checksum_verify => false,
      extract         => true,
      extract_path    => $bin_path,
      extract_command => 'chmod +x %s',
      cleanup         => false,
      creates         => $_zli,
    }

    file { $zli_binary:
      ensure  => link,
      target  => $_zli,
      replace => true,
    }
  }

  if $zot::manage_zb {
    $zb_binary = "${bin_path}/zb"
    $_zb = "${zb_binary}-${version}"
    archive { $_zb:
      source          => "${zot::download_mirror}/v${version}/zb-${os}-${arch}",
      checksum_verify => false,
      extract         => true,
      extract_path    => $bin_path,
      extract_command => 'chmod +x %s',
      cleanup         => false,
      creates         => $_zb,
    }

    file { $zb_binary:
      ensure  => link,
      target  => $_zb,
      replace => true,
    }
  }
}
