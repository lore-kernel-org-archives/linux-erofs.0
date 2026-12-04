Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AAE4606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMCZHCyS
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9c2SkRz30V0;
	Fri, 04 Dec 2026 19:32:36 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373156;
	cv=none; b=LEg6SInOWJI3EfNk3et2tqXYAQeqR3bregXvnwSGCqVLjZiBn8hLTWGA8idY+tOzeS1SJ5HeSx4Cu3rGFpb8EBsX4TlwhvE1XaxamM+VGKQ4t8IGdWeVv8Ow6wIYWT0TR9vC5QE6ltATlQzDfGIOsBSu6PE8UIJXEB9neSJyz3YnppeZ7fFC1VxWtpDb3U8Nwb+rlpGN0PXUPPORFTW7mdlW37Z3hNu0ChsUT5ILzcH7wtElgb8saZeEsg36LUnnIe7ZPHWO1x9PePZDo9kdYo0Td/GKmYTAO/IvgV/JfFafo1iI0Ogw9gFr6z0Xxtd4LI+JKHHNytbsd6ps41t3nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373156; c=relaxed/relaxed;
	bh=l3RPT0vs9o5vdLw8J22vHmvDVaEVNnn5CoHsmdgCHnI=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=Dj3KoTsWxuleH/A58kyISbkzZDSeD5SYA80/RTToAaitR6kT+13XNp7jEn0tzI4+qjVQB10cHRoGZa+ui2XNKSl2r6vhvcWSF6dH/Td4Q/SkesnhJLkmICRd9TmTk5y7oVgigl9Y/guGYjHRoYFcPhm2cR53fD8SV0fAEsz66u0drEdp6D3UxlwVMm3eTT7tATRZ+gcFJNEZ0LJtf3nq6ZTy/E4CW5T6mhouUlTY18srmXvnh3QN4DYk20IBXzlLh1wBYtwI5WvBS7Wim8fw72SkAhJvIQvZfoMYpl/NShkTIgEIoAMTlUrQNnL+EyWW3+GR8bgqo/2vl1T7Y+fnPg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMCZHCyS; dkim-atps=neutral; spf=pass (client-ip=209.85.221.54; helo=mail-wr1-f54.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wMCZHCyS;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.221.54; helo=mail-wr1-f54.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9b2zlcz2yrN
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:35 +1100 (AEDT)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e3b22e971so314841f8f.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373152; x=1796977952; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l3RPT0vs9o5vdLw8J22vHmvDVaEVNnn5CoHsmdgCHnI=;
        b=wMCZHCySTlq4wajWLKrCOAtRabUVTPB3w25r+LEYxexQHAoviaEIqr3AJgDWjB14nM
         zn5bI27+3xIqmpVXgps1kODUTmdOg1q8sMyqJKnQB2BatQNUHPWxT9tWuANFXpoT+3je
         Ov9XoYuBFiaBPL94jfm76SJUYU9bQsxgHkLk1NapM9uPAi8nRtrwntr9ar2AvNCPwR0n
         xX5n+9+9tbbbZ049+YHygh00sih9QJK3qhZG46Tg6XhfXYkiS3p9x36o/7fQxx+yrfP/
         6SkM0w1j08DazTez/XaLVyz6Pfp+7nBCn9qBlU2db7sjQvWgeGnqWe3S02DQUIa/N5mG
         6kOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373152; x=1796977952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=l3RPT0vs9o5vdLw8J22vHmvDVaEVNnn5CoHsmdgCHnI=;
        b=OCO0O2mwkdLF2cezMkJBqTue3sic2Gzo2YFyjA386aO6P+fqo2y+8HON7IoF7Bwgeg
         5UdaNbYT2INUPsk2Byhmk+cgPm2CA2FyuY0GPTQFo5iqhc5KHZkPq8oW9c44Z2N/RVnl
         cyzJ1XekJK0RZOjXBHmyIn0nAkZidktDGZFAOgdm1YCzoDRvNOuwO6iqTSXoDo5zDKPt
         ygmCrlWBJaqpDpO0xZfTKU4oFlVEqusl4b8pC8sqI117fLN11NNKjPPek2OkMTCfs4KV
         iUqtTPlK+Y9GSmEJRDI79cB6oBrOo51HVccZxx7t2on/zgYBSd0KO9CIfIH41LdU1WRu
         JxYw==
X-Forwarded-Encrypted: i=1; AL+hErFQLU17/bmROEpschWFtFr50luyu95/UYgmPv9Ur8VO+05CfhokHluntXK2VRZA69Kus3Vt7SlJip/XwQ==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8fdInVtBNgGioVV4tmN9pKjUeSqD1P/ezAJ0o3TllVEHyR900l
	RnOPtjnyeL7arPjGqDYFNdCvA46RH9RDoAwvX+oQCWuml1aC6nPm11CA
X-Gm-Gg: AZFdTZcaA4gE9BuAprcLZT8YpPebCMbhvLnofxx49E1jUDkdk7v3KBEWFXhs0ROSCg0
	s7lOvqojOUh4AJAbawD50bMBKRYGHaHKfLDPv362Hy7M5ISl0LD33qjHfdkGtM6YQx0H/ZB3IvC
	RI+u9igDYkaCoTg/ui0bZAubT7iejhOBPMib1FXZ2p6lfBQmFmD6baofhVQJsO2YUyeOkUgfEiE
	31I1IF7qjviYQp110yqucCXt3dqCurAdREr183/Uye+bZIw0BXWpzUthTaDCW5ac0KGwpkNqJAW
	P+n74DmxRDaptVuY6gsjZnxxxqkcOOcO6DMAtphwMcuOyzAGwn952iOPTmNEwfiZNrgpDH8q9P9
	rB8EwPTdIT7cWxhusPbcDnGRnFQSEqRAEht6yN0fAww944OavDkNIX7grgceVStbIys8ZHXpDLm
	Y9Amx+IzlgNWqE59spb7ZGAU3CkI2o0NywhFUwo75uym7tsYG6Tbh29xhtNgN7LiQCcSWhyKVEg
	LjNXz28v2zF+ZaX06o74b6ta43foGX2ObPOW5qO+0xtDs6NbW/h4pzHDmXV3LjeBqmhxlmPuHSv
	WYv4FTMuOeYCO3gvVbmma+TOuTmXl3YXcf7j3Uch2t3O9qvxxJV1063XUghSbc9gr4kS/w==
X-Received: by 2002:a05:6000:4702:b0:492:b5e9:4916 with SMTP id ffacd0b85a97d-4d1e974e030mr2475415f8f.24.1796373151546;
        Fri, 04 Dec 2026 00:32:31 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:30 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 15/16] erofs-utils: lib: fix a crash after a failed write of long xattr prefixes
Date: Fri,  4 Dec 2026 08:32:17 +0000
Message-ID: <20261204083218.1068082-16-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204083218.1068082-1-mike.malyshev@gmail.com>
References: <20261204083218.1068082-1-mike.malyshev@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

erofs_xattr_flush_name_prefixes() allocates a buffer head for the long
xattr prefixes, writes them through the device, and only then sets the
buffer's op.  If a write fails, it returns with the op unset, and the
teardown after the error flushes every buffer through its op: with any
long prefix (--xattr-inode-digest, for one), a write error there, a
full disk say, crashes mkfs instead of failing it.

Set the op as soon as the buffer head is allocated: the prefixes are
written right away, so the buffer never needs a flush.  The two later
assignments of the same op, before and after the balloon, go.

Fixes: 0cf1039782b2 ("erofs-utils: mkfs: fix location of xattr long prefixes")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/xattr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/xattr.c b/lib/xattr.c
index 95158e5..bde65e4 100644
--- a/lib/xattr.c
+++ b/lib/xattr.c
@@ -959,6 +959,8 @@ int erofs_xattr_flush_name_prefixes(struct erofs_importer *im, bool plain)
 		bh = erofs_balloc(bmgr, XATTR, 0, 0);
 		if (IS_ERR(bh))
 			return PTR_ERR(bh);
+		/* the prefixes are written below: a flush only drops it */
+		bh->op = &erofs_drop_directly_bhops;
 		(void)erofs_mapbh(bmgr, bh->block);
 		offset = erofs_btell(bh, false);
 	}
@@ -997,11 +999,9 @@ int erofs_xattr_flush_name_prefixes(struct erofs_importer *im, bool plain)
 	}
 
 	if (bh) {
-		bh->op = &erofs_drop_directly_bhops;
 		err = erofs_bh_balloon(bh, offset - start);
 		if (err < 0)
 			return err;
-		bh->op = &erofs_drop_directly_bhops;
 		erofs_bdrop(bh, false);
 	} else {
 		DBG_BUGON(bmgr);
-- 
2.43.0


