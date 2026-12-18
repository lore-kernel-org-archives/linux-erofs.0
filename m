Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E4A606A31D
	for <linux-erofs@archiver.kernel.org>; Fri, 18 Dec 2026 01:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=0fGczYxN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jr90p0b47z2xSZ;
	Fri, 18 Dec 2026 12:24:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797557050;
	cv=none; b=OaVScxdK8LNzbRUZVAgMLP9vUhBS4cVUVf8Xq/xxMRpbPN0P+7R+Yopfa1yYJKW6iHpYa858VdvS0QN6yjKnGyjY23T8dlTj+Qkv23U4nS9vVbOgxW5+pXNZomzYs3jw5UerRhs7sx5scYajw4wOdLZzxyJoLtD1QLMrFQjELWGutFuV0xVpS4gwRUnGAMeLPXch0XXUUX5oBXT+bTowLwkKtbD5mv57C5Kz7NjqfeSahieb1sNAbClc5Kc54lJFlUfGWo36/fwLDVeBVEQkIEAGyHoN7lbPwxCB5xhMcOWg1EYecf+9lY/zndUtjfl6Py7OMSUsZU8WFy7v50BS/w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797557050; c=relaxed/relaxed;
	bh=Nt66IhbEoA4lg0ILiRA1zyzVKBSVVJM2spPBDWZpsnk=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=GP6Y8sFzKCyWzdWhC69gxgbz+j8lsG/CKKvERwLBzLimoWYd3/o6FJXIwfFpeyE/6cVxIBkrrq4Rij8AY4DDAqks+eKO68ybBqoE8rdeICmtglzPZkWftgB8gxuBJLOC6hpZnwi6IyrRCwUNeRykHXtx7zYP1X+jQI/SWZtOPbRkiWIgfl4GkquULcmxIpVdSmDItOzTViut6tnqdWqNbDTUpGose/qdhBesoKW0V6TQXG+0885ppW31BtZZVsNCExM+aHuOHs5b+0pyaGHmvJoyGIe2RsdYCrtFS69dcjFEkPX3139E2qhAMp/kfnweVhlO11GYMP14wlOJNUgvbw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=0fGczYxN; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=0fGczYxN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com [IPv6:2a00:1450:4864:20::32e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jr90m3116z2xGg
	for <linux-erofs@lists.ozlabs.org>; Fri, 18 Dec 2026 12:24:07 +1100 (AEDT)
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so10396295e9.1
        for <linux-erofs@lists.ozlabs.org>; Thu, 17 Dec 2026 17:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797557043; x=1798161843; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nt66IhbEoA4lg0ILiRA1zyzVKBSVVJM2spPBDWZpsnk=;
        b=0fGczYxNtP2+boGA0OkuzYg/9n7ZTpJYatwL/ZFIacDbskSiCY8sU1WjWTUIUWKRgD
         gmRnw5tQRUYHa5CqDemioEyIyH/Bg66WTbOf7aavit/zCD7tBUjCrvBwAEFIZImFq22b
         Wj/hoJPPJuhIAgDh0YfAHjUuZ+6B4t+Ky27dqvB83MNjbr1IOUutFTew9UJkdz2dLzMa
         +gKN+v6JFHYxLsU+T99c/uc9SXBIGv1cF9ARXCjK2U0pj9ty0pVsV/Y2ddAkyFouSjAm
         xfZJSqxQJQt1/No32T4EegE6XNmic9spXPE0BJei+5DxHaIb//UwdM38zp3alNmlJmXT
         /DoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797557043; x=1798161843;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nt66IhbEoA4lg0ILiRA1zyzVKBSVVJM2spPBDWZpsnk=;
        b=upkmEYo5VbD0eWTJGXW0AENRc9B5XFBP+FOaMsQZ7C7x18g7yXu16H1VDX1n68/KWR
         qg3mkdjiWnPCyqT2arMqt+PKfJlOIG4MxcNOrq8KwjXZPt2tK3ILf3R79CioW+V1AxDL
         wh9SZrMcGJyFv5M/lxDAlvLKY1psXG41HOP55ywJdqDAQxWJj1Q/bM9nr9F+e57q7mcf
         Yj18OPr9NpQTtFCJhte0jrvk1hbo3DPwkaShWsswwoP59YXu59Q5Co7OrBIC4dOOEHyx
         xt4A7xX0S8/fyK82+xpr3NmBJP0qdzsXRhrpxWUEqSSoMnHlc/gQUoDKGhuWeXulWfvw
         iMWg==
X-Gm-Message-State: AB4q+uGbGCQHXT+0E3BcQOEtvOgFl/KdJp5QRzcyHgwjOBtQq+wbdCzT
	KkYqVDjOHY3vVDgJYx6dIlKmVpmjy+ucC6uRPnjpF750HfAntMOYIt+5LC+GcaBfdl1WJ9mfptV
	X2gZRuJU=
X-Gm-Gg: AZFdTZeRKtydFZxPwmmoG1yZf7rjF4nA4ZGOI7Nww76h7Jy/mf7cIGcS6LmvxV4dQhI
	E+WKwcSske3LaIsfyoUupWkTz/Fm+GI06ikHXGoAP+cKOLXgBuEUtDbk7mP2YCxt11pEtTJFas+
	Y1NYxdsx2pRuyjepA1Xjkq0TGwf1ULW5mKXSbH4hR4O56y32BXAmC9hJWMjhy+Hqb3/ZghDyDRM
	yOLYBmd/eRKrHiVHqKmL6zuxSgKIjX3GzLq7daUlY6h/5dRxUmsNbookIhlzGB0tAVVWkO5f/9g
	WaUqNpG2aqmP3WiHYwk43ho3xrkR9mX85Jtvn8CzaHtnRvypA1QhgxbIoOhzlar8UojspXrz6Pw
	0vFU8K4MQrum25arDaKPDXKEd2rnhaaehS/RshP7RYc2BZYReE0uwOMlgnx+Z3p2ftN2twrRBDQ
	uTre8kL8QF4kAov+UKUc4t8cD95Xc+tuj4GD5FLJtfuBj/jMFHCUEFuVxLtivxpGI0VaXCisN8Q
	UBXAcShF4Wibs80MAmuKqRwlcoPBOXJD5AqcO/0iFKaTv0ItkACVIhxUps4YgBsa2EunvDNXP6d
	bUIyG7XyuNCN2vetkwcZY2HaEltQIfoiLaMZPeb5iRefxk5WewC5lGa2c8fGFk9zYAA1BDUiy51
	kZt8N9BNCmnn1RQ==
X-Received: by 2002:a05:600c:3e19:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bd9e0b0e20mr58161175e9.6.1797557042901;
        Thu, 17 Dec 2026 17:24:02 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:7df8:2c87:5eca:25ae])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm256540235e9.9.2026.12.17.17.24.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 17:24:02 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH] erofs: validate internal inode types
Date: Fri, 18 Dec 2026 02:23:59 +0100
Message-ID: <20261218012359.7251-1-xiang.gao@docker.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If the packed or metabox nid refers to a special file, a metadata
read can call a NULL ->read_folio().

Require both inodes to be regular files, as already ensured by
mkfs.erofs.

Fixes: b15b2e307c3a ("erofs: support on-disk compressed fragments data")
Fixes: 414091322c63 ("erofs: implement metadata compression")
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 fs/erofs/super.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/fs/erofs/super.c b/fs/erofs/super.c
index 67cad72c57cc..824340bb3998 100644
--- a/fs/erofs/super.c
+++ b/fs/erofs/super.c
@@ -676,6 +676,19 @@ int erofs_setup_managed_cache(struct super_block *sb)
 	return 0;
 }
 
+static struct inode *erofs_iget_internal(struct super_block *sb, erofs_nid_t nid)
+{
+	struct inode *inode = erofs_iget(sb, nid);
+
+	if (!IS_ERR_OR_NULL(inode) && !S_ISREG(inode->i_mode)) {
+		erofs_err(sb, "invalid internal inode mode %o @ nid %llu",
+			  inode->i_mode, nid);
+		iput(inode);
+		return ERR_PTR(-EFSCORRUPTED);
+	}
+	return inode;
+}
+
 static int erofs_fc_fill_super(struct super_block *sb, struct fs_context *fc)
 {
 	struct inode *inode;
@@ -789,13 +802,13 @@ static int erofs_fc_fill_super(struct super_block *sb, struct fs_context *fc)
 		return err;
 
 	if (erofs_sb_has_fragments(sbi) && sbi->packed_nid) {
-		inode = erofs_iget(sb, sbi->packed_nid);
+		inode = erofs_iget_internal(sb, sbi->packed_nid);
 		if (IS_ERR(inode))
 			return PTR_ERR(inode);
 		sbi->packed_inode = inode;
 	}
 	if (erofs_sb_has_metabox(sbi)) {
-		inode = erofs_iget(sb, sbi->metabox_nid);
+		inode = erofs_iget_internal(sb, sbi->metabox_nid);
 		if (IS_ERR(inode))
 			return PTR_ERR(inode);
 		sbi->metabox_inode = inode;
-- 
2.54.0 (Apple Git-157)


