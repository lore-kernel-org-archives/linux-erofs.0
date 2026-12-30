Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09836606A683
	for <linux-erofs@archiver.kernel.org>; Wed, 30 Dec 2026 08:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pnp84CEK
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jzk500lpfz2yR1;
	Wed, 30 Dec 2026 19:39:00 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::633"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798619940;
	cv=none; b=jK7Xi4crn04C9Q1nbF9W1BgWSZQn1zdnL7Ejpc425QmfQES5EBaVAm9EId2IzfVVu7FrleoIpOka2aqYvCMhCRIOYFJeQYDNSPOHijkpKyksyaomgz/4ohTlgLhFf2ga9rQYTznlqWBRmbrLQUEjc2cMWeexaamSX4Lr+aFGZSyW6iFfuEraH0Yp2Vs0QA2QDzx1SJ+R5c6jViYs3YTgfftdY5/TAeFDM8RbHJSExO4Qh7KJSGqlTbaaQNvHTUq8xreVrSyS8ERh4FWbJMEVFGQ+CYcjK4YMS16BkeVx1GjpZPSFmGdhP9EsBYjh25fLaEphzD2QrOz6ukv4/ccejg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798619940; c=relaxed/relaxed;
	bh=iJHlxOo/O+SuuGZPkVXMnVFildUaf0XGMXb2vTAnc+o=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=gd8ILH3U4iSqLd5/BC/+xvaVIZ0x7pgaTJQJJjjFTAoJJCszl7YupYgvXaBsdFUYCz2oYeYe8X5I4jJ7H3b+TFhsGnZ8hXEWq8aitpONK3XE7NJNFaVepzG6eEtdkSGsTj6mT9ierFKRtJR55wlHUlqQmLe5RRiCUEazpeoP9q+sAiuTENrENcEGJIs4pMQ3UYQr3fr9JgDM1EKy8SNrKwzcB3tuXXUVGu0ovZk/K4qTeuPfwqsaKwzaA1fXEwPLoKmtNPI0KxNYCOs7NEFmjJa0OEBhLkmyJsTA+P+GYxnzTDBsVqVzhYf99YkwVKtTLxPVANY1Beb00bPTsxWqNQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pnp84CEK; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=noiroao@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pnp84CEK;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::633; helo=mail-pl1-x633.google.com; envelope-from=noiroao@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x633.google.com (mail-pl1-x633.google.com [IPv6:2607:f8b0:4864:20::633])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jzk4y517Nz2yQG
	for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 19:38:57 +1100 (AEDT)
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f717c96531so42144635ad.3
        for <linux-erofs@lists.ozlabs.org>; Wed, 30 Dec 2026 00:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619935; x=1799224735; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iJHlxOo/O+SuuGZPkVXMnVFildUaf0XGMXb2vTAnc+o=;
        b=Pnp84CEKMQ8jGH2Q0XvpJQGgkZ1CzWsnNZJPS8lfRLEL7zXeOXP0fxUFrIpo1C4Mla
         PWS0ByfLHGavrKtTCpr4HekG+5xwvbB9oKClWO6zB9pN3BKe2KHhxCYX8cYWyPNLT3G0
         nZzg5EtkrZX8miY4Wu3BSNN+MjtaoTB9EYfVtRQQgJTge0SfYtzEYzJuNZwjpD10mXGQ
         ed/SPjLBdHwLnf4HsaQ4yb59yReAiT3pim8+pH8N6EAjwSSwPJSYtEDQH8Jt2CNqdoUP
         jonq+GFTwojALDx1VkXimDBrAINu1fk944Rk9HW1nGMxvFg0yR8oVIyXBcPqhIpXIrlS
         ymSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619935; x=1799224735;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJHlxOo/O+SuuGZPkVXMnVFildUaf0XGMXb2vTAnc+o=;
        b=ZEMkpRRPGW0vHFvwN99kylutQ7mqjbzPEBcS9bIdCzbq6vqdMl6cCuljdMZ9OKST5c
         LvqqX39PK1ZjEqL/LgaOj5ILo0jqlbWCVEr65PaKKxQxse86eHSx7uV+tTt8qaDKxOX0
         DKaq7QQFLsZ0+cATxk1J1Feoc+HGffaPCy/YhDVZUgofvhaLkKL1okAnbzF2hdftaeiH
         V4Sx4iT4v+j1wL4jBflWzFDmnVKY94EU9L6n9NXd6T/FdAsfRP5Brr/CHGJxtEaEK9++
         AvE5QuNtuOV07scFeXdYp3+lyZscmAGKoWec4ssW8uRo822/Jcd2pSyI7UmlftyZXNQZ
         cECw==
X-Forwarded-Encrypted: i=1; AL+hErE3UeI2P3X5kECvB0D265ceEBFMzxbrWkY/WzxvsN3Gq/rL5C9/l+nPpHDG3g+iPYrTYF7gVBodyLQ3qw==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uEIHLhTEaFUyl8d3soB46Qub6x3c51qsDBdI06Nf279EIW/K1Rd
	w0A4gPkGWPd6s+GVm2Fz+zO8K5zCNBIIBOKHhKe5tAm9O/NqllpgPVvL
X-Gm-Gg: AZFdTZeKgOCaIejFKAdNwsMj1f+m1WSlYG9l4ep1LEGGV1gzc2HYT7ktRdT+2qxKcMk
	+gNrdhOYT0VwqHrwAvaGjVed7GAFumbO7Pn+19wSlShB/q9yevO/i9QFA3vsCiNaoBPKptHGFg7
	kFDDtVALWeWSv92DJbxnZcQWv56BR90Ad7/X9n+DkGSfbkuqwd1KN8juYuAuWejdfKolZoeGOaY
	nu022FLeAsHzINl3XmCM8oHPAWSXyyups/IdcsQziO/5ALXv7pIY27WBF8BJc69QTQTCuECopFj
	RCQ4bWiSQOUp8Bfp4vzOXog+2I0ybr81oSEMGGbo6XmielI6wCkB8PzsBbA7l4vYnewz82T8XDA
	tyAnCbDJ7mg4DI8J6T1YXwymDS14sTTBy+/yUUtyCzNETvuta4plVOFtxcLbLcAkYB6uE5u7QdB
	AC4vvQpQLxncK9dsrzTcB7++Y3kQJ7Szs8nH0gXA42SImOqcPzdxt8k53Z7ATdF0Lph09Wa1J7a
	edUCO3JFqV3Pm8fGlW+UPKezuoUyDow58yDuiytUZtz3RW/0WY5AlrC4FF4wnxU+bfmGt5ZkFbL
	5Qnz0vzsMzlfwd0FF9XBBgG0hTlyBVWLRSjC6evYHBpot7L+dCwx+QjvXbG9TGXMXnSlLyfvBIb
	yXLsddnRyCSD8l+in1lEZzHPvHG7J8vcgS9W1cpwcWihNyESYkZnHHA/iJVxDOhorAiMAlOCd9w
	86
X-Received: by 2002:a17:903:46c3:b0:2f7:2cf5:b83 with SMTP id d9443c01a7336-2f77210e247mr180993375ad.17.1798619935450;
        Wed, 30 Dec 2026 00:38:55 -0800 (PST)
Received: from smallcat ([140.116.191.65])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm218226035ad.49.2026.12.30.00.38.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:38:55 -0800 (PST)
From: Chih-Chun Tsai <noiroao@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	Chao Yu <chao@kernel.org>
Cc: Yue Hu <zbestahu@gmail.com>,
	Jingbo Xu <jefflexu@163.com>,
	Sandeep Dhavale <dhavale@google.com>,
	Hongbo Li <hongbohbli@tencent.com>,
	Chunhai Guo <guochunhai@vivo.com>,
	linux-erofs@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] erofs: tell 4-byte extent records by their size
Date: Wed, 30 Dec 2026 16:38:50 +0800
Message-ID: <20261230083850.696126-1-noiroao@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

z_erofs_map_blocks_ext() walks 4-byte and 8-byte extent records in the
same loop and takes pa == EROFS_NULL_ADDR to mean 8-byte ones.  For
4-byte records, however, pa comes from the disk, so a corrupted image
can hold that very value.  ext->pstart_lo is then read from its 4-byte
records too, and for a record at the end of a metadata page that field
lies in the page after it:

  BUG: KASAN: use-after-free in z_erofs_map_blocks_iter (fs/erofs/zmap.c:553 fs/erofs/zmap.c:780)
  Read of size 4 by task dd/67
  Call Trace:
   z_erofs_map_blocks_iter (fs/erofs/zmap.c:553 fs/erofs/zmap.c:780)
   z_erofs_pcluster_readmore (fs/erofs/zdata.c:1822)
   z_erofs_readahead (fs/erofs/zdata.c:1902)
   read_pages (mm/readahead.c:174)
   page_cache_ra_unbounded (mm/readahead.c:315)
   filemap_read (mm/filemap.c:2874)
   erofs_file_read_iter (fs/erofs/data.c:469)

Go by the record size instead, as the code above the loop does.

Found with a coverage-guided fuzzer that mounts generated images in a
virtual machine.  An AI coding assistant (Claude) traced the cause and
wrote the patch and this text.

Fixes: 1d191b4ca51d ("erofs: implement encoded extent metadata")
Signed-off-by: Chih-Chun Tsai <noiroao@gmail.com>
---
Seen on mainline ec4bfec84a86 with KASAN; zmap.c is the same in
linux-next and in the erofs dev branch as of 2026-12-29.  A kernel
without KASAN reports nothing.

With the patch the image no longer triggers the report in 1500 rounds of
mounting and reading; without it one of the first three rounds does.
19 images made by mkfs.erofs (erofs-utils dev; LZ4, Zstandard, 48bit,
fragments, dedupe, metabox; 4-, 8- and 16-byte extent records) read back
the same as their source with and without the patch.

erofs-utils has the same comparison in lib/zmap.c.

I can send the image to the maintainers privately.

 fs/erofs/zmap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/erofs/zmap.c b/fs/erofs/zmap.c
index e0d5987b742b..b1ec3aa1aeca 100644
--- a/fs/erofs/zmap.c
+++ b/fs/erofs/zmap.c
@@ -546,7 +546,7 @@ static int z_erofs_map_blocks_ext(struct inode *inode,
 			if (IS_ERR(ext))
 				return PTR_ERR(ext);
 			map->m_plen = le32_to_cpu(ext->plen);
-			if (pa != EROFS_NULL_ADDR) {
+			if (recsz <= offsetof(struct z_erofs_extent, pstart_lo)) {
 				map->m_pa = pa;
 				pa += map->m_plen & Z_EROFS_EXTENT_PLEN_MASK;
 			} else {

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.56.1.windows.2

