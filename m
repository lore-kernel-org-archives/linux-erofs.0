Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72B1606A31D
	for <linux-erofs@archiver.kernel.org>; Wed, 16 Dec 2026 00:03:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=SPF3tCxo
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpvJL5nSwz2yhV;
	Wed, 16 Dec 2026 11:03:14 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797379394;
	cv=none; b=YgxwJDqy/C87G6jS9kKRiIPWUBcN6ll+VuC6Z1Qpdyn1pjHSHTiRMGUxK/+NxgWxSJtAod9fAsv1iLbtpqgpLHHihvRcV58iMl8lVRIZ/4rghAKEJerkf55qIcx3CiFbjo40Nb9DzNhlZwTGugoe2tP1YzuGb8luZ9WJT9x2XDnIFeUAGf7jMYIq0FqNpb9k6+59m/aAy/Uzs8cSeDlXyIrOvtTEnuLFk3754WEPsuKwJ2jCREmZI/3eWVuxsoiVhHLfokwOrlKIAgCJEIB7P3PNgGObx2/nGCBd+39nOyx8vG+2kKfetxiPE4lu/MlgTqzInzAvklZs6grxQZIHyA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797379394; c=relaxed/relaxed;
	bh=cmBTSM3xA0oO7VEZHe3ZFh4SwtY1TVRWoXJCsYj/tzw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=FrHPfm/pfkzTJo4nNAFUCuhQYhYvULtZiK3R27zz7fgqIafbwcfftdoeeqGDiXco/7f5RyukFRI0MmAUivbu+/oqGqP21ZbKnn8SB+ajfIsWng5I31aZkR/6Tx5T2IIOjYieeia33vh0apGSEcQdFGvzSvrTrdXO3A7dnXztebo2eMhVomCluVfcoLCppt/rPvayCCVSs7/rPVLSefcXA/INJSU0MiUjFPZrzYd/L4D1u76NT5wR9Ntz2YFXDnjNuFt/yZKc7HIh0WDo2aOj3e/Fgj76YFMcJA528YoezbaP4DFFSSfOkduxfIrf/O3c5YhFeyowBFTDVfkjfb+KCw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=SPF3tCxo; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=SPF3tCxo;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com [IPv6:2a00:1450:4864:20::42a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpvJL05MZz2ygh
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 11:03:13 +1100 (AEDT)
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1197136f8f.0
        for <linux-erofs@lists.ozlabs.org>; Tue, 15 Dec 2026 16:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797379390; x=1797984190; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cmBTSM3xA0oO7VEZHe3ZFh4SwtY1TVRWoXJCsYj/tzw=;
        b=SPF3tCxo1MsK68VfRCNx4ift8eyyGfHN47uMa/0VQZa7Bh7i3nuwJt01MoUFxLJG6W
         a8W0OPEZklYoKsK7xNrbSIM7kub+4jZFFrUekg+VKruig69l9Y6rnKoxYwtRhcyF0Bgm
         OcVMW+rTVPahV/jhQNP7qq8T/FWC4shD8sIqj+Up+lH0M9Aawpp+3M9BtDFlbGBOqcvU
         IcHQ3fzlIz+5C2ryMnD8m3E68RVFrcNLj/YC1Vl+5LyOn//sr3tckFCxyHi3YFIhd7GK
         TOKYf3puEWHUoXnTX0i9XTAlJa4ObYH9SWYvtBOFKy04Hj3S+TnOFcLNlpCj4PiB7u+d
         ogLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379390; x=1797984190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cmBTSM3xA0oO7VEZHe3ZFh4SwtY1TVRWoXJCsYj/tzw=;
        b=hGSwSICdA4nDkjA/HJeRa0WS+KmCRw5+oXGo9XJUgd9+ZAy54T32/u80uZbCnNbVnn
         doC12QXQQ9AAVEiKp09tPCKpKu4BBBUrpn+4xzynos/kf8B8HakHelw3gxujcE0YzVZW
         BBRXiNhi5IKlgSvti5mbxv/ufQsdmaJBngc3RbNPlMYWpez+7ZE2PRVwxufhMFC8NTDs
         VqDTA3fxHTieKvkRQBuuNf8UiFnNayDiMz365i2XgXr7v/mUGCB/uVMsUiiHwKdo0Zua
         g4DKwYInLMhPVPGX4/3gFkzu7HUp/dIdtH/VQ27JIcHU9oWEDP69FeBznDJfR3Qgz//+
         gEBA==
X-Gm-Message-State: AB4q+uENbzzte9XfDipZZVGOk7npPkyFj30UGXTMsS97efDm25EnwbgR
	s6RpKUngzVFErIOVGEBHIs3Rv3DsjJ6HKDhrcXP/HxmMlQhnXmLylZm42xcAlvH3ClO2xPBht5Y
	2xRSlHNI=
X-Gm-Gg: AZFdTZcq5GcLvDwxRBCMwZspkHjzhuoIUylZMxwzhSVjSy1eqjUyaO+P9V3/kRMQH7s
	9qUu5kv51ty0lt+lOu8hAFQDqvew0Kk5NhBuXRKnaK09Uv40A0gwvC+orwbg59YJwn4FEbaaFZS
	EgNHPz7stjcrDuYq65TrB6pVl0bt84IbVCaehxhMpZYRlHowRyjZnDgOpdXvmuN6oSUoISMj8fI
	8OsCbqjyh5J0zPpgD+N/KSyo2LOngmkH3IRwqMIRoBSHCzkkyTX2SagEFJXs1N52qUtMA6EZtRV
	jzytvvRIiDapvEu8m1RZ/TtgSjfUtlsPUeQV2fwgcMPNIQnwzHqOfQY53TfxEmOnq83PxcwrSmU
	zJsbSJpMKcUB09HL6HPpld//8kIAgTI8HMsl0Y7Ht72Z0anS/02K+Qroqdb3FoksE+FL2ntC7H9
	h5ODNpzCGGRjohu6dxyEGiOJeOUuitVR3WE0U7Mcmvfk3S3244wg4d8JYETRHnI0objRVVqKKMH
	0dBK/13+kH0z7zEwqxzLD11N7FLRei5W9fO0IGPDw4VlSbGsQfRA8L57Kc9hWV8ikRCQRLjbAj5
	V2XnUo1dXHFlkD7oOHC6kxkVSN1XAhIkJ41FMxXfevJ6PhSnqZLhBvggMKIOHQxnchHJKu4HCwz
	6qKNInJbXh1y+TA==
X-Received: by 2002:a05:6000:480a:b0:4e3:7b17:2463 with SMTP id ffacd0b85a97d-4ea7c9483c7mr885005f8f.6.1797379390376;
        Tue, 15 Dec 2026 16:03:10 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:14a0:ceb6:394a:4e64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1673851f8f.58.2026.12.15.16.03.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:03:09 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH 3/9] erofs-utils: lib: avoid overflow in erofs_chunk_apply_deltas()
Date: Wed, 16 Dec 2026 01:02:54 +0100
Message-ID: <20261216000300.89218-3-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216000300.89218-1-xiang.gao@docker.com>
References: <20261216000300.89218-1-xiang.gao@docker.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rounding up i_size to the next chunk boundary can wrap around to
zero for files close to UINT64_MAX bytes, bypassing the check on
the chunk index size.

Skip empty files and calculate the chunk count from the offset of
the last byte.

Fixes: bf89f139e6de ("erofs-utils: mkfs: support file deltas in manifests")
Assisted-by: Codex:gpt-6.3-astra
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 lib/blobchunk.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/blobchunk.c b/lib/blobchunk.c
index b6c77d7..884512d 100644
--- a/lib/blobchunk.c
+++ b/lib/blobchunk.c
@@ -180,7 +180,7 @@ int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 
 	if (inode->datalayout != EROFS_INODE_CHUNK_BASED)
 		return -EOPNOTSUPP;
-	if (!fdl)
+	if (!fdl || !inode->i_size)
 		return 0;
 	alignment = fdl->ops->get_alignment(fdl);
 	if (!alignment)
@@ -191,7 +191,7 @@ int erofs_chunk_apply_deltas(struct erofs_inode *inode,
 	chunkbits = min_t(unsigned int, chunkbits, EROFS_DELTA_CHUNK_MAX_BITS);
 	if (chunkbits < sbi->blkszbits)
 		return -EOPNOTSUPP;
-	count = round_up(inode->i_size, 1ULL << chunkbits) >> chunkbits;
+	count = ((inode->i_size - 1) >> chunkbits) + 1;
 	if (count > min_t(u64, UINT_MAX, SSIZE_MAX) /
 		    sizeof(struct erofs_inode_chunk_index))
 		return -E2BIG;
-- 
2.54.0 (Apple Git-157)


