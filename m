Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDF2606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCAdcZeg
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9N6j47z2yR1;
	Fri, 04 Dec 2026 19:32:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::435"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373144;
	cv=none; b=XNq9KVHxkCRJfQT+UU1MNDPP/Vzp62cfZOXphlq9b5GA+4Ut8BKWllypjZ1G8FAK24hC0L4F+oyZKTY6bpC1JgGHLtIurv743WFNL8n22U0kS7WKAOxjx5+7dG5agSPKePuRry7GjDudeeZnvFnkNQaIPSZUshz8nKcWDbryr0PiyzOktqhm/Cy2S4PWy2VkVQte6DvPB2vw0UwlFGwPhqUtG0K3L7aMT/bFpJ4D9UYoOjTMlURu3m4I9e65TkjjZ2jWMMQWmaieQBkvuXt/L6f9kxWDutBbf+QmXGWyyAMwlBPZ6efvVKWMCXYV8YWiRISvX3jELkQlVAFL+m28WA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373144; c=relaxed/relaxed;
	bh=neP6Bof8hV7g8JSTZusSyJQhxBfdPjhv0nxHrL0JA8w=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=h+hH0+HeuFiQ7ZQyOpKEKNE26yG7a2KiZzeJma0S1XODNRH2gH2BCwhIxdQhHkvkPHMs3Rx6nXF2WiyjSgWI13Sz97b4/GOzZ47xDf9pXmPsSZaJBIjavPqAJ9hsBlWPUueV6IDaP1k6i1Hjssw25PQ/Tmiigkr/3tIwHE47vD+3+aj3Jx/R11AMjVqDpaMPhBbIdUet4hfkMRnN1VYe6Kb0oZJho+ZfvGxcYSNIGuZHD9Fg/EXGX4Yk1uYgelI03w84/HaKkkkFljlgvOVEyAslKn8f7d1gi/QBan1Tdoz7G8fUg8XipqdT2Vx4+xa55q+FT03z+aXfhc4/yy/6Zg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCAdcZeg; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCAdcZeg;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com [IPv6:2a00:1450:4864:20::435])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9M694Lz2yPq
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:23 +1100 (AEDT)
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so612932f8f.0
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373141; x=1796977941; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=neP6Bof8hV7g8JSTZusSyJQhxBfdPjhv0nxHrL0JA8w=;
        b=oCAdcZegJWRtJA2MLlDcfVZ9Sh7U7TUqbIiZD26lygWJSWPt30D6gt6WJ9/ZquyhN7
         AfMw6kEpRC39QtKJt7xNhA5zBitwgNLD7ckS2ZM27sTPvvltsHTsHHPGhG+4EmUCuj6c
         AMaagLU5YbjhCb+GnRX6V5/QUldR+S338cl5b+6LHoAEYNVG0FS6gS5qz2ZlyqGY7K9z
         bPdDOlcECXC89gSVzfQAP7JVa1YBgfTtc7xQXXfJyX8LSBW1d36pTYmIRPHKUCdFScAn
         5uNI07+MT7flZBkPNEB7e1/xnJ30jVKaRwJP/y3gpufAC3F92fc4T89y6NiUqWCjWhEL
         iHqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373141; x=1796977941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=neP6Bof8hV7g8JSTZusSyJQhxBfdPjhv0nxHrL0JA8w=;
        b=LKjH493q65KNQagne2jb8eQYi0kz6jKbszyWhKRT3tMJre2dWC+kTKTO1nqzFP7tYf
         W7Tu3WGp8t88mIiCOtiH2bHS8PLT47VnvqmZfk2CXm5dz73F6gdICTlg6kW7xbRT+n2L
         DFut6Yk49ZL1Jm3FnfKfLd0iXN2iGekCTK4v3e0czgstzjXifilg3QUJh4Ia9NQAkhth
         47IBaHs6E2eiwqLVjfRyxGhEtk9xQIj6brIlhQmx8V0D9YAlrB5zND318g7X2eR3YS6E
         5sW1XjtjNKlqIk+f7DMkzulzNtik+igJ6Db211NJialAExWFjgM21O0F7Two3uy1Na8d
         4vfQ==
X-Forwarded-Encrypted: i=1; AL+hErH7GwkitNWPp87BoqGEEIHzIXzVevHNCDLDnE65FKo0qM/D7aajoC7AetO20HCzFJ1B0P79MEpugu0S4w==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9Vh6CnfoMtn2vK7eKKd7vfxi9Ac1R4SbOp/IB6kOtumE3hU2nH
	J21hMausRdlfCzJFm5eFLPebfaZo2c4kFFOCE/gq4Xj0UhTl9WXJoR0H49WCJQ==
X-Gm-Gg: AZFdTZfkJlOC2ZXRWzY7mGodQMAdcQ8QIt34MwL82yiIn2JOFVvcZgwb3uMOIPLvSkb
	mlCM2kZnk/zsJ2EpNWUGhqJOtsR2NY3aOyuT36fkYeL4Wd40nZ6KWDOQqMt/JH/EQw/QdMoevDA
	vTWFaJ6l1zmHoXSzq9TnRrVo+s4PWhJ+rrDqqeEn856/eTGBv6x8G/iewxle2qUhHq/TrDRWVlg
	stSR8ZhNKkt3aZVo6XbRfwvn33UAqOFQ6ZDWWOWHvbCf80FISUHxyyrgGqgKuygjHkXjJgA9iAM
	pDimag9sFADimslEgV3u2JS0njKO9jgek0ckT/jV/jpUkuxwfXAjPf0Z1RbEA6OwWUHVjEFkrjL
	+YSDqA/2nyLrcUe/SBWS/3x3xdUChMDjnYMKkwr4ngQvFO7QfODqQt4nzABDJembGCXBRlQ4B1R
	lc0rNQBxfqhzfHD+N6r1e90fE77BhLqYU+1/6u0y7NrItZXkIHQnN5Ne4gB0tDHSqEAI1OQWci+
	IgZ+xbCT1RR0UgD3gJ+oDnlTjyULPHbdKGHHrlpwgrMUPXy0a8+8cFR3i4pYI7Q6r168UnQuHVZ
	O+gJYcGyrzWVO2Uh3hUNm2vHdKdrVaBRupLp5noYfegIjnk+eu9AupLtjs6wvn1JxTjFuA==
X-Received: by 2002:a05:6000:29c3:b0:4b4:55f3:a7a3 with SMTP id ffacd0b85a97d-4d1ebd9649emr1634969f8f.45.1796373140684;
        Fri, 04 Dec 2026 00:32:20 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:20 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 01/16] erofs-utils: lib: set the lz4 distance only when it grows
Date: Fri,  4 Dec 2026 08:32:03 +0000
Message-ID: <20261204083218.1068082-2-mike.malyshev@gmail.com>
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

The lz4 and lz4hc compressors store max(lz4.max_distance,
LZ4_DISTANCE_MAX) in the superblock info when they are set up.  With
multi-threaded compression, each worker sets up its own compressors on
its own thread, after the main thread's compressors have stored that
very value, so the workers race to rewrite it.  ThreadSanitizer reports
it for any multi-threaded run that compresses with lz4 or lz4hc, such
as "mkfs.erofs -zlz4hc foo.erofs foo/" built with -fsanitize=thread.

Store it only when it grows.  The main thread's compressors are set up
before any work is queued, so the workers then only read the value.

Fixes: 830b27bc2334 ("erofs-utils: mkfs: introduce inner-file multi-threaded compression")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/compressor_lz4.c   | 9 +++++++--
 lib/compressor_lz4hc.c | 9 +++++++--
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/lib/compressor_lz4.c b/lib/compressor_lz4.c
index 5f3530a..9fb473b 100644
--- a/lib/compressor_lz4.c
+++ b/lib/compressor_lz4.c
@@ -32,8 +32,13 @@ static int compressor_lz4_exit(struct erofs_compress *c)
 
 static int compressor_lz4_init(struct erofs_compress *c)
 {
-	c->sbi->lz4.max_distance = max_t(u16, c->sbi->lz4.max_distance,
-					 LZ4_DISTANCE_MAX);
+	/*
+	 * Only write it when it grows: compression workers run this too, on
+	 * their own threads, after the main thread's compressors have set
+	 * the value, and must only read it.
+	 */
+	if (c->sbi->lz4.max_distance < LZ4_DISTANCE_MAX)
+		c->sbi->lz4.max_distance = LZ4_DISTANCE_MAX;
 	return 0;
 }
 
diff --git a/lib/compressor_lz4hc.c b/lib/compressor_lz4hc.c
index 073e330..8be7c9b 100644
--- a/lib/compressor_lz4hc.c
+++ b/lib/compressor_lz4hc.c
@@ -42,8 +42,13 @@ static int compressor_lz4hc_init(struct erofs_compress *c)
 	if (!c->private_data)
 		return -ENOMEM;
 
-	c->sbi->lz4.max_distance = max_t(u16, c->sbi->lz4.max_distance,
-					 LZ4_DISTANCE_MAX);
+	/*
+	 * Only write it when it grows: compression workers run this too, on
+	 * their own threads, after the main thread's compressors have set
+	 * the value, and must only read it.
+	 */
+	if (c->sbi->lz4.max_distance < LZ4_DISTANCE_MAX)
+		c->sbi->lz4.max_distance = LZ4_DISTANCE_MAX;
 	return 0;
 }
 
-- 
2.43.0


