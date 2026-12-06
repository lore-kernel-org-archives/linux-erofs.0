Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42474606A31F
	for <linux-erofs@archiver.kernel.org>; Sun,  6 Dec 2026 18:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bO5AC41n
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjDvn0wmVz2xGr;
	Mon, 07 Dec 2026 05:55:49 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796583349;
	cv=none; b=mDe8HOLV+GXy7+HS0tpjGzIr66gdMONCvS11lYDT1k+GKoHdFlnyzQWUx8EJItsizVyqB+Lz0K0S3fNFWj+okB6rc4ePVPVA48Rw3U4IQohP7eJUM3iNaOXrKa2p+E9/TZYLvSxiWerBTYhuMxSOM0VppK6x9CAbziwMM2xOxxTy60zyHuDUWDbEg66l4MAews2L4924iK3BGSzvqpsC8/we2ymn4hfUoG33+62+ktITP0a7AJvn4lc0pwxFzRTsB2L70JgMXyCz/2W6fvqNllxf3vT5VwQ6o5BuoNeVxF+O3gtZpve19t0vwxUBjZwaQzVdHc/0D9BFB7Li758h9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796583349; c=relaxed/relaxed;
	bh=Y5OXV54FApwCRMW8lJd9RTq9++UxEi/ED3cIaLb8/Fk=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=bcLAtZ59wztLeDnKyQcM+ZPooZzfQN+GF9Lul/5EBRydcxI5bWfarbRvsTvrOpTqYVtxqAcemroh1bL57d7ILz2AYVZN3E4G15gtNptSqN51qBYusiqrF1SyEKmY2o0XgxqVuvGUccCFChnVEHbhxFj7YwAMZ3xqu/GPbo1Zw9pB00jOFp01zmTOiv803BacbjpT0vONl8oa6AVlZTTIPOVwZrYY9pol2Pm/tV56D+t3KBcq/JnntLWeWivdtt8SjTyYyD8FYO9clUdBUrAv2O3fpdUGPTsP5Xs/pXV5F62TvYJBVt8oUFmD+Y4En003hnQj9cWdxqrzuWS8EHjC/w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bO5AC41n; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bO5AC41n;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjDvm1PVcz2xdX
	for <linux-erofs@lists.ozlabs.org>; Mon, 07 Dec 2026 05:55:47 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6E90444F1F
	for <linux-erofs@lists.ozlabs.org>; Sun,  6 Dec 2026 18:55:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64F8B1F00A10;
	Sun,  6 Dec 2026 18:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796583346;
	bh=Y5OXV54FApwCRMW8lJd9RTq9++UxEi/ED3cIaLb8/Fk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=bO5AC41nDuE6NCZzntZZg6loKShTRDINXwS8h0INfCK3T/g2ccWrBnZKJWSKUFOC5
	 ZG4Jh+rnIFQAjIL+5z0RyoleidGOb/+7ARWJvnWSIit3pN4ZBrv9WcnumHYcSjYSVk
	 FTzxPRGYkrpAlZlYclcRthOTx8mzFxY0AYfU6iaZJXaeswAoYk8ghvgddz5FaNBUzo
	 wB93lZrrhsGmCiZd/kj8OyKVVu5twUL0rm4fj46hvvJ8XGP/gdcyy6KnSXd7ROJPOw
	 n0x201501LPhP8nkE+rumnG6f1UwyXUbIv8qMZ6iQDFhbNQyfoHmqGNCD4yeX7h6Rd
	 EthrjTVr7FPEQ==
From: Christian Brauner <brauner@kernel.org>
Date: Sun, 06 Dec 2026 19:55:33 +0100
Subject: [PATCH 2/2] erofs-utils: lib: don't inline uncompressed tails of
 interlaced inodes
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
Message-Id: <20261206-fix-interlaced-ztailpacking-v1-2-a65ca90699f3@kernel.org>
References: <20261206-fix-interlaced-ztailpacking-v1-0-a65ca90699f3@kernel.org>
In-Reply-To: <20261206-fix-interlaced-ztailpacking-v1-0-a65ca90699f3@kernel.org>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>, Chao Yu <chao@kernel.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2533; i=brauner@kernel.org;
 h=from:subject:message-id; bh=l4u4mDuof6IWgV3qa032W+KCHyEnB9HFCXr6jzdBECs=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrFa+qfB5+kW7Jr9NJXaCT1GrMc7YYH4Xge7L3L
 79YGCv/QV2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxWvqgAKCRCOsFbVPuyx
 Lc56EADcezesj0MPGu3j4b1N/uWP8JDQHIkVkvxme2Gq4ZPxuRXLDDFFUo/eRpWEXivrGijR3xe
 wP0we9iIonvwGIDmfr+tuv8W0ECtwAIx4xlWzPzJDuEVbfTtZcj3KwTWbaPrKRyblbT737o8xAm
 qlWkuAMiINXroW+cIK/Vr+ezzOBY1ucLodhPBwfZ6l9tvpe7MsKeC4fwP+EJmjNoQYe+mrIc0oM
 z1jxzwWTSzR9bOTVBcSMdSck7Z7R6SGutW7iiyEe/NegyHX1Y6odxLE6TIplvug4hGdVqJUsJa1
 u0YMCjFnnW0kOuD6+7Q3UUcz9M4kKdOcTQOMXTXkRM2LXfwout8G/DKfSxW2zuIwEs4O0O84tTY
 zPJaibp9y0jNeuwK5K9FKyNJBlN5u9tYu5E1GSREQ4aJ5q2++RKys0jk+0m83WBfEQAE0IfRMNQ
 PIsIonHt+LU3NuibrdD1JGkG7mDdR77I/p8eUiLXUh+h+3G2SJ3UzVc3kDZk3Wx+IFFk/neEx4C
 QWzoT1M9Xan3oGYp8f6Fc5/MBigGtdrJe7L356SkOwSjLz/dVW2rtpZ/9n4J/W0qx8Ez8gLNZBg
 81TCBjJ6r3jNNeHrC3zpYP5k/iby2sPzyr4k6QYumYN5LWeyCKeVzJt1QZLYby330SrIYgccsd9
 zVzJwPDtE+NP9yQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With -Efragments,ztailpacking the packed inode gets
Z_EROFS_ADVISE_INTERLACED_PCLUSTER and, if its tail doesn't compress,
an uncompressed inline tail that isn't interlaced. The previous commit
makes our reader treat that tail as shifted, as the kernel does since
commit 862427ebb81d ("erofs: fix interlaced ztailpacking pclusters").
But older kernels and older erofs-utils still misread it.

And it's broken everywhere if the tail doesn't fit into the rest of the
block where the inode's metadata ends. erofs_prepare_inode_buffer()
then drops the inline pcluster and erofs_write_tail_end() writes the
tail as is into a block of its own. That's no longer an inline pcluster,
so every reader, the fixed ones included, treats it as interlaced and
rotates it. z_erofs_drop_inline_pcluster() leaves raw tails alone so
nothing interlaces the data before it's written.

A packed inode with enough compressed indexes is all it takes:

    mkdir -p src/many src/holes src/p
    for i in $(seq 1000); do
        head -c 2000 /dev/urandom > src/many/$i
    done
    head -c 1048576 /dev/zero > src/holes/inner
    head -c 10000 /dev/urandom > src/p/first
    head -c 4546 /dev/urandom > src/p/middle
    mkfs.erofs -zlz4hc -Efragments,ztailpacking img src
    fsck.erofs --extract=x img
    diff -r src x

So don't inline uncompressed tails of inodes with interlaced pclusters
at all. write_uncompressed_extents() then writes the tail into a block
like any other uncompressed pcluster of the inode, interlaced. That can
cost the packed inode a block but such images read back correctly
everywhere.

Fixes: 9fa9b017f773 ("erofs-utils: mkfs: support fragments")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 lib/compress.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/compress.c b/lib/compress.c
index fac15b5..49dd191 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -651,7 +651,12 @@ retry_aligned:
 
 	/* check if there is enough gain to keep the compressed data */
 	if (ret < 0 || ret * h->compress_threshold / 100 >= e->length) {
-		if (may_inline && len < blksz) {
+		/*
+		 * Inline data is never interlaced, so the uncompressed tail
+		 * of an inode with interlaced pclusters goes to a block.
+		 */
+		if (may_inline && len < blksz &&
+		    !(inode->z_advise & Z_EROFS_ADVISE_INTERLACED_PCLUSTER)) {
 			ret = z_erofs_fill_inline_data(inode,
 					ctx->queue + ctx->head, len, true);
 			if (ret < 0)

-- 
2.53.0


