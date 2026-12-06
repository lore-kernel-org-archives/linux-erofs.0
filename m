Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE59606A321
	for <linux-erofs@archiver.kernel.org>; Sun,  6 Dec 2026 08:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWxD+GEv
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jhyxn5B8fz2yQG;
	Sun, 06 Dec 2026 19:26:37 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1332"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796545597;
	cv=none; b=YOfBq+ind82umFP8jObEjfxDil/3w9kclAqCRNRX9ZwmyaeIB2lu2hRNEn3jQOCyXK3lALOvmcT3eY0Xgupm+0HpC4AS3/mcWR640V0hedyk2itbVEG7VGMIcoUOWGDpouLrlgImbEcyxBJPlV2XJXutDCzPDQeDQu3n2DVXfcxWjid/Ez6nssqPoYfooNYGTzbD649bf9YEWsx5TdU1gxOtERQeX2FDUtoouUvLwKvWCvF330g7X38ywV7IZnDO+yKyevQRt6vgql2X0UijI/s7NaY0uck4RlLSRgppgAcOpKcMbY7nXJ1Nfdxn38myzpKGY3t8Th80f4Gra6aFfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796545597; c=relaxed/relaxed;
	bh=h1rrvoy1X97VcBeNF0sFoyu3TPrVY71R2nXgSkloVk4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=klB49n73WPfhKgO3/5gQxEXACMkeksghqRVBdhFzJLfQ/GRmPb1Cfb1LlOeKVAubNv6/wzUQnT5oFy3Swak+QG8KSklrw7afGmmLrixHWRfS9TAP1D2m5KFoIvBe4iRI2JmVLRB8LA/+OmrDC4s96TOS3UB6O5zvJArXTfm0OnQzIuVDvDYTHp+FGm4tgzAwdmthJNBHrMZ+D5h7z+/1wWR+eE+LHcUw09Qg/gV5yv3d9I26znK45folifY+fEik+s0QRFRcoNhHl+KuEraivv7LjCPOt8EaT0aYbpocH+usCDQ1EdJuM+4TTgmQhgQokp4NDG+XnzxSP5lV1X8pAw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWxD+GEv; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1332; helo=mail-dy1-x1332.google.com; envelope-from=kelvmod@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWxD+GEv;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1332; helo=mail-dy1-x1332.google.com; envelope-from=kelvmod@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dy1-x1332.google.com (mail-dy1-x1332.google.com [IPv6:2607:f8b0:4864:20::1332])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jhyxm61y6z2yCS
	for <linux-erofs@lists.ozlabs.org>; Sun, 06 Dec 2026 19:26:36 +1100 (AEDT)
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38747f42472so3815990eec.0
        for <linux-erofs@lists.ozlabs.org>; Sun, 06 Dec 2026 00:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545594; x=1797150394; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1rrvoy1X97VcBeNF0sFoyu3TPrVY71R2nXgSkloVk4=;
        b=fWxD+GEvypu1yXc1xj4QtsQQvu2LOn0ZISgfiTgvx9EzuqvZStpw0F+aS8XAaPZ7QG
         SX5X7rNK+JB458xAW0BFg1cruCgTc2GnnZRSNPYWOTOW8HB6Lkz9ERQITSNGEhmTkw2e
         WE/76+vVQCmdIsiCQCbmGF9w2QM0rdohFV3RJ4Fr8W36kfHc+pQibFbu9kLQfUCSK54+
         NYr0QP5lhd02Lpx6qntHOwxY/fx6Sd9F5qwjKcFK+skiZZJcx5d+UXc4Y02uzZsGo6R+
         /s4dhfnXqUDEK+kW3moDfaLSmwcuE5W9LdaH0tGh9wpb/2mVWMeaXKpYfGy0YLAkxEh1
         PBWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545594; x=1797150394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h1rrvoy1X97VcBeNF0sFoyu3TPrVY71R2nXgSkloVk4=;
        b=cICRYr0ZGckyTHOBTNg5+o+unKd4PMYzLlf7dQfiq1VHNkgM8Ujk945Qqs0UgHCt2X
         T1v2+qdMjyeKi0O2CpQOpkYZQwJvvsJuMsQ2CpzpxpLn1wKX7PKgb9+dtKEt194Ce7cF
         moAOzc+Mf5JAlEuWhFadLLSs3xJQPfEA8rLzMFGyI7pQfpPM59yzzXkr187sJaGgYr8e
         AyJZTmXMrSKq4/XMvSZaGr493nKZjHCsv9fTtYVa2E0Fx3CHq/XnHr0LOZni+t6LXUX/
         D+tPGPI0HrRXdF76Y50mKCKjqAD//G/YWlGx/+u4apAzmUMJw3Hc4S4XHWJJ4BWV54kH
         ly5Q==
X-Gm-Message-State: AB4q+uGnsVmgB0Vl1MJ9RjfvAuVQshWwOlODRj8wrPPe9P6yD79qVEN2
	NJRE3L9Ki5Mr55Wa1pjDpvNVaKwUZzOdfsnHKEdaKq0YCwML42xN9QHd6Sm7niqM
X-Gm-Gg: AZFdTZc58/jRIkV7GCtSnRDyPNx0KgK5m7GGeYcqmEQWZ0uTPOaO0rHSbvONxp82FM8
	hUvBJ0JM2eiRlcBGiqC9/G6M2DOm4UMfN16Rw7KOKKEdE2spCC7Cc5q1aKwsV2c9upJiHjNHL8j
	HI6mCdE1PLUq3oyn1yQvblqXC/P90uj4UYdd5W39H9PSFaFE96oIK86E6ZK4yWXJC+Qy7dgiFko
	ZMZ2Du49DavWt4v2ppjX61Np0lnwNdJFp+gVkxFp3cfafndkI4VFSRgIVSLtWdtSAp/ndjSgknr
	2CSrSRvkhIPRbhKfrzpl75Dq2ZvPEHh8YUcfIlGqqXnaER+nj7KfSAN1aeFvrhTUiuYTxaXNRSp
	NOtPwjUPTQa8yMlCobLgATTyjeSpm5mptQgjLZJlqmvIh7540wABYVGkwyFBbXTPz1BIplalHmP
	14lCaJ6UFYMTJIEdGCehcWB91PCFoAPa2SWkUAsp9SN+HEQLC0lz7vPImyiHe47E4JD4lT3fMGm
	oba7fzT6VTbquQrsNvwVcKbGdvJjCakvUl2w1t/1FAg7q9GJb8fCZIZBAPqWcknvLh/YtIe6gdH
	JFkBEI+tk8xw876FaUAu2IZQNKKcAlspnYMJmXSStTSodm56Y0dB0i/23hoj5P260PyURT5VdNv
	ziUtN
X-Received: by 2002:a05:693c:41c1:20b0:387:717a:9086 with SMTP id 5a478bee46e88-387717a95a2mr2248563eec.21.1796545594398;
        Sun, 06 Dec 2026 00:26:34 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8--9d8.ip6.aussiebb.net. [2403:580b:35b2:8::9d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm32644225eec.21.2026.12.06.00.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:26:33 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: linux-erofs@lists.ozlabs.org
Cc: xiang@kernel.org,
	Kel Modderman <kelvmod@gmail.com>
Subject: [PATCH 2/2] erofs-utils: lib: fix 32-bit overflow in libdeflate destsize estimate
Date: Sun,  6 Dec 2026 18:26:22 +1000
Message-ID: <20261206082622.2823236-2-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206082622.2823236-1-kelvmod@gmail.com>
References: <20261206082622.2823236-1-kelvmod@gmail.com>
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

libdeflate_compress_destsize() estimates the next input size as
dstsize * m / csize too, so on 32-bit hosts it wraps the same way once
m reaches 4 GiB / dstsize:

  $ mkdir dir; yes abcdefgh | head -c 3000000 > dir/f
  $ mkfs.erofs -zlibdeflate dir.erofs dir

makes no progress in 60s on i386.

Do the multiplication in 64 bits, and clamp it to r - 1 since the
quotient may not fit in 32 bits either.

Fixes: 073633e09cb5 ("erofs-utils: mkfs: add libdeflate compressor support")
Assisted-by: Claude Code:claude-opus-5-5
Signed-off-by: Kel Modderman <kelvmod@gmail.com>
---
 lib/compressor_libdeflate.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/compressor_libdeflate.c b/lib/compressor_libdeflate.c
index da39e35..ada27f5 100644
--- a/lib/compressor_libdeflate.c
+++ b/lib/compressor_libdeflate.c
@@ -76,7 +76,7 @@ static int libdeflate_compress_destsize(const struct erofs_compress *c,
 			 * Estimate needed input prefix size based on current
 			 * compression ratio.
 			 */
-			m = (dstsize * m) / csize;
+			m = min_t(u64, (u64)dstsize * m / csize, r - 1);
 		} else {
 			/* Doesn't fit */
 			r = m;
-- 
2.55.0


