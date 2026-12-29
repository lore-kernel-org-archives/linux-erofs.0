Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE1B606A68E
	for <linux-erofs@archiver.kernel.org>; Tue, 29 Dec 2026 06:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mXYK7Y9y
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jz2cn6KWmz30VT;
	Tue, 29 Dec 2026 17:00:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2001:41d0:1004:224b::c6"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798524041;
	cv=none; b=C4jZQET3Rozo2J9iqWwT0CMephHX2OETVu4zY+RiTJ2BUBk599oTzSYCyfJ/7dZhBpGGzCWUFSR0RwM+Qd1WsHpCCAdb5upMTjKJNexrBbqw4jx4pe1MyGpE3zDaD+dXZEdSfHdB0ppEREpfF3kkFVnAI5LMlLdgqgCdvNJrFY6KgpbrGxjnyYAhsmvVUiidmxaz+OGlppcffjxzobxV/jzG62asx3lWQ8dUhcKVPpvNxrwcdpIr6coNmgUlAKkmPH6AvImCcl51nx6kzgiIyjfZqH/eJqbtiCHLMYox58lgKuRj0EpUNauzAIWq3ebTUdf+iHKedVRjBqWWYnjMAA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798524041; c=relaxed/relaxed;
	bh=uyllHNVPZGG89qoZ/UC43Ztlyh+CeP8q+fsog63SPZo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=JmwIgVoVTsHu7XkpMSWt8U42yFAhc13e6ZTyILv2Ji4TMuCNGDwXtx6B2SBoK/DHTzj2QHaa+rZlaDso16KQfJsjIJSMewQpDI44O1NjxExE/tFo86dCIIUS2/WnGY03xlEdXrqZqu9iiJistQqYXjI945MGq9/1YEQoVqERdH19zKC6IbW4LVTv0UKIX89ANAaOsmPTw7pgtORZ1c1TMm3jZM44UBkQ1leFjnojHxk669Moo++/r7pJL0p/RKW2Al1pPwdwaBnkb9BxYoTLYz8k6l9XdsPPzPA2cKB6bxWLqr/rvhYjmfOCwT7VfNSDPtQwtUGvJbo+Kl0skG2+aA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev; dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mXYK7Y9y; dkim-atps=neutral; spf=pass (client-ip=2001:41d0:1004:224b::c6; helo=out-198.mta0.migadu.com; envelope-from=cui.tao@linux.dev; receiver=lists.ozlabs.org) smtp.mailfrom=linux.dev
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mXYK7Y9y;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.dev (client-ip=2001:41d0:1004:224b::c6; helo=out-198.mta0.migadu.com; envelope-from=cui.tao@linux.dev; receiver=lists.ozlabs.org)
Received: from out-198.mta0.migadu.com (out-198.mta0.migadu.com [IPv6:2001:41d0:1004:224b::c6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jz2cm7279z2xlq
	for <linux-erofs@lists.ozlabs.org>; Tue, 29 Dec 2026 17:00:40 +1100 (AEDT)
X-Envelope-To: linux-erofs@lists.ozlabs.org
DKIM-Signature: a=rsa-sha256; bh=CvDjykhRcLXAHkgxmcG8FNjhTqAEUEChUJu6ubap02c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798524021; v=1; x=1799128821;
 b=mXYK7Y9yclWXd/d9XRi7nutkyNY+nLMYEJ8L8yKfedE5vHCLVYS2X8XNKe81h6dn27sEXKHC
 x+npIA2ortu9F+A0apgtxmQ4mxJTzCE8x0oPvTrSASfGUiTw7MtGD8muojyR2eep5sFgnZiID6a
 sbfa5LrtfZmreG4aqtgKSX+M=
X-Envelope-To: linux-erofs@lists.ozlabs.org
Received: by smtp.migadu.com with ESMTPS id 29b9bd7726769fad;
	Tue, 29 Dec 2026 06:00:21 +0000
X-Mizu-Trace-ID: 29b9bd7726769fad
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: linux-erofs@lists.ozlabs.org
Cc: linux-kernel@vger.kernel.org,
	Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Chunhai Guo <guochunhai@vivo.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Yue Hu <zbestahu@gmail.com>,
	stable@vger.kernel.org,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>
Subject: [PATCH 2/2] erofs: reject fragment mappings on the packed inode
Date: Tue, 29 Dec 2026 13:59:44 +0800
Message-ID: <20261229055945.677287-3-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229055945.677287-1-cui.tao@linux.dev>
References: <20261229055945.677287-1-cui.tao@linux.dev>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Tao Cui <cuitao@kylinos.cn>

The packed inode stores fragments of other files and can itself
be compressed.

If a corrupted image maps the packed inode's own data through
fragments, z_erofs_read_fragment() can read from the packed inode's
own page cache while filling a folio of that inode.  This can
result in a recursive folio lock and leave the task blocked
indefinitely.

Reject fragment mappings on the packed inode in z_erofs_fill_inode()
before marking the inode as initialized.  Both whole-file fragments
and tail fragments are represented by Z_EROFS_ADVISE_FRAGMENT_PCLUSTER
at this point.

Fixes: b15b2e307c3a ("erofs: support on-disk compressed fragments data")
Cc: stable@vger.kernel.org
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
Tested on x86_64 QEMU with next-20261221.

Without this patch, mounting a corrupted image with a fragment
mapping on the packed inode hangs with the following call trace:

  z_erofs_read_fragment
  z_erofs_scan_folio
  z_erofs_read_folio
  erofs_bread
  erofs_read_metadata
  erofs_xattr_prefixes_init
  erofs_fill_super

With this patch, mounting the same image fails immediately with
-EFSCORRUPTED:

  erofs (device 0:64): read error -117 @ 0 of nid 2

A valid image with a compressed packed inode, created with
mkfs.erofs 1.9.4 -E fragments -z lz4, still mounts successfully
and all file contents match the originals.

diff --git a/fs/erofs/zmap.c b/fs/erofs/zmap.c
index b39eeb74a65f..89db024a9c23 100644
--- a/fs/erofs/zmap.c
+++ b/fs/erofs/zmap.c
@@ -721,6 +721,12 @@ static int z_erofs_fill_inode(struct inode *inode, struct erofs_map_blocks *map)
 			goto out_unlock;
 	}
 done:
+	if ((vi->z_advise & Z_EROFS_ADVISE_FRAGMENT_PCLUSTER) &&
+	    inode == EROFS_SB(sb)->packed_inode) {
+		err = -EFSCORRUPTED;
+		goto out_unlock;
+	}
+
 	/* paired with smp_mb() at the beginning of the function */
 	smp_mb();
 	set_bit(EROFS_I_Z_INITED_BIT, &vi->flags);
-- 
2.53.0


