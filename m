Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFD9606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKNyBZ+6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9C49pRz2yLY;
	Fri, 04 Dec 2026 19:32:15 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::435"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373135;
	cv=none; b=kJ4wWUp/rNMXMGo7psrrKFCHhfCg2L0Umzii67Nuxx4PGOb2mk+o9sTKV+uteuADbBmXA2QSj+kdB9gYIC/adZO0et9oeWhkBjyj0RWCv6HuXtzeUYUCc1IZAaAILzwT1WW5A4BHq2A+ZzcA/I7CXsQEmTQ/S3zxRLVwTVbX5dXeaVOj4uELx2aI3X3O6SgY9hVh7smkUoRnV6Gz/N/LI/P4GVOlFHW6ewt2hvAsUIXPcrXF3e93CidDyNOoodc9TZwa9vtrG5eGdabQAMR04Dgg/kmPiz4y2uWayHGwHp9CIFMEQ4dJI/8y7i6fCEnTeuH0/LWIZmIsph26GHPVOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373135; c=relaxed/relaxed;
	bh=rph+3gsWEVMjJjYD3uhFq/WNPiQW/Yz35j3zd9HwLiU=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=kNMUIAAeu7f4Ezh5V4FI9mC/uF2CWrKOeRS1RcL1TB4CVubHx2GNT5FONqq2UL1UuLQWA2nf6xQMlk1K69AXjxbjLQSWM46GEFoThdgJ9GGMClF2PNpPKvz4VMMaTGyCyBZbZ+TP56YGNFyTl+w7x4ivopksfUDivAGXJWhVtuA2Bze/EISEl6s3WTpw0zUX511cMXskIpCFHIlJbGQBrep49fSydg0IBEAbRw56Ci/bcMhHqI+NhQPQMQNfqVjARAl7+TylKY5vDrED0yGhwCRaZJQ03MtMTQxqVSODCEOkPsmTWBaSqGrsYEGwU9Tkdv/42AyItsu0rXpNbrst9w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKNyBZ+6; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vKNyBZ+6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com [IPv6:2a00:1450:4864:20::435])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9B00hjz2xLF
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:12 +1100 (AEDT)
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4a358881793so251579f8f.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373130; x=1796977930; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rph+3gsWEVMjJjYD3uhFq/WNPiQW/Yz35j3zd9HwLiU=;
        b=vKNyBZ+61UKKDd39T2KH8WDRxn6qCHePvCN+Wm4Bx8KRX1Qb309YtdypPZ1S4WUhe1
         3Gw5I1EbYo7FOa1adtAKRbwwBuxoD3Z0cVd9keriB8Y0JjThUpaWn6Fp3ZU4pNVc9ubr
         aQvMVcv4wzTsH4mQm7HVPueXILBEIatkUvj+Zfsz5tzmfaj2vr4Mfg+k5U+8UVNv/s/E
         YqJmluBya5HVr+z4WoCwdTQLq7p/Z3RjcmS7mxhPfWerEfi88HtX02b2jKFbluqmzbBn
         mLO4M/X0ZZRBC0+RmPzb/bPDnGLV8QOWxGlVPNTm/s5xHtl78pc3ZEq1ky7hiusF68u5
         6/RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373130; x=1796977930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rph+3gsWEVMjJjYD3uhFq/WNPiQW/Yz35j3zd9HwLiU=;
        b=sSO0G18CzWGFVhG7Ne7/60YyHMCchFwQxqt60/JNEcN5scSFy6Ng6dJQ3+PBYuUEbu
         vR6Qnf1FNk+PDogk6AteiZREdnYGIOzweb/LrFfWEBv+uptSa9xTBuFBOA4dJMxHNg9K
         aeN1OQm6fvND9hS+ALQxYDL4KxV9VXqMv9cGt2fBc8SIttuAUPXVk3X+N/SAF6aqqyf3
         yEXyq8UaAH4JFeo6On+8CJU9Hq+eXp6HSc2YcZusHFtH+o6Jw9rq5mlbxikhhrvC32th
         tLTZyQ77CFAa0uNX8GqJetjzYR+LhWa+QMlVihnw417Lng5ZUCUErOArtxOE4QZJbsx1
         cWjA==
X-Forwarded-Encrypted: i=1; AL+hErEK8l1FjVQoz1vPcmBE8+7J8n9J1/Xq/zpaPaptYCX9wX3V8hrZyDN4LdyJy/MA0cppE9PWmdPJwf/QkA==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/0AeeVoidBRSiGZVfqoc0MFwUZaiHDzpebn8I72k+N6y2GO4as
	9cUDR7z5tQgZ4fMI3ZlIgkrWatG9OEea2ZHGbHmhiGoDOaqtPDY/5h4ZLaBbXA==
X-Gm-Gg: AZFdTZeuBOa+o7/rf19oLkZ7cgjQXMIRacjwUn4s5ucvbcbWHXYm9PBDhHXAdXl7O/w
	7beFcttyNvSHOJq5Sq+0d2NpXQHuKjPQ0p9sIzX5UgnGvBB/T8A24qILOxboZsXb+KvDIw1hxQA
	h4CWPfM5DvKEIDSp8OCP0oq+4loPcR9xiKrIS7bthfNieJTjt8YbdN4CI/oBdb91F7HZvgHBk4l
	qHa6Igg9JliY1xt+47S03QsjFLfX1PBnj1nn0Tmtfb0CHzs76TUUofL2Uua9q2wJWr/QCB6U6dv
	GyB+QXqBFwS0KEuKAEhmMgQiJHJAVHgNwyo8MhcDj8G53YsSDo05lMEYRewE7bxnt/hw4wKiNpL
	sglAZPOf5k8bhaiSr99mIGzC/nmTK2lrmGVeRm3xnVgMspK9O1vpUexqLrC6inaOfYu1P3NnUFC
	mHBkT5y/SL8X2oKL+lZKBVhlYisgNOp6UicKKfAkSUsRyliKPP6s9dwBZ3gzV9DMP2NqGZsTCG+
	I+WjgwzKLoCFiG7K6IzQq/dQR+tTWg/VIMhgvplCk6tC6yYW0khn/GfRikXxfy4wGsgFI2Or+kO
	KSqt69qhoPV27PKQBtsqm7zc3gjsePad/na1McSSWWOO82SwQ2f6ewlOHYstQ21Vy5nNZw==
X-Received: by 2002:a05:6000:2990:20b0:4a5:2e5b:51c2 with SMTP id ffacd0b85a97d-4d1ea3be91dmr1648758f8f.29.1796373129359;
        Fri, 04 Dec 2026 00:32:09 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm3815195f8f.43.2026.12.04.00.32.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:08 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 0/5] erofs-utils: lib: tar: skip, xz, gzip, whiteout fixes
Date: Fri,  4 Dec 2026 08:32:02 +0000
Message-ID: <20261204083207.1068016-1-mike.malyshev@gmail.com>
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

These fix how mkfs.erofs reads some valid tars: entries whose size
field POSIX says to ignore, xz streams that arrive in short reads, gzip
streams of tars without end-of-archive blocks, and aufs whiteouts that
carry data.  All five bugs are on dev (5f61b0f); the patches apply to it
in order and only touch lib/tar.c; each builds in order, 5 uses the
helper that 2 adds, and 2 relies on 1's return convention.

 1. lib: tar: return 0 or -errno from erofs_iostream_lskip()
    A skip that ran past the end of the input could pass for success,
    and an unrecognized entry cut in its data was imported with only the
    warning that a tar without end-of-archive blocks gets.
 2. lib: tar: treat typeflags 1-6 as header-only
    A symlink, hard link or directory with a non-zero size field
    misaligned the parser (exit 0 without the rest of the tar, or wrong
    data in --tar=i); a device or FIFO swallowed the next header.
 3. lib: tar: fix xz decoding of short reads
    --unxz failed with "Input/output error" on almost any .tar.xz.
 4. lib: tar: accept the end of a gzip stream
    --ungzip failed on a tar without end-of-archive blocks.
 5. lib: tar: skip the data of aufs whiteouts
    A whiteout with data was stored as a character device with data.

Reproducers
-----------

Patches 2 to 5 have a reproducer in their messages, shell commands and,
where GNU tar cannot write the entry, a few lines of Python's tarfile.
Patch 1 needs a tar cut in the data of an entry of an unrecognized
typeflag (with a size that is a multiple of 512), or, in index mode, a
file whose size field claims exactly 4 GiB more than the tar holds.
None of them needs fault injection or a sanitizer.

Testing
-------

On x86-64 with gcc 13, against dev (5f61b0f):

 - Every patch builds with and without multi-threading, with no
   warning.
 - 31 of 38 inputs (synthetic tars of edge cases, a 2 GiB stream,
   directories, rebuilds, every layer of four small container images)
   give byte-identical images to dev's with -zlz4hc, and so do all of a
   matrix of 38 sources and options (tar, --tar=i, directory;
   fragments, dedupe, --workers=0, chunks, -Eall-fragments, 48bit,
   --sort=none, ...).  The five inputs that differ are patch 2's tars
   with header-only entries: dev rejects three and misreads two, and
   their images now agree with GNU tar's reading of them, and in
   --tar=i with its extraction.  Two fail on dev and with the series
   alike: a directory entry that carries data blocks, and a truncated
   tar.
 - --ungzip and --unxz, from a file, from a pipe, and from a pipe that
   delivers a few bytes at a time: 42 inputs; the 13 that fail on dev
   now give the image of the uncompressed tar, and damaged streams
   still fail.
 - Prefixes of the tars of patches 1 and 2, cut at each 512-byte
   boundary and 100 bytes past it, from a file and from a pipe (660
   runs under AddressSanitizer and UBSan): each run fails cleanly or
   builds an image that fsck.erofs accepts.
 - The check of each patch fails on the tree before it and passes from
   it on.

None of these runs had leak detection on.  The scripts, the synthetic
tars and the sanitizer builds are in a test kit outside this series;
I can post it, or turn the reproducers into tests for
experimental-tests, if that helps.

How this was made
-----------------

This series was developed with Claude Code (Anthropic, Claude Opus
5.5).  The bugs came up while I worked with it on mkfs.erofs's tar
import: it found them with synthetic tars, checked what GNU tar,
libarchive, busybox, Python's tarfile and Go's archive/tar do with the
same entries, and wrote the patches, their messages and the test
scripts, and ran the tests above.  I have reviewed the patches and the
test results.

Thanks,
Mikhail

Mikhail Malyshev (5):
  erofs-utils: lib: tar: return 0 or -errno from erofs_iostream_lskip()
  erofs-utils: lib: tar: treat typeflags 1-6 as header-only
  erofs-utils: lib: tar: fix xz decoding of short reads
  erofs-utils: lib: tar: accept the end of a gzip stream
  erofs-utils: lib: tar: skip the data of aufs whiteouts

 lib/tar.c | 137 ++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 103 insertions(+), 34 deletions(-)


base-commit: 5f61b0fd301c7e7cf7db11b9ddf800a4b1810565
-- 
2.43.0


