Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C2C606A32C
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XNCCLWfw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9N3R6Jz2yQl;
	Fri, 04 Dec 2026 19:32:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373144;
	cv=none; b=XlhE++N8jBNz8EjQe8HxQ+BCcxZPEXlY9lFF2sEHLulbPZGzPf81uGbZ/IhgxSdc2Ne2pTsmYkKvoaA3ehA53YrbCUQXC2PzPS4mEajajfv9ytMaxCGnGuQ20G2WuBas/HpWu8FV94ids3fyNrTXRsVNxvAFEKu74bcnNx87pOOiNKlANxdAap49tAfDXnSVqb4e3UHoMrP7UdQPPhtBQBaOCOt5wRXbbHHUjvfRFULbVUuU9uvR++Xm9rrjNgxaJSEU4B8Xsfnq5R15jn2tST9kOVLp6ezHJ+VuDluJ6Q3JtBlZncnLnSZWYiQ42m7BBTiqO+qj6i/UAZi1Om10Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373144; c=relaxed/relaxed;
	bh=9wls3yTdvM+aBkP+94woT7sMRWZqik9hmQnaBDXeOlA=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=NUb8aTCxumCZX90yTZYhOpLMYGbywyzYu+MwfKc8YMpfef4cPFtuH61J/rIX1EY+wlp5hk8Hb6BsBjmJwYHPFPqOP7TeyTLVn3YmCvD1M2hwxNZIOF6kp8g1wPza+8XnMTbHUkNDQAxOTFKQHXWJcRc93n3qRvK1QYfzt57HqLNR8CkbkRMFtv6S8x+JbKj18X7poZwLMiAku6Gto2ByQ/Y9iqPJBllYukGPROCRR8OGa848o7bhpStKnU1591xuZfY/ZXZuKDLoTn/wusGD+aJ2J3PVnmM82jPaJ/+Z1y/nPYBEt4KTBFq24YWxFI/kyhfjz8xb019HeU05GrAOqQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XNCCLWfw; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XNCCLWfw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com [IPv6:2a00:1450:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9M1Jpwz2yMn
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:23 +1100 (AEDT)
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so379535f8f.2
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373140; x=1796977940; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9wls3yTdvM+aBkP+94woT7sMRWZqik9hmQnaBDXeOlA=;
        b=XNCCLWfw/4eO0H68VLR3CewLWLncERQ+xftTAHD9gTpuK85z7mOTDa/BgEqrjWZicf
         OnJhcdhzSQweUKGCuzUaJlqYY0rJEEU1jSj64M+JBXI/yFrmbEL+q0UjjlCoy9jR8c9N
         KYhzj3D9IZweFF6gB7hUgoabYSCCr9u2sjdPPmWqxZyQpJ9IW2VN+VBjLHYSys1zNu0f
         +4Rpv4jS8f9zBHpr8edz5ZDK6CgY49okG89oOfcwy+da9rQ/8QKFcISQtssnJZUKYxdE
         +TUlEqXPZg5C8e20wz+KD3pdChjrL1jJkdcLLvjeTip/PHEZmH4hJW2qnOBJ4AaGdnR7
         s6RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373140; x=1796977940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9wls3yTdvM+aBkP+94woT7sMRWZqik9hmQnaBDXeOlA=;
        b=2hQDk0Xrst0m6/TepGZXmpsSDhXaWSfJlBKwUm/NjEjIlirssE5zDTBo/I5xQkEHqF
         7/dnziQViJbcay7opUesGw2mkJmXAqj9O2ZqOssDT4XIbEgmBIHqlns+zxZuwWIiDK3e
         bZcZK8aUNMa1a5ae/5vBCHmkMOlVhTDvRfwf1KRZopBI9DKpdJb2qTRDWdLa6K6CzbKT
         +a6u3TT91RY92G+x3+CV0onJ17hCKRw/OAHvu0kmq/QQDSPYAbuAGcl03gPzRm/hwX+A
         Wj+e0y5MWNQEXjZScIhBKMzuMdto1yehyB+ZhihYj/jXbrSDTAoFF/VIxaPKlPKyOD3q
         Wvhg==
X-Forwarded-Encrypted: i=1; AL+hErHLnvlId5KxaBNANuK5SCq6c4MEjimlHgTQQtK+ioiZ4+FcMph+XHAAFfWWODlUfFZTSFzTEH9mg6Rcqw==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z+8ZHeu25eBxQPOWF2EHYpVfLsEiZJo5Z7gdWwI3ot4PtB2xLqO
	AojHEOgIDBI0cFY72sWwtsFMNQbSGRphG6NwSMQZSEnl66dCEa54/sxYe5c2VA==
X-Gm-Gg: AZFdTZctn53IxfPiOIKM0g0RFNVamXL6yp18Sqqb4D+ygAc8P1mEGkQkePygO4WPh0o
	aeHSd951CupXEbpH/YQWbIR66Jz9zhhkc6yP+pTWt57wAWGsQVtRrvG5LoE1hc5AhpqjoKPVA4z
	e6qNEiydiiH5IbDIeS9sg69oe9LulvOhrWkYzCoog+B9gU6jAfsQUMbKEYd80aPNO6e+W6/+amG
	g5jKUohtUhYhBU7oOFyMlKv/78l3G70eF1B/CLPOBZIYDpjyaldweorRG3CiFz9ycTLxYhUdyUI
	SUncWWScCj0NInhoC9aNcxEW5kdRDUcoeNLb4OIVhaGN5ytRQRjBCONglDzMFmrgdADjcAYHllV
	9jTzHXCJy2QGBsa2kDTdQQ9llpGYYpmvHWAJFtTHCCW3/wwd3dTUGoOJcn/DEJrDvzrK0/O5Ca9
	4K8bdUDPkAVFh14E6yGd/l8hZ8dQ+Hx6yPC/5Rc4556VlRTALuv0RMKX6XzElWtSBCGtAYNrH9B
	zRltkVL7xAz7B9zd7/MCkOMCB/8dRLGKpaW8OFo8qagY6EWB0i8qKdhe7xS5PXrFno8BUkX/bIr
	onstulHpefn7LPQ91cKcJkIVlwz1j21yTYliPHMRdHDh6yrdlOUo3EhDtyqUooZwFSbsaw==
X-Received: by 2002:a05:6000:2893:b0:48e:20ed:d5e7 with SMTP id ffacd0b85a97d-4d1e9b20967mr2603601f8f.34.1796373139887;
        Fri, 04 Dec 2026 00:32:19 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:19 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 00/16] erofs-utils: lib: fix mkfs error paths
Date: Fri,  4 Dec 2026 08:32:02 +0000
Message-ID: <20261204083218.1068082-1-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

These fix what mkfs.erofs does when something fails while it builds an
image: a write that fails (a full disk), an allocation that fails, a
hash that cannot be computed.  On dev (5f61b0f) such a failure can crash
mkfs, hang it, leak, or end in exit 0 with a broken image; and an
invalid --max-extent-bytes aborts it.  Two data races of the
multi-threaded build are fixed as well.  The patches apply to dev in
order and each builds on its own.  Most also stand alone; 4 uses the
helper of 3, 5, 6, 10 and 16 use 4 (10 uses 3 too), 12 needs the work
function that 9 splits out, and 11 builds alone but takes effect only
with 4.

 1. lib: set the lz4 distance only when it grows
    A data race of the compression workers on the superblock info.
 2. lib: let threads format error texts at the same time
    erofs_strerror() formatted into one static buffer for all threads.
 3. lib: free the extents of a file that fails to commit
    Leaks on the commit's error exits; a walk into freed metadata in
    the rebuild loader.
 4. lib: release a non-directory job on every error path
    Leaked sources, compression contexts and jobs; a new helper,
    erofs_abort_compressed_file().
 5. lib: drop the jobs of a dead mkfs worker
    A hang with --workers=0 (or -Eall-fragments) on a full disk.
 6. lib: propagate inode buffer and tail write errors
    Exit 0 with a broken image after a failed write (a symlink's block).
 7. lib: drop the buffer of a failed MT compressed write
    A crash in the teardown after a failed multi-threaded write.
 8. lib: do not drop a data buffer that was never allocated
    A crash when the data buffer of a --workers=0 write cannot be
    allocated.
 9. lib: fix a use-after-free of fragment slots at teardown
    -Efragments: a worker still reads a slot that teardown freed.
10. lib: fix lost errors of multi-segment compressed writes
    Data loss: a file cut short, exit 0; and a leak on that path.
11. lib: reap the queued segments when queueing more fails
    A use-after-free when memory runs out in the middle of a file.
12. lib: let a compression worker without state fail its work
    SIGSEGV when a worker's state cannot be allocated.
13. lib: fail a file whose digest cannot be computed
    --xattr-inode-digest recorded the digest of part of the data.
14. lib: report a failure of the one-shot erofs_sha256()
    Deduplication keyed on a digest that was never computed.
15. lib: fix a crash after a failed write of long xattr prefixes
16. lib: do not free the shared compression context
    An abort in free() on an invalid --max-extent-bytes.

Reproducers
-----------

 - From the command line in its message, every time: 16.
 - A full output filesystem (every write from some point on fails):
   5, with --workers=0; on dev it hung at 31 of the 353 points of a
   run on a small tree.
 - One failed write, from an LD_PRELOAD shim that fails the N-th write
   call of a run, for every N: 6 (exit 0, and fsck.erofs --extract
   cannot create a symlink), 7 and 15 (a crash in the teardown), 9 (4
   of 4811 such runs), 10 (exit 0 with a file cut short in 2491 of 3124
   runs on a 40 MiB file), and the leaks of 3, 4 and 10.
 - A failed allocation, hash or OpenSSL call, injected with gdb: 6 (the
   inline tail), 8, 11, 12, 13 and 14.
 - A sanitizer to see it at all: ThreadSanitizer for 1 and 2,
   AddressSanitizer for 9 and 11, LeakSanitizer for 3, 4 and 10.

Testing
-------

On x86-64 with gcc 13, against dev (5f61b0f):

 - Every patch builds with and without multi-threading, with no
   warning.
 - Without failures, 33 of 38 inputs (synthetic tars, a 2 GiB stream,
   directories, rebuilds, every layer of four small container images)
   give byte-identical images to dev's with -zlz4hc; the other five are
   tars that dev and the series reject alike.  So do all 38
   combinations of sources (tar, --tar=i, directory) and options
   (fragments, dedupe, --workers=0, chunks, -Eall-fragments, 48bit,
   --sort=none, ...).
 - Write faults: write-family call N of a run fails with ENOSPC, for
   every N, under AddressSanitizer and UBSan, in 11 configurations (the
   default, -Efragments, metabox, --workers=0, a small job queue,
   -Eall-fragments, a 40 MiB file as a tar and as a directory,
   --xattr-inode-digest, -b 1024 with a long symlink, and a full disk
   with --workers=0), and read and pread faults: 75,477 runs in all.
   Every run fails cleanly (exit 1-125, no signal, no sanitizer report,
   no hang) or exits 0 with an image that fsck.erofs --extract extracts
   to the fault-free run's tree.  LeakSanitizer failed a run on any
   leak but the inode tree's (which mkfs does not free when it fails)
   in 33,370 of these runs (seven of the configurations again, and the
   pread faults); the others ran with leak detection on but did not
   fail on leaks.
 - Allocation, hash and OpenSSL failures injected with gdb (a worker's
   state, a data buffer, the work of a segment, an inline tail, a hash
   update and end, EVP_Digest()): each run fails cleanly.
 - ThreadSanitizer: no report with -zlz4hc and -zlz4 on 4 workers, nor
   when every compression on 56 workers fails at once.
 - An invalid --max-extent-bytes fails cleanly with --workers=0, with
   -Eall-fragments, with the default workers and without
   multi-threading.
 - The check of each patch fails on the tree before it, or on the
   series with the fix undone, and passes from it on.

The shims, the scripts and the sanitizer builds are in a test kit
outside this series; I can post it, or turn the reproducible cases
into tests for experimental-tests, if that helps.

How this was made
-----------------

This series was developed with Claude Code (Anthropic, Claude Opus
5.5).  The bugs came up while I worked with it on mkfs.erofs's tar
import: it found them by failing each write or read of a run in turn,
by failing single allocations and hashes under a debugger, and by
running mkfs under AddressSanitizer, LeakSanitizer and
ThreadSanitizer; it wrote the patches, their messages and the test
scripts, and ran the tests above.  I have reviewed the patches and the
test results.

Thanks,
Mikhail

Mikhail Malyshev (16):
  erofs-utils: lib: set the lz4 distance only when it grows
  erofs-utils: lib: let threads format error texts at the same time
  erofs-utils: lib: free the extents of a file that fails to commit
  erofs-utils: lib: release a non-directory job on every error path
  erofs-utils: lib: drop the jobs of a dead mkfs worker
  erofs-utils: lib: propagate inode buffer and tail write errors
  erofs-utils: lib: drop the buffer of a failed MT compressed write
  erofs-utils: lib: do not drop a data buffer that was never allocated
  erofs-utils: lib: fix a use-after-free of fragment slots at teardown
  erofs-utils: lib: fix lost errors of multi-segment compressed writes
  erofs-utils: lib: reap the queued segments when queueing more fails
  erofs-utils: lib: let a compression worker without state fail its work
  erofs-utils: lib: fail a file whose digest cannot be computed
  erofs-utils: lib: report a failure of the one-shot erofs_sha256()
  erofs-utils: lib: fix a crash after a failed write of long xattr
    prefixes
  erofs-utils: lib: do not free the shared compression context

 include/erofs/err.h     |  17 +++-
 lib/blobchunk.c         |   7 +-
 lib/compress.c          | 214 ++++++++++++++++++++++++++++------------
 lib/compressor_lz4.c    |   9 +-
 lib/compressor_lz4hc.c  |   9 +-
 lib/dedupe.c            |  11 ++-
 lib/fragments.c         |   2 +
 lib/inode.c             | 208 +++++++++++++++++++++++++-------------
 lib/liberofs_compress.h |   1 +
 lib/liberofs_sha256.h   |   4 +-
 lib/metabox.c           |   8 +-
 lib/sha256.c            |  14 +--
 lib/tar.c               |  17 +++-
 lib/xattr.c             |   4 +-
 14 files changed, 369 insertions(+), 156 deletions(-)


base-commit: 5f61b0fd301c7e7cf7db11b9ddf800a4b1810565
-- 
2.43.0


