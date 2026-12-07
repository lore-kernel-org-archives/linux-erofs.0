Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1DE606A31D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 17:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jk0m41ME
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjpmH4F07z2y2T;
	Tue, 08 Dec 2026 04:21:19 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796664079;
	cv=none; b=KhPrAxsxJEWaGkOV7AEtlIfVviYvwoL04AnN4x+S2SakgAyB3JL7LpFJRYeuG9eS4kHqtx4vTbOMaPLIxmemrINY8/uKJwOF63lRElhgHEJfluIKk3wYJMr6k7KVfWFtjRPWeuxLw52SsONlwPia8LXGJJ+tbhxESzTxIpxG7nzGHQukAqRHr1BP4L8Ssg43loBeQQdY2ohuwReGHopozWeDujqoyoODIFt1Aa7ApnECzkngz085Iyc4A+SRbDzgHaMSTdjUCn6+XWt2nt/4dKmDLe6zewFnOmAqBffKzdLeVuTltoj3QPmpAypaZPn7qIMi7c511VmwJMI7HvsnqA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796664079; c=relaxed/relaxed;
	bh=496q4k8Nj6OznHKvryULwraDIjHlJL3FY+N5hKrjlaA=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=aEq0k3MbhY93CfD7aV8Bykn0WYro0NzPBOZfKaSrKQGYSdN4BGR8xnZizbhtppnie9CeO85RQH2sUoYfaaucKYLvRTxEFLcabyP7VLygnRts+OfjqMrkNV4Kd4avlrMOBj9X1XU9X7IOX1YwDtT+O3HTA2BI2P2oznHl0c4I7b9vkjMpyTehYwGdU26iZut9vGMDVVdiVVz/anTR3WSsp5zDJVRC83N3rkM6LXn/70XpMVkC6K3AmjOe8suxthpUY0AL1UlXOgpL3wxxCOskBUkgGe4NhAWFke+N/4uzrcQIxOiA/9HAs0ObuVlM46EXSQLV90NaK4QoW1T7cvgepw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jk0m41ME; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jk0m41ME;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjpmG01jzz2xSS
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 04:21:17 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D1CE444436;
	Mon,  7 Dec 2026 17:21:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 465EC1F00936;
	Mon,  7 Dec 2026 17:21:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664075;
	bh=496q4k8Nj6OznHKvryULwraDIjHlJL3FY+N5hKrjlaA=;
	h=From:Subject:Date:To:Cc;
	b=Jk0m41MEiedDK9r6bX5wSZKn0XjDrdB6xZhGyWCHLaAM1FRvWm57mRWVptqwv9oF5
	 72A7HoCS3tOw2kvsGQZvdf26RYdN0n6aWY/TI8iY1jl95JyFWAt+ltckOEmYvWvz5C
	 A3aBxrg5Ni5Pub0u/954CbQX/A5iJ+1ZOnwjvhpWt/2EavlQ6aqj83SSZTei6JYbwF
	 AtlG7EyVXqQtJsqVmRnjrnueA05uiDGYZuhOWP8qZ7GBPwWx4Va+s2R+useCLHm/X3
	 YmzQe3cKsI06QSX+xjLhfOPq0ty8sTHT7QvJqwlmhi7tlU+LvsUNZeZWLLwr7eblir
	 kHJIlrq8l4t8Q==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 00/10] erofs-utils: build images from UAPI.16 file
 manifests
Date: Mon, 07 Dec 2026 18:20:38 +0100
Message-Id: <20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org>
X-Mailing-List: linux-erofs@lists.ozlabs.org
List-Id: <linux-erofs.lists.ozlabs.org>
List-Help: <mailto:linux-erofs+help@lists.ozlabs.org>
List-Owner: <mailto:linux-erofs+owner@lists.ozlabs.org>
List-Post: <mailto:linux-erofs@lists.ozlabs.org>
List-Subscribe: <mailto:linux-erofs+subscribe@lists.ozlabs.org>,
  <mailto:linux-erofs+subscribe-digest@lists.ozlabs.org>,
  <mailto:linux-erofs+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBBFryKzbtCkEG2vUlxMklGn0CgZlYJ49
 yZ1+T7/vQOEEpPAszog0c7Cc8ygbxX4CeNIikNmMI2x2jSt2nBhbdUHIw8kq9IPe+/aoD12CNl
 aEg38/Rdf/cWyuTf5tWTKw6GQcgmjn8o0Jx451oF2OM8fsGUpVJAAAAA=
X-Change-ID: 20261207-uapi16-manifest-196387d1ca8a
To: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>
Cc: Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>, 
 Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>, 
 Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>, 
 Lennart Poettering <lennart@poettering.net>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chengyu Zhu <hudson@cyzhu.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=10177; i=brauner@kernel.org;
 h=from:subject:message-id; bh=vYhmbLHVViO2+h/bv2VasZI2N2VidKWqjXvcGCOIGJA=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFur0t62MYDW28vXnom054k7vxoj3xTMBCw9O2
 447X0CwvTKJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxbq9AAKCRCOsFbVPuyx
 LeI8EADn9MwVLv+ncjAqyunLYrEosQwzx1eV2iKrK1RYsqTWMpOwmVCoK31u8rPtTsmA+Mrvui2
 RX0AccIl+vT4sYqKqofu31hlMrsp7nLJp6DnLzFzRmnNdXRPOwHb4qX44DeBy4iMjp6m2Ci55jU
 diAQAWIMTB9WlL2pPaCpbpX5bRpt77ImjEZII6WgHBO/hv53pB7l0U3pEIztViU3UtcBzMliS1R
 9HvpzGnn5AgOqebePuSJSaw4jBazbZmiMNPzOfTgja+JExTvxhKt/qrT6c5jEmPvLYF0ZCIYtOk
 sOsoMrP2PXQoHXB9bEexS/C3593WowNpKebvTckPXGB8gIMPLGL72j5PTvqvpNNbRVJet7UkYW7
 8tBMytvGZVjpA0TKjh0NMhql3eEw75bsdTELN0Q+xLJ464o/ylYbyZ1JdItqj0ICJ4kuIBFf70T
 zDCHOXt9oGD4sRd5vNkfCAgUEcNulNPbjI0a8Iiy+mFJO93JjODmdftAXZDWZGom89CoBq3RO0A
 Ly+KVPb8By0aPoRdUdiZOXKk0KlPkYwTaUkSaFfchGD0da4DKPpWGkbV9ninwNebRb/FId5/h7G
 ABaE/jdQkZa02QpEgrOIu6UQOOwRQzOQbSZk3wkCg8dwSrSuGxcJIikxmZ68wTojxkYen/THckN
 VRsaVtSpGIFXkrQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UAPI.16 file manifests describe a tree of files (cf. [1]). A manifest is
a JSON text sequence that lists every file with its name, type, owner,
mode, timestamps, extended attributes and hard links, and for a regular
file its size, its SHA-256 hash and where its data can be taken from: a
file next to the manifest, a part of one, a URL or the bytes the
manifest carries itself. It's the same idea as SHA256SUMS and mtree(5),
and a manifest can be signed. The format was written with mkosi and
systemd-sysupdate in mind.

I'd like mkfs.erofs to build images from them. With a manifest the image
doesn't have to come from a directory that already looks exactly like
the final tree. Owners, modes, device nodes and whiteouts come from the
manifest, so nobody has to be root, or pretend to be, to put that tree
together first. The data can come from files below a data directory,
from parts of larger files or from the manifest itself. And the data is
checked against the hashes in the manifest while the image is built.
Data that the manifest has no hash for goes in with a warning.

erofs-utils doesn't parse any JSON for this. libuapi16 (cf. [2]) reads
and checks the manifest, and hands out for every file where its data can
be taken from, with a plan of what to read and what to check. mkfs.erofs
opens and hashes the data itself, below the data directory only and
without following symbolic links.

The series:

- first fixes two old bugs that make large xattr ibodies read back
  wrong: an ibody of exactly 64 KiB gets an i_xattr_icount of 0, and a
  count that doesn't fit into 16 bits is truncated
- detects libuapi16 0.2.0 or later, with --with-uapi16 defaulting to
  auto
- keeps the result of lseek() in erofs_write_unencoded_data() in an
  off_t, as the importer can take data from 2 GiB or more into a file
- adds a data source that an importer opens itself, so lib/inode.c
  doesn't call into the importer
- adds the importer in lib/uapi16.c next to the tar importer, but in a
  convenience library of its own, so only mkfs.erofs links libuapi16,
  and not fsck.erofs, dump.erofs, erofsfuse, mount.erofs or liberofsfuse
- adds --uapi16-manifest=FILE to mkfs.erofs
- verifies pkcs7 signatures of manifests with OpenSSL
- adds --uapi16-verify=FILE, with which mkfs.erofs only builds from a
  manifest that a certificate in FILE signed
- documents both in the manpage

    mkfs.erofs --uapi16-manifest=tree.Uapi16Manifest \
               [--uapi16-verify=certs.pem] tree.erofs DATADIR

There's a short recording of building an image from a signed manifest,
and of mkfs.erofs refusing one with a changed mode, at [3].

Patches 1 and 2 fix bugs that a directory or a tarball hits today, and
that a manifest makes easy to hit. They stand on their own and can go in
ahead of the rest.

The series needs libuapi16 0.2. libuapi16 built from main has that
version.

The data is read twice, once for the hash and once for the image.
Hashing while writing would mean hooking every write path in lib/inode.c
and the compressors, and copy_file_range() could no longer reflink the
data. The second read goes through the descriptor that was hashed, so a
file can't be swapped in between.

Without -U the UUID of the image is fsUUID of the manifest, or else it's
derived from the SHA-256 of the signed part of the manifest. So the same
manifest always gives the same UUID, signing it doesn't change the UUID,
and with SOURCE_DATE_EPOCH set the same manifest and data give the same
image. -U and -L can't override fsUUID and fsLabel, as the spec has a
new file system take them from the manifest.

libuapi16 judges the validity windows and revocations of the manifest
and its files at the current time, whatever -T or SOURCE_DATE_EPOCH say.
So an expired or revoked manifest or file fails the build, and a
manifest past its window can't be built again.

With --uapi16-verify=FILE mkfs.erofs only builds from a manifest with a
pkcs7 signature made with the key of one of the certificates in FILE. It
verifies that before it opens the image, so when a manifest doesn't
verify no image is left behind. That includes what the signer said about
the validity of the manifest and its files, so an expired or revoked
signed manifest is refused there as well. The manifest is copied to
TMPDIR while it's verified, and the build then reads that copy, also
when the manifest came through a pipe, and refuses it if it changed in
between. The signed part streams through SHA-256, SHA-384 and SHA-512
digests and is never kept in mkfs.erofs' memory, only in the copy in
TMPDIR, which needs room for all of it. So a manifest of millions of
files is fine. Other digests don't verify. The signature covers the
manifest and with it the hashes of the data, so with the option a
regular file whose data no hash covers fails the build. The certificates
are trusted as they are, without chains, expiry or revocation, which is
how systemd trusts the certificates of UAPI.16 manifests. Without the
option mkfs.erofs doesn't verify signatures at all.

PKCS#7 is done with the CMS of OpenSSL, which erofs-utils links
optionally already. OpenPGP would need yet another library, and systemd
only verifies the PKCS#7 signatures of UAPI.16 manifests as well. With
--uapi16-verify a manifest that only has OpenPGP signatures is refused.
A signature has to be a detached CMS over data in DER. One whose key
field isn't the SHA-256 of one of the certificates is passed over, only
the first 16 of the others are tried, and a signature with more than 8
signers isn't tried, so a manifest can't make mkfs.erofs verify without
end. The option only exists with both libuapi16 and OpenSSL.

URLs, encoded sources, sub-manifests and --incremental aren't supported
for now. For a URL or an encoded source mkfs.erofs moves on to the next
source the manifest lists for the file.

The tests aren't part of the series as dev doesn't carry any. They'll go
to experimental-tests, in its tests/erofs/ layout, as a follow-up. The
suite I used has 143 tests:

- round trips through fsmanifest, uapi16's own tool, mkfs.erofs,
  fsck.erofs --extract and fsmanifest again, with lz4hc, zstd, lzma,
  chunks, fragments, ztailpacking and dedupe
- packs, literals, holes and data past 2 and 4 GiB into a file, with the
  same options and 48bit, and a sparse file of 5 GiB
- corrupted data, files that can't be read, planted symbolic links and
  sources that are refused
- hard links whose names disagree in any field, and --hard-dereference
- xattrs at the limits of an entry and of an inode
- expired, revoked and out of order manifests
- UUIDs, labels, the option handling and reproducible images
- signed manifests that verify, with and without signed attributes,
  SHA-512, from a pipe and next to OpenPGP signatures, and the wrong
  certificate, a tampered record, an unsigned manifest, OpenPGP
  signatures only and a damaged signature, none of which leaves an image
  behind

And 165 more checks attack the verification: signers that claim a
trusted identity, signed attributes that lie, digests other than SHA-2,
BER and trailing data, records after the signatures, RSA, RSA-PSS and
Ed25519, certificates that aren't fit for signing, floods of signatures
and signers, signatures that name another key, expired and revoked
signed manifests, signed manifests without hashes, files without a
source mkfs.erofs takes, the names of a hard link, a stream that isn't a
manifest, an empty TMPDIR, the reasons for a refusal in the debug
output, and a verified copy that is rewritten between the two reads.

I also built 31 images from two manifests, one of them signed and built
with --uapi16-verify, and mounted them with a 7.4-rc5 kernel. The mounts
show exactly what the manifests say, except that with -E48bit mtimes
lose their nanoseconds. That happens for an image built from a directory
as well, as compact inodes of the 48-bit layout don't store them. Mounts
of images that dev's mkfs.erofs built from a directory and from a
tarball show the xattr bugs of patches 1 and 2. With them the 64 KiB
case comes out right and the other one is refused. And I ran the whole
suite and every attack on the verification with mkfs.erofs under
valgrind, 415 runs of it. valgrind finds nothing in the new code. What
it reports in 23 of the runs is old: the tree of a build that fails
leaks, as it does for --tar, and with -Efragments the packed inode is
compressed with a fragment slot that was never set.

[1]: https://uapi-group.org/specifications/specs/file_manifest/
[2]: https://github.com/systemd/uapi16
[3]: https://asciinema.org/a/1275864

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (10):
      erofs-utils: lib: don't truncate the size in EROFS_INODE_XATTR_ICOUNT()
      erofs-utils: lib: refuse xattrs that i_xattr_icount can't describe
      erofs-utils: build: add optional libuapi16 support
      erofs-utils: lib: keep the result of lseek() in an off_t
      erofs-utils: lib: add a data source that importers open themselves
      erofs-utils: lib: add an importer for UAPI.16 file manifests
      erofs-utils: mkfs: add --uapi16-manifest
      erofs-utils: lib: verify the signatures of UAPI.16 file manifests
      erofs-utils: mkfs: add --uapi16-verify
      erofs-utils: manpage: document --uapi16-manifest and --uapi16-verify

 configure.ac             |   62 ++
 docs/INSTALL.md          |    2 +
 include/erofs/internal.h |    4 +
 include/erofs/xattr.h    |    6 +-
 lib/Makefile.am          |   10 +
 lib/inode.c              |   28 +-
 lib/liberofs_datasrc.h   |   34 +
 lib/liberofs_uapi16.h    |   55 ++
 lib/uapi16.c             | 2392 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/xattr.c              |    9 +
 man/mkfs.erofs.1         |  102 ++
 mkfs/Makefile.am         |   10 +-
 mkfs/main.c              |   93 +-
 13 files changed, 2795 insertions(+), 12 deletions(-)
---
base-commit: 4bb0b90767f36fbc826a786214ba018bc14d35ae
change-id: 20261207-uapi16-manifest-196387d1ca8a


