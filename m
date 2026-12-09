Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B71AF606A338
	for <linux-erofs@archiver.kernel.org>; Wed,  9 Dec 2026 21:01:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWDkBY/O
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7Yh1LzKz2xmV;
	Thu, 10 Dec 2026 08:01:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796850104;
	cv=none; b=oOalFr/bQouUOcMtramW9wI2BZcCR03DrwXQF6FOYpwxATnNdcHrUL/VOSJyHiGXqKtg7rRkhGq55gBXtLbOhyqqfr0y+42JJ4F7jhX5wstSRog1kDRYEHKoZYwNRdiJJZdFrdJjCcMwqnwObDqKM0Vp4b3vado7ymU8iTcvplCzypyVbiJXmNHbCxKiKnGNPMku9M9t4A7DFl1o7pT0kKSr5Uv5tx6cC80koRVWNlC4M+zG+3QxIuB87aTygRRlvmtc3Wh5ndOY1VqjSFk9QjidqWfvTisbHxwUB/BrxVr1X9jThHGQphAi2BwZGj0Tr3Y5vr8a4/A0AM6nwhlw8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796850104; c=relaxed/relaxed;
	bh=NkKG+PuyjYjljOPisucXC3xHTg5FQ0Ll3Bpsn/UPP6U=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:To:Cc; b=ayK3RO3EOH+u+A5lvZBp3RbVUgSX8L9J3PTX7HlsQRL196abCf4XgKxOa/ak/c+Jwx8m9tXFOYFPPkrpHwd2iQ/3rE+8I08erixlQrmGGYChayfAkKxjsHZLgI0IFnPY3omY6B6ZXMZWd5stc3H7/snjHxcSYSP59NaqUgei1SRnrLegcfPF4Vjikte+gpiavJaOxxA/vx7skFFDqCIySAyayCiQf5nDLJKmNjsTivojoRstUW8YoVb4uHkPbDRJxu9eSzevhznf7UL2vLmB4I6lcCaqqSD9CGmuGcra8sl0JI9qe7hYy8lFa/pmKkEeR09IsDopwlMotfMFIl6Fyw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWDkBY/O; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SWDkBY/O;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7Yf3dLwz2xS2
	for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:01:42 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 63F7440B39;
	Wed,  9 Dec 2026 21:01:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C711C1F00A04;
	Wed,  9 Dec 2026 21:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850099;
	bh=NkKG+PuyjYjljOPisucXC3xHTg5FQ0Ll3Bpsn/UPP6U=;
	h=From:Subject:Date:To:Cc;
	b=SWDkBY/OlvavkBHTlgSLenmthYNjDBhyDpFizt976U5su/9ZNVfqRZeek5j3F19Gk
	 MDIiPralosNXgpMLoZ+5e2JAb8QJk+C6j/Ucj/+oPiELSInjZLcwPHfsyg4C5cRGoP
	 xBR+dCBBBSrvXB2vMaAo2gCdnI2mtzduDbDMTYopELaMzNDGoZdo7g+SstZjRXkU+w
	 zKqa14RFI8Fz+3e4Zve3ACppyz+MuIFzHcwmOgjBnBhxK6MAunxb/U8EkUmVnQNiCe
	 uTK0bXLyMvVVpFYiCp1qIFwaSwEhCvWU4c4B7PqXIlST9USlQQQyvvlfvpXisOb0Zd
	 U+omlrrjn3h9g==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH v2 00/10] erofs-utils: build images from UAPI.16 file
 manifests
Date: Wed, 09 Dec 2026 22:01:09 +0100
Message-Id: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOQRKCMAxFr8J0bbUtTkFX3sNhUUqAqLRMCh0dh
 rtLce3y/STvZ2EBCCGwa7YwgogBvdtAHTJme+M64NhszJRQWipR8NmMKDUfjMMWwsTlRedl0Uh
 rSsO2q5GgxfduvFc/DnP9ADslTdqoTQBek3G2T5En7NCdGohp2GOYPH32f6JMkv/VUXLBi1y3G
 kqhhD7fnkAOXkdPHavWdf0CJSdl9d4AAAA=
X-Change-ID: 20261207-uapi16-manifest-196387d1ca8a
To: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>
Cc: Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>, 
 Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>, 
 Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>, 
 Lennart Poettering <lennart@poettering.net>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chengyu Zhu <hudson@cyzhu.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=12985; i=brauner@kernel.org;
 h=from:subject:message-id; bh=dY5BoyZECbHbqtBs1s80ZRUMHaqhcSJhv7Rog4FOSgk=;
 b=kA0DAAoBjrBW1T7ssS0ByyZiAGsZwZyjyZx6tBD+fUGJ6HQMvORNxu/4jhMXGZ1ZXV/Mtpws1
 okCMwQAAQoAHRYhBO27a3LjkS29V1IRMI6wVtU+7LEtBQJrGcGcAAoJEI6wVtU+7LEtPgYP/Rjp
 yyQQR6cVh0cVOP9TqeyDy02ou9giPdzvdZtRcASY/Zas/AQgzRL1Zoy9Z4YdQD/iinsUv4R8Tq2
 WxPBsCLHXKyieBB3e72gs8XRIMEOyNoGkU91U7PvxitotplOobdf4FmVFfhWZCeyomCCfuxwpYc
 t7Rw77HRySXTo9Ba1VVEkb5+cOMCiCcoADreCw1W/rUkJ4EIyE831UDugmaASzv7D+/mXOqH3Jh
 0FfIpnlTvMNXGqMSpYYNLqY7mFR+DZsJLJt9ZDjjCBMcq/PPCzEWZVtfYBxYNEcbE1eghWw+BzR
 FWcBcs5YG/XAjb8sZFR/bq/M7vacZdJ0hSfb1cQdvXEyCaFQM8YWRyzZUn8iq7TUvqnjrN8i3TW
 knrbOJgbqPOwRy/dIdKiV7bme02oQ3iXg3PFOUTCjnQPgxZQZg7MqT6YfdRKfP5arJOGH2VCC4i
 65RC07uo1dUbwt5a7ZxAyPmEwmP9mWu19Ng1QPGOsXI0rCglOHwO9CRfCYhEIMKfuLFcdrMiS7g
 LBmwZTVy0Hk9A9ToxqrrHyLHGcOGhmdlxa2BzIlDuNHxMxi6IrH8e0TOROWtYjDOITH94IZ+Xl/
 T9RdlSWKfb4a4xLr8LliUYbvM/EezskQ82zkVExv3UCk1IUgIxBo36rQGdB9+nSybna9nC3CrNO
 VjhFe
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I just released uapi16 0.2.0:

https://mastodon.social/@brauner/117758336188008765

The release has the C library and the fsmanifest binary prebuilt for
x86_64 and aarch64 with glibc 2.34 or newer. SHA256SUMS is signed with
my key. You can get it from:

https://github.com/systemd/uapi16/releases/tag/v0.2.0
https://crates.io/crates/uapi16
https://crates.io/crates/fsmanifest

Or, ofc, just built it from source.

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
manifest, so nobody has to be root, or use fakeroot, to put that tree
together first. The data can come from files below a data directory,
from parts of larger files or from the manifest itself. And the data is
checked against the hashes in the manifest while the image is built.
Data that the manifest has no hash for goes in with a warning.

erofs-utils doesn't parse any JSON for this. libuapi16 (cf. [2]) reads
and checks the manifest, and for every file it hands out where the data
can be taken from, together with a plan of what to read and what to
check. mkfs.erofs opens and hashes the data itself, below the data
directory only and without following symbolic links.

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
- verifies pkcs7 signatures of manifests with OpenSSL, as a verifier
  for the reader of libuapi16
- adds --uapi16-verify=FILE, with which mkfs.erofs only builds from a
  manifest signed with the key of a certificate in FILE
- documents both in the manpage

    mkfs.erofs --uapi16-manifest=tree.Uapi16Manifest \
               [--uapi16-verify=certs.pem] tree.erofs DATADIR

There's a short recording of building an image from a signed manifest,
and of mkfs.erofs refusing one with a changed mode, at [3].

Patches 1 and 2 fix bugs that a directory or a tarball hits today, and
that a manifest makes easy to hit. They stand on their own and can go in
ahead of the rest.

The series needs libuapi16 0.2.0 (cf. [5]).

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

mkfs.erofs has libuapi16 judge the validity windows and revocations of
the manifest and its files at the current time, whatever -T or
SOURCE_DATE_EPOCH say. That means an expired or revoked manifest or file
fails the build, and a manifest past its window can't be built again.

With --uapi16-verify=FILE mkfs.erofs only builds from a manifest with a
pkcs7 signature made with the key of one of the certificates in FILE. It
verifies that before it opens the image, so when a manifest doesn't
verify no image is left behind. The verification also judges the
validity windows and revocations of the manifest and its files, so an
expired or revoked signed manifest is refused before the image is opened
as well. The manifest is copied to TMPDIR while it's verified, and the
build then reads that copy, also when the manifest came through a pipe,
and refuses it if it changed in between. The signed part streams through
SHA-256, SHA-384 and SHA-512 digests and is never kept in mkfs.erofs'
memory, only in the copy in TMPDIR, which needs room for all of it.
Other digests don't verify. The signature covers the manifest and with
it the hashes of the data, so with the option a regular file whose data
no hash covers fails the build. The certificates are trusted as they
are, without chains, expiry or revocation, which is how systemd trusts
the certificates of UAPI.16 manifests. Without the option mkfs.erofs
doesn't verify signatures at all.

PKCS#7 is done with the CMS of OpenSSL, which erofs-utils links
optionally already. OpenPGP would need yet another library, and systemd
only verifies the PKCS#7 signatures of UAPI.16 manifests as well. With
--uapi16-verify a manifest that only has OpenPGP signatures is refused.
mkfs.erofs judges each pkcs7 signature in a verifier that libuapi16's
reader calls, and the reader only gets to the end of the manifest once
one of them verified. A signature has to be a detached CMS over data in
DER. One whose key field isn't the SHA-256 of one of the certificates is
passed over, a signature with more than 8 signers isn't tried, and
libuapi16 takes no more than 16 signature objects, so a manifest can
only ask for a bounded number of signature checks. The option only
exists with both libuapi16 and OpenSSL 3.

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
  with SHA-512, from a pipe and next to OpenPGP signatures
- the wrong certificate, a tampered record, an unsigned manifest,
  OpenPGP signatures only and a damaged signature, none of which leaves
  an image behind

And 186 more checks attack the verification: signers that claim a
trusted identity, signed attributes that lie, digests other than SHA-2,
BER and trailing data, records after the signatures, RSA, RSA-PSS and
Ed25519, certificates that aren't fit for signing, floods of signatures
and signers, signatures that name another key, forged signatures,
expired and revoked signed manifests, signed manifests without hashes,
files without a source mkfs.erofs takes, the names of a hard link, a
stream that isn't a manifest, an empty TMPDIR, names, owners, labels and
xattr names with control characters or a MiB long, the reasons for a
refusal in the debug output, and a verified copy that is rewritten
between the two reads. The suite and the attacks pass with OpenSSL
3.0.22, 3.4.8, 3.5.0 and 3.6.5. Before 3.5 libcrypto can't read ML-DSA
and SLH-DSA keys and its CMS doesn't verify Ed25519, so those are
refused there.

I also built 31 images from two manifests, one of them signed and built
with --uapi16-verify, and mounted them with a 7.4-rc5 kernel. The mounts
show exactly what the manifests say, except that with -E48bit mtimes
lose their nanoseconds. That happens for an image built from a directory
as well, as compact inodes of the 48-bit layout don't store them. Mounts
of images that dev's mkfs.erofs built from a directory and from a
tarball show the xattr bugs of patches 1 and 2. With them the 64 KiB
case comes out right and the other one is refused. And I ran the whole
suite and every attack on the verification with mkfs.erofs under
valgrind, 446 runs of it. valgrind finds nothing in the new code. What
it reports in 24 of the runs is old: the tree of a build that fails
leaks, as it does for --tar, and with -Efragments the packed inode is
compressed with a fragment slot that was never set.

[1]: https://uapi-group.org/specifications/specs/file_manifest/
[2]: https://github.com/systemd/uapi16
[3]: https://asciinema.org/a/1275864
[4]: https://github.com/systemd/uapi16/pull/54
[5]: https://github.com/systemd/uapi16/releases/tag/v0.2.0

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Changes in v2:
- Port the verification to the verifier API of libuapi16's reader
  (cf. [4]). It gets the signed part and judges each pkcs7 signature,
  and the reader only gets to the end of the manifest once one
  verified. So mkfs.erofs doesn't count the signatures itself anymore.
  v1 tried the first 16 pkcs7 signatures that named no other key. Now
  libuapi16 refuses a manifest with more than 16 signature objects of
  any mechanism, also without --uapi16-verify.
- Hand the signed part to the hash of the UUID with
  uapi16_reader_set_signed_part_fn(), which came with [4]. A libuapi16
  0.2.0 from before [4] lacks it, so configure takes such a library as
  not found, and fails with --with-uapi16.
- Pin the digest of a pkcs7 signature to the type of its key. CMS
  doesn't sign the digestAlgorithm, so v1 took e.g. an ML-DSA-87
  signature over SHA-256. --uapi16-verify needs OpenSSL 3 now.
- Say that a certificate has a key that libcrypto can't read where it
  has one, instead of calling the key weak. Before OpenSSL 3.5 that's
  every ML-DSA and SLH-DSA certificate.
- Escape the control characters in what the messages quote of a
  manifest, as libuapi16 does in its own, and cut such a string at 256
  bytes. A name can hold the control characters of C1.
- Say in the man page which digest each type of key takes, and pass
  -md in the openssl cms example. Don't count SLH-DSA with SHAKE among
  the keys whose certificates are taken, as OpenSSL before 3.5 can't
  read them.
- Patch 2 is unchanged. Gao suggested keeping larger xattrs as shared
  xattrs instead, which can come as a follow-up.
- Link to v1: https://patch.msgid.link/20261207-uapi16-manifest-v1-0-736f6e802064@kernel.org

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

 configure.ac             |   67 ++
 docs/INSTALL.md          |    2 +
 include/erofs/internal.h |    4 +
 include/erofs/xattr.h    |    6 +-
 lib/Makefile.am          |   10 +
 lib/inode.c              |   28 +-
 lib/liberofs_datasrc.h   |   34 +
 lib/liberofs_uapi16.h    |   55 +
 lib/uapi16.c             | 2585 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/xattr.c              |    9 +
 man/mkfs.erofs.1         |  105 ++
 mkfs/Makefile.am         |   10 +-
 mkfs/main.c              |   93 +-
 13 files changed, 2996 insertions(+), 12 deletions(-)
---
base-commit: 4bb0b90767f36fbc826a786214ba018bc14d35ae
change-id: 20261207-uapi16-manifest-196387d1ca8a


