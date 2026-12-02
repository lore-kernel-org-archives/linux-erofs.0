Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C64DE606A322
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 21:55:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XTeQRIHp
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfs5D73z1z3cNV;
	Thu, 03 Dec 2026 08:55:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::f48"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796248544;
	cv=none; b=kJpQIoEBgGem66iglOTUG7VFWnxHf00QDjce9X15UdRjKRU8AeRlcCVNJBbzcZIXi41nQ5TB+QYnTbN1ltWYkt3ST63dREBTXhrHnSVi7CTxpffDx5JA797YDUmV5pULgUGuRPSVLN8Q2XgsilIFbpvVDcREdMgRwpw5qNoTp1zZlNWjccPNvZm7+X5ccsMcj8Pv0qPuYlm03h1ETH9SbxH95qooGHEwz40AG6/vtEhMUlMUqLkYRZONi1SEbuUNrL74aPrSpMoVlvxVe3hOUsG8XomCqDAWkpsqaxXEFEirKdcl9qbp4/3/V+yL1PFRGifb/R0rdrYSvS6bA+FOgA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796248544; c=relaxed/relaxed;
	bh=HO2oBYnnyu8IqKVJFEfhBU+TE+M04WC5M6+vSJv0nNM=;
	h=Date:Mime-Version:Message-ID:Subject:From:To:Cc:Content-Type; b=fmt1E+umJpJJFwz+ut7gsoBSkuBMIF+JW2PMj4kDDIJIRaLC1lqW8yTGajqoB6QJSlIlmwmpwktaF3axox+RNmK/B7PC5KN5IUoe7ESaR1iGjBI3sizt1XoaJUD1ZFOAKqfQgNowr9iSN1nCVk1cTLs868ilgVdQnigZoKCbbnJb4UFfoPvXSpmLvSSbiCPM9jVIl8PM2VMGqUxBW8G6mfoTLhylTWww/M/SusH6xF+SajtKfnOAydw4Sbl+rvnSQ2FIWCbLwo5x19aj8fsB78AA8P0nOmQYurS/eQbyvLcEgDXsX8Eu08Tki+7OwyN3c/wI8dHdxBWA2nWC5zCa2w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XTeQRIHp; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::f48; helo=mail-qv1-xf48.google.com; envelope-from=325mqawkkc6qveqceowlmksskpi.gsqpmryb-ivsjwpmwxw.sdpefw.svk@flex--ramyakshi.bounces.google.com; receiver=lists.ozlabs.org) smtp.mailfrom=flex--ramyakshi.bounces.google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XTeQRIHp;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=flex--ramyakshi.bounces.google.com (client-ip=2607:f8b0:4864:20::f48; helo=mail-qv1-xf48.google.com; envelope-from=325mqawkkc6qveqceowlmksskpi.gsqpmryb-ivsjwpmwxw.sdpefw.svk@flex--ramyakshi.bounces.google.com; receiver=lists.ozlabs.org)
Received: from mail-qv1-xf48.google.com (mail-qv1-xf48.google.com [IPv6:2607:f8b0:4864:20::f48])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfs5C336Wz3cGK
	for <linux-erofs@lists.ozlabs.org>; Thu, 03 Dec 2026 08:55:42 +1100 (AEDT)
Received: by mail-qv1-xf48.google.com with SMTP id 6a1803df08f44-9213730b07eso220380046d6.1
        for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 13:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796248540; x=1796853340; darn=lists.ozlabs.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HO2oBYnnyu8IqKVJFEfhBU+TE+M04WC5M6+vSJv0nNM=;
        b=XTeQRIHpEMBX63u+fq4vUGvZfmCtzFFq5unLcx8jlxduXZIsmXslpMddnVpxG5JtcI
         cN6Bl7FGFE5YJpKZPL5KWuR7DqSi7MMNacyqEmRng0CWW/rKxALeNycjWlWfgjlJ6Hmg
         bIrbIB/YBvqsvRxU5Q+BHQYzh+XqbFT+AL33XIfIKXIWfiKPjY+jFs0K+0PSzCRgI6OH
         8inaKWHrEKGsawgSW2LxnXVfY97TSkxdIZhZRJnTIHIbGwUYqlsLSFG5rNqy70jXchW7
         38kUkufG7dNJCcSKMNzvBgMhAnMfNVcsE5qqa9DOG8SYw7eParjxLSuuYbGW8A4GcMwP
         xalg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248540; x=1796853340;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HO2oBYnnyu8IqKVJFEfhBU+TE+M04WC5M6+vSJv0nNM=;
        b=Z6a5SIT8ez84qq5dXV1a21hPBPbxroivdaZQSASvtfIeRLNv0e72MbabtUgRgLE8EG
         lxsFgRgcL7tf/xGfYeMfhOsfWwouBF8O05Rn7kEkylONAVBcdewdcVqh/tdf73XM/O+3
         a3LG87w/bTqVG+sHLgSepbY+G5wuatP9XIBxqvuUIV2uPuZq4ls9vT48LD+x+VrK3Cr7
         O693LDclPoIk+R8fgPPBjKPpaD/YYYvvbJ30Xon92R3JA/5rFFCSR1Or2dO9bQyRYh8+
         t/1v3z9d8iuwzGrfHzTwBek2iD5UPyiCBu3kMoE58s9NyW/fXS/gidBor+2JlRI27BPf
         jUrw==
X-Gm-Message-State: APuU4Z948mrmLS6sVmB/aIx0l7wdjZgdInU2Y+ZX2tblv9xW0HU1EH2u
	a5JxadzabGMAX/2WANErzd0CFJEiAp37X0snZb4kMFapJceBJiThGgGHqdaTMA+Up4yB0P3XzHs
	0mj01mXOZ01VP+rOXwQYgKDrElRfXoeqUmQGeo+kRkunXo+TBoFopd2A7MBHxSsO+H8GvliPv8w
	tVCYRckrKmlTPA8FY+v+uQjSRdVW2xpVoQUSH9Ffx19vnyHF1L+jLiO6k6eh+1
X-Received: from qvbcp20.prod.google.com ([2002:ad4:4af4:0:b0:920:f52c:27a3])
 (user=ramyakshi job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:27e3:b0:921:26fe:737a with SMTP id 6a1803df08f44-92134a8b20fmr803472816d6.35.1796248539545;
 Wed, 02 Dec 2026 13:55:39 -0800 (PST)
Date: Wed,  2 Dec 2026 21:55:31 +0000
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
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202215532.380967-1-ramyakshi@google.com>
Subject: [PATCH] erofs-utils: lib: fix misaligned word load in erofs_memcmp2()
From: Ramyakshi Mallik <ramyakshi@google.com>
To: linux-erofs@lists.ozlabs.org
Cc: xiang@kernel.org, Ramyakshi Mallik <ramyakshi@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If both buffers have the same misalignment, erofs_memcmp2() first
compares single bytes until it reaches a word boundary.  If those bytes
differ, it only breaks out of that loop and then goes on to read whole
words through the still-misaligned pointers.

The returned length is still correct, but the misaligned load is
undefined behavior and is reported by -fsanitize=alignment (e.g. with
`mkfs.erofs -zdeflate,6`):

  dedupe.c:33:8: runtime error: load of misaligned address
  0x7f86a9a5a025 for type 'const uintptr_t', which requires 8 byte
  alignment

Return the matched length as soon as a mismatch is found instead.

Fixes: 281c097dcfe8 ("erofs-utils: optimize dedupe matching")
Assisted-by: Gemini:Neon
Signed-off-by: Ramyakshi Mallik <ramyakshi@google.com>
---
 lib/dedupe.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/dedupe.c b/lib/dedupe.c
index b242f7d..073ad69 100644
--- a/lib/dedupe.c
+++ b/lib/dedupe.c
@@ -21,7 +21,7 @@ uintptr_t erofs_memcmp2(const u8 *s1, const u8 *s2, uintptr_t sz)
 			((uintptr_t)s2 & (sizeof(uintptr_t) - 1))) {
 		while ((uintptr_t)s1 & (sizeof(uintptr_t) - 1)) {
 			if (*s1 != *s2)
-				break;
+				return n - sz;
 			++s1;
 			++s2;
 			--sz;
-- 
2.56.1.911.g883d8bcb20-goog


