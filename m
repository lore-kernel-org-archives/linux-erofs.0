Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53962606A31A
	for <linux-erofs@archiver.kernel.org>; Fri, 11 Dec 2026 03:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yi2CQ8xH
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlwlk6Q1Zz2xcB;
	Fri, 11 Dec 2026 14:58:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::132d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796961490;
	cv=none; b=FroTGLyBV02DELEvmqSv/wsU1elIkA9Zgi9TuC3W2yk/RqAkdSA9H7IYsY8g2LkpU+Gml3KcRewOUu6rRTu4M0McRLoF+7VWXZ0PCWeIgBnPKPfjpZeoYj93l2XqVKCeeQHBWEFmSuB+0x9eWomznTqhPmtPMKN1e+hTeckiZZnIyQWdUQAhOSWPOHtz0fhdzeK4iaWaoZWAV3uJ+rNAupaBjc+ZSyTuHrThWIebYo1KejQHk1cwC6Bpieh49ny6Z1MfxKNHGR3/25Ku6Hfl72MeUfLSy+UuDW1l/jQVw5/QmWHHdNx21/QrFupgZXs0yVb+7FIj3SLiTEi9g7HHFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796961490; c=relaxed/relaxed;
	bh=IUUSkg4lQTO3FHKivuOQknvQdn9UUvQvBg1JFeWPnnI=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=j1KjPNrhhZkxm6BT6bqhUJQovSgWoBp9Sw4UAIdhhKnNuWQPEXXDRzQ5K+p4XEU/xw2+cf7vpCmqr0Z8qq49eQJVGR0Wh9qoH4v1u41cS5E7VlJpWzSAEM1+6fMYRJytNDt2ADvvsCVLjwLw1fdYjWTVYzTk+H+BKMDVAyqfUrX7WfAyGD/U81ZkAm7Jt5qCM+e0TIk0zj2AfhQwx81r7sH87/M/UO9COlUW/nPWlYJd9TxrXM8N1PsAbcDBW7qTIp4P1NiiI/CvR2JPVwTl/TnV0mu+4OuarlmFx41Revzu3fqyc2VHTWS7RrVpMyfhmpDd/yuqFMJ7gewGtwpQiQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yi2CQ8xH; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::132d; helo=mail-dy1-x132d.google.com; envelope-from=seikhimran1010@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yi2CQ8xH;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::132d; helo=mail-dy1-x132d.google.com; envelope-from=seikhimran1010@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x132d.google.com (mail-dy1-x132d.google.com [IPv6:2607:f8b0:4864:20::132d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlwlk23Qcz2xGF
	for <linux-erofs@lists.ozlabs.org>; Fri, 11 Dec 2026 14:58:10 +1100 (AEDT)
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-3282db206d3so921090eec.0
        for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 19:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961488; x=1797566288; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IUUSkg4lQTO3FHKivuOQknvQdn9UUvQvBg1JFeWPnnI=;
        b=yi2CQ8xHtAv9KdF+fwPWWa5tls+OvCWvV965CDI+cA5R0osvj+yThEDUW4QGQ1Fdoh
         4Id8xjo0SZ76a9Te3qbMKy7L5bzH4RgnD23sD3GOSj2uFW14yg6kjEeWGG+iqgdla0NY
         5+G9hdoEbjEBOkrFOi83enNSfA1rNQUZqDAVOJa8yvcQYB+YdLiZQgwtYCiFFb6/zNzJ
         Z4aizKo6HG+tZhrH4AZGdfZ9UdYg3fgP+LGu1T3UwR5GPIZIrSMUbasaOF1mRE9JFOfW
         BrHZfAJU6uRMS5o3kGa5Tc1I/aOB55KhTQnSlEcyaI1OgN3aaqzsSXv2o27NtKfXXCJl
         rPYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961488; x=1797566288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IUUSkg4lQTO3FHKivuOQknvQdn9UUvQvBg1JFeWPnnI=;
        b=mRj40MajvIWk9MFFVqg7lEr7gJkGmZmDI8dgKIajtScHo0iUqodB9HStGuSfxDUIPj
         ep3yBeaSF+nE1BK4gKt5H4igrkTI4J5T9XkjD5pKh+aDnQOHVUs6p6gRkwYnhVLtvmv6
         puxkapbLvGJ9k2BY5m/qNMeY5GXjsp8IFINd0Q6XTpyI0Y2X4zO5m61CcBUbE8D5udj/
         mjExSgfBGAx3X/Y1jRT6tDOPd01gfTcYhSLFp9InJgWIOm1y1vN50DkszKZUrsuX0QuZ
         CWdKLo6do6+sL7dEXm8tJysiq79HEr44RHeEyx0g9eW+CfjPpIm16/7pX/Sc+mto1xQL
         piOQ==
X-Gm-Message-State: AB4q+uHG7u1TWwTrTiQCysV15di7Nr5r7VyfQnRPb92AvI4N1lsYcQt8
	SK0BEzggxe8EHpj9NHIpAKi62PNyWVDrXWFoycTty9swIHv5X3R7QHsnLbQqL73V
X-Gm-Gg: AZFdTZfjbewCDGOLbVdVGgLGtNZ5JXJHjsX6ak5+Wjju81XYb3Rw+Wibahm6ZDsjiOJ
	2ZrsUMWXtMXAlXptu0CPIMBV32rdLxQSOreQFW4sLg9wRH4qx3TQG7L1s/wqdThppswikEzarui
	2fg67wTNftOrlSXwy0ThKhgeAyVohzUxkyIQTkx8xMqE4+fmqxEbZWBhVhIf+25eTLWQX2AoIsW
	Q+F6aiiPMNWCsdLajgM6u6j08DuGOS7GmskqCZh8FCCX2t25Bk/8Aa0VgxwuqxY4rGbNqVhH6k4
	zcKNAv1mYaylIWfajZ0qlXWE2PMNXbuTPQmtR45lk0ISEv+H3jmEEZf5GUT1SQse4NbbEPcfCTS
	R8PEQSTVhDFh8BtSUClrsuhZUfv4HRnDpYKriSnFrBBU5GqBba8CjxIa6D+Q6GO37DttC5or6pv
	jk8FSUgtzZZuQ53umpyYpii1Lk4GxB/akz1FQo6AAuIrL5KtpOhvZP6HpDcASUexOT5ATwhkyEk
	Cv9bOk1wLf12r4mnN9Xv7vCUs+B/I3Zxnl889xLEXa8QvUOf9evdhJ5Z9VXXeBNV2IoD+i/XiNW
	GtFGOPo0i6YmbRsIxXvoTjlv9PR2WJe0vw7JP2artg0KgffYXooYn/X8fysJSjo8SZ1o3oGb6hB
	wL1+3ZJwZ
X-Received: by 2002:a05:7300:220f:b0:369:21a:dcca with SMTP id 5a478bee46e88-389e35bb81dmr1284444eec.10.1796961487849;
        Thu, 10 Dec 2026 19:58:07 -0800 (PST)
Received: from localhost.localdomain ([14.96.171.114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77670b2sm1529779eec.10.2026.12.10.19.58.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 19:58:07 -0800 (PST)
From: Seikh Imran <seikhimran1010@gmail.com>
To: linux-erofs@lists.ozlabs.org
Cc: Seikh Imran <seikhimran1010@gmail.com>
Subject: [PATCH] erofs-utils: lib: zero spare space in metadata blocks
Date: Fri, 11 Dec 2026 09:28:00 +0530
Message-ID: <20261211035800.82780-1-seikhimran1010@gmail.com>
X-Mailer: git-send-email 2.54.0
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The buffer manager writes only actual buffer contents plus the tail of
the last block of each buffer block.  Tail zeroing was skipped whenever
a block still contained deferred buffers, and alignment gaps between
buffers were never written at all, so spare bytes could retain whatever
was already on the target.  This is masked by ftruncate() on regular
files, but block devices don't guarantee zeroes after discard.

Write alignment gaps through dedicated zero-fill buffers so they are
covered by the normal flush path, zero the block tail even when the
block contains deferred buffers, and explicitly zero the padding before
compressed extent metadata.

Link: https://github.com/erofs/erofs-utils/issues/38
Signed-off-by: Seikh Imran <seikhimran1010@gmail.com>
---
 lib/cache.c | 40 +++++++++++++++++++++++++++++++++++++---
 lib/inode.c | 11 +++++++++--
 2 files changed, 46 insertions(+), 5 deletions(-)

diff --git a/lib/cache.c b/lib/cache.c
index f964e47..8b161a4 100644
--- a/lib/cache.c
+++ b/lib/cache.c
@@ -78,6 +78,25 @@ static void erofs_set_bbktmap(struct erofs_bufmgr *bmgr, int type,
 	__erofs_set_bit(bit, bmgr->bktmap[type][mapped]);
 }
 
+static int erofs_bh_flush_zero_gap(struct erofs_buffer_head *bh, bool abort)
+{
+	if (!abort) {
+		struct erofs_bufmgr *bmgr = bh->block->buffers.fsprivate;
+		size_t len = (size_t)(uintptr_t)bh->fsprivate;
+		int ret;
+
+		ret = erofs_io_fallocate(bmgr->vf, erofs_btell(bh, false),
+					 len, true);
+		if (ret)
+			return ret;
+	}
+	return erofs_bh_flush_generic_end(bh);
+}
+
+static const struct erofs_bhops erofs_zero_gap_bhops = {
+	.flush = erofs_bh_flush_zero_gap,
+};
+
 static void erofs_update_bwatermeter(struct erofs_buffer_block *bb, bool free)
 {
 	struct erofs_bufmgr *bmgr = bb->buffers.fsprivate;
@@ -145,6 +164,17 @@ static int __erofs_battach(struct erofs_buffer_block *bb,
 	}
 
 	if (!dryrun) {
+		if (alignedoffset > boff && bh) {
+			struct erofs_buffer_head *zbh = malloc(sizeof(*zbh));
+
+			if (!zbh)
+				return -ENOMEM;
+			zbh->off = boff;
+			zbh->block = bb;
+			zbh->op = &erofs_zero_gap_bhops;
+			zbh->fsprivate = (void *)(uintptr_t)(alignedoffset - boff);
+			list_add_tail(&zbh->list, &bb->buffers.list);
+		}
 		if (bh) {
 			bh->off = alignedoffset;
 			bh->block = bb;
@@ -488,9 +518,10 @@ static int __erofs_bflush(struct erofs_bufmgr *bmgr,
 				return ret;
 		}
 
-		if (skip)
-			continue;
-
+		/*
+		 * Zero out the block tail even if some buffers are deferred,
+		 * since padding always lies beyond all allocated buffers.
+		 */
 		padding = blksiz - (p->buffers.off & (blksiz - 1));
 		if (padding != blksiz) {
 			ret = erofs_io_fallocate(bmgr->vf,
@@ -500,6 +531,9 @@ static int __erofs_bflush(struct erofs_bufmgr *bmgr,
 				return ret;
 		}
 
+		if (skip)
+			continue;
+
 		if (p->type != DATA)
 			bmgr->metablkcnt += p->buffers.nblocks;
 		erofs_dbg("block %llu to %llu flushed", p->blkaddr | 0ULL,
diff --git a/lib/inode.c b/lib/inode.c
index b8824e2..3939e6f 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -909,8 +909,15 @@ int erofs_iflush(struct erofs_inode *inode)
 			ret = erofs_write_chunk_indexes(inode, ibmgr->vf, off);
 		} else {	/* write compression metadata */
 			char *metabuf;
-
-			off = roundup(off, 8);
+			unsigned int pad = roundup(off, 8) - off;
+
+			if (pad) {
+				ret = erofs_io_fallocate(ibmgr->vf, off, pad,
+							 true);
+				if (ret < 0)
+					return ret;
+				off += pad;
+			}
 			metabuf = z_erofs_write_metadata(inode);
 			if (IS_ERR(metabuf))
 				return PTR_ERR(metabuf);
-- 
2.54.0 (Apple Git-157)


