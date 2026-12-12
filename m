Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F38E4606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 11:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/t64XpF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmkJm5kHJz3c3K;
	Sat, 12 Dec 2026 22:11:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::333"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797073864;
	cv=none; b=PjsDwIMzkev5G2hKiBLXHvtyeuTpWTjbHkYyP42eFhI2peQjD8wHUfcOr2oGYXG3ThOHcXg5hgeGHGs5ORs3zyTRuNISnAUC17714jTovsv9jvVA2a2zS31yvaj27m60oLtWFwR2ckyreAi30nt6Gtc492Gnq/VDyUFcAvFypnkh1hQD1FIAqWJVziubFL7Zjsoz/B8/TYb70e+G0tbUeCn1Tyi7cXx9JSsc7ExJ+0JWXIlWZd5lGM4cxkcKISJtvm1uc+G84EBte+nW9lXgzXdlvC4f789FTElXhoX1d5DLMJXxYuqnHheTJqpNf9Tz8PiGWxcWwKPh8smLUqxRZg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797073864; c=relaxed/relaxed;
	bh=AOh9WHGurDZWaItHi+Kzi1IZPQbbjK8EwJkqOjQStSo=;
	h=From:To:Subject:Date:Message-ID:MIME-Version; b=U5HQ12cuw85mRZFd8FfGRpl2pMHFNh4RdCeFp9eoflrAt4YH3AK5Ec4ht4o5sC1ZPQmfuANNrNukSiK1mT1NMKz2VcAsF6NQrxVN5JjgpPU9lMyInXAR8TkHOsy8OQ1WeeiXonJMDIcIAhXlxBpyPmx+eQCts4q621qCBkPBq5Dew0TfmTLmb1FjnkdrDyAFbzpSKSP5QjvxUXUdpiF+gvoXWzeA7dvtMrlm68UkGzmzP9TYjpRG1ksJNXsn2OmNYCo6qqKoc3T+401/BH8MTOtW/h4sOvyIm9dowGX7elHyh9RAiqYv4ghuogaVozm8D3wtKmAHB5WMFpQxjOihhg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/t64XpF; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V/t64XpF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com [IPv6:2a00:1450:4864:20::333])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmkJk3WSKz30WF
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 22:11:02 +1100 (AEDT)
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc3216e517so2807245e9.0
        for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 03:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073859; x=1797678659; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AOh9WHGurDZWaItHi+Kzi1IZPQbbjK8EwJkqOjQStSo=;
        b=V/t64XpFUQQkRBJRlGjZ5esGXKkwHbwPuf6C7x3uZ9C7n25pwc1gxlvvaHtkQQ6xvW
         LsRDDKdkW0YiM2neM3VXLGPBWLrD8qF2qp2pqnfZOeYG/NMHR1kvjWmVF12LmRkI76jP
         5CMS2XSwrfwGbMgwaEhK3sf+vLoIZXZL76h4HzjOhS0qjGxgd45v1Akr2FEaNOEyrrw5
         vfaEnGe28NZ1iksouq2HKVjiIfXbK422Uav8XhOTr1FekiJ4eyeSGM8dFREq664rwIb7
         OcOnf5LNo9plDTfpkJ6CacKlxdZ3QoVHSPtDaqA5qR4te++7EHYBz0kHQjnd3ZNe9sf/
         C+zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073859; x=1797678659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AOh9WHGurDZWaItHi+Kzi1IZPQbbjK8EwJkqOjQStSo=;
        b=g9D9fCWaEUspHYO3TpaFUoPuYyaMIhLs2VHJUHqgDlsorekRZZoaYNz2M0Rcp7IMev
         /rict3fi3S6Z0AvfapHq3i3nCildao/PMsHseZKHmt0GlRvKFiYuJ18rOF8BoQFXa0+e
         xx5vYUjIVblDKn6fzh3adRG3ob0kVk2eHUkiONdadD+3Jikad5/ZGNS1YGH9DtLJ+lNS
         3oj1hNwbsvf+snxPj2aBPUe8cufb7+4dNXZJ7NMU89Y2mpKOgENCAm+bjqrKwpdGDpcA
         opQ7dtOF507yboB2urCLd3aX51ZewdgSnoGvX4uusiMTMUbW9MG+o4vhUvepCEiQvmQ2
         OPmQ==
X-Forwarded-Encrypted: i=1; AL+hErH3gcobsmh6i4mLMC2XZa5DleY1jHgfIsSqxVy8DmKt5wSbRc68oZZAyNwkikbb57sSBnxBxKgSqYAFsQ==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/jYFkonOK/YGQZXWcEgy00N0Sp9pEWUplNJHcYDIMyMh9v6rx4
	OV9wYprPtY7r1UcRiaxktrU23j2i3aHVclzxgDNoTC7Xs8T9zf7KPP15hT6UXSOm
X-Gm-Gg: AZFdTZctdO7eYJPUc9JK0T6xYE/OLqPsqtWybsdEdQ76u0W8jcoChAVwUYGqYVIQuwn
	OQBuZvJdHjlhmmv3Y6nUNcQGSWwDzolL/O4eoDbOjpysHfDT7RVtWylZynD5Qzd4BYhDWOI9QD8
	T2ZWsX1/A8o3T6YP4n0iqWzF1P+0z/e6Pog+vCYu9R5uO3NnAyfhmWXPdw5JCyHI64Ewj2x7KVC
	L/oC3IQ7JbbeducUez++dkEKP785dhPKDSElp4vGBPAYArfQJwrerSvK1SXplkQo1Mdqo5dErSO
	6fUgW+IDGM61+/+LS3cimgKb5KWyFoaAE5ohF8NDm/DUT1cpC9VptAd0w37OCUhqOFU/9U6V0A2
	VSnlLqE29iODvHL5uJrujv5iiuaLAjOXiRKJ4ZFDAL27SkeB8XN2YC0NNQzUbkxz61UeAuXJiyD
	w/c9z5J+HeTlWTWyY9R1CzbcphYyKKvBoNC68l04pFlUbhl6LkyMmjljQu0kKJcn7PuW+QYAeR2
	qXQEsbRDG95GO+MqEVWO0eScDUzbea3O/lT0XPaoGmCv3a6xtaXsGLRG67gQwhemlqmMjqe46+b
	ONSLDYgKKGOu2lDEn2MDFOPRppVJ6d/ifxWPabSw+By1N7NXIPFXqmO0NTALj2sbURS9UfqhSjl
	Giujhr7MWDqU=
X-Received: by 2002:a05:600c:858f:b0:4bc:1ab0:3d4f with SMTP id 5b1f17b1804b1-4bc3196fe03mr39784385e9.11.1797073858478;
        Sat, 12 Dec 2026 03:10:58 -0800 (PST)
Received: from build-server.colo.zededa.net ([80.81.249.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9545sm11061025f8f.6.2026.12.12.03.10.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:10:57 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH v2 00/10] erofs-utils: lib: tar: parser and input reading fixes
Date: Sat, 12 Dec 2026 11:10:46 +0000
Message-ID: <20261212111056.2192924-1-mike.malyshev@gmail.com>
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

These fix how mkfs.erofs reads tars: a skip past the end of the input
passed for success (1), sized header-only entries misaligned the parser
(2), whiteouts kept their data (3), a tar cut inside a header or a pax
header was imported up to the cut (4, 5), a read error ended a
headerball import as a success (6), plain, xz and gzip tars from a
held-open pipe waited for the writer (7, 8, 10), --unxz failed on almost
any .tar.xz (8), the end of an xz stream went unchecked (9), and
--ungzip failed on a tar without end-of-archive blocks (10).  All are on
dev (5f61b0f); the patches apply to it in order, and each builds.

Changes since v1
----------------

v1: https://lore.kernel.org/all/20261204083207.1068016-1-mike.malyshev@gmail.com/

Gao Xiang forwarded a review of v1's 3/5: v1 decoded until its 32 KiB
buffer was full, so mkfs.erofs waited on a held-open pipe for input it
did not need.  Thanks.  It also showed that the code v1's xz fix was
modelled on is broken the same way: dev reads a plain tar with
erofs_io_read() and --ungzip with gzread(), both fill the whole buffer,
and both wait on such a pipe too.  So v2 reads all three as a buffered
reader refills: at least what is asked for, at most what the buffer
holds.  For gzip that took a rework: gzread() cannot be asked for less,
so 10 decodes with inflate() itself.

  1 lskip() return value          v1's 1, with a reproducer
  2 typeflags 1-6                 v1's 2
  3 aufs whiteouts                v1's 5
  4 tar header cut short          new
  5 pax header cut short          new
  6 headerball read errors        new
  7 plain tar, held-open pipe     new: erofs_io_read_atleast()
  8 xz short reads                v1's 3, with the suggested loop
  9 end of the xz stream          new, split out of 8
 10 gzip                          v1's 4, now with inflate()

8 grew from v1's 41 added lines to 137: one xz stream at a time, one
format per input, and liblzma's errors reported.  gzread() fills its
own 8 KiB input buffer before it returns, and takes anything after a
member but another member for the end of the input; 10 does neither.

The end of the archive
----------------------

Reading only what the parser asks for skips the checks after the data
(gzip's CRC and length, xz's block check and index): a draft of v2
without 10's final step built a wrong image with exit 0 in 48 of 243
runs that read a damaged .tar.gz in short pieces.  So at the end of the
archive, 9 and 10 decode the rest of its member or stream, and read
nothing after it.

That relaxes one thing: data after that member or stream is never read.
dev rejected a .tar.xz followed by other data, and a .tar.gz followed by
a damaged member, if its read-ahead got that far; both are now imported.
xz --single-stream reads such input the same way; xz -d, gzip -d, GNU
tar and bsdtar reject both.  The only stricter rule that does not depend
on timing is to read to the end of the input, which brings the wait
back; I can add it, always or for files only.

The other changes in behaviour are stricter; each patch's message
names its own (4, 5, 6, 9 and 10).
--gzinfo is left as it is and still waits on a held-open pipe; I plan
follow-up patches for it and for dump-file write errors.

Testing
-------

On x86-64 with gcc 13, against dev and an unsent draft of v2:

 - Every patch builds with and without multi-threading, zlib and
   liblzma, with no warning.
 - Images are byte-identical to dev's for 38 inputs and 38 option sets,
   apart from 2's five tars and two inputs that fail on both.  Of 80
   --ungzip and --unxz inputs, read from a file, a pipe and in short
   reads, the 22 that fail on dev now build, the 18 broken ones still
   fail, and the other 40 images are identical.  Import times from a
   file are within run-to-run noise of dev's (of the draft's for xz,
   which dev cannot read).
 - From pipes kept open after their last byte, mkfs.erofs exits within
   0.05 s of it; dev waited in 16 of 24 inputs.
 - Bytes inverted in one- and two-member .tar.gz and .tar.xz (1721
   runs), and truncated tars (4312 runs), from files and in short
   reads, partly under ASan and UBSan: no wrong image, and no sanitizer
   report but one that dev has too, in erofs_setxattr().
 - Each new check fails on dev, or on the tip with its fix taken out,
   and passes at every commit from its fix on.

How this was made
-----------------

This series was developed with Claude Code (Anthropic, Claude Opus 5.5),
as v1 was: it found the bugs, wrote the patches, their messages and the
tests, ran them, and reviewed the v2 drafts.  I have reviewed the
patches and the test results.

Thanks,
Mikhail

Mikhail Malyshev (10):
  erofs-utils: lib: tar: return 0 or -errno from erofs_iostream_lskip()
  erofs-utils: lib: tar: treat typeflags 1-6 as header-only
  erofs-utils: lib: tar: skip the data of aufs whiteouts
  erofs-utils: lib: tar: fail on a tar header cut by the end of the
    input
  erofs-utils: lib: tar: fail on a pax header cut by the end of the
    input
  erofs-utils: lib: tar: fail on a header read error in headerball mode
  erofs-utils: lib: tar: do not wait for unneeded input of a plain tar
  erofs-utils: lib: tar: fix xz decoding of short reads
  erofs-utils: lib: tar: verify the xz stream that an archive ends in
  erofs-utils: lib: tar: decode gzip input with inflate()

 include/erofs/io.h  |   2 +
 include/erofs/tar.h |   6 +
 lib/io.c            |  57 ++++--
 lib/tar.c           | 482 +++++++++++++++++++++++++++++++++++++-------
 4 files changed, 461 insertions(+), 86 deletions(-)


base-commit: 5f61b0fd301c7e7cf7db11b9ddf800a4b1810565
-- 
2.43.0


