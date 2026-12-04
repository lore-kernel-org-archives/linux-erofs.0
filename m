Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90F5606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pRCbrfhk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9Q0PMdz2yNj;
	Fri, 04 Dec 2026 19:32:26 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373146;
	cv=none; b=Hx8l9xedUj1JRH0SAhmhwnopyWAT7HqPjgi7Oq1zSX2u1P2K4iJ4HIO847iFDTlgPog/PK6Sgxa3YMMqRWPHf+F1Vvaevs9w+poEDzj6LVOqSBGFD6gAQaU4fkVM3MGaQ24CZyNVdJZR12NAwj1J53ED2qWxU116e10PZDYlM+fAAOWBvRqy/VaulknMqdFZMvRQwHGADJh+4ulwssJ3iqECeEsZi+CQunudlc8RCWKmUzwZ+hnPIf5CWuVzIYvfhgnNznT97JwZ8Jj6JJHqvTW15ZNXfvDemXu/QyMDd8yy21xg125n6VOD791WRmMPcVthXPYTCq3EkkH1AyBkdg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373146; c=relaxed/relaxed;
	bh=BnQYlE11sCUhlOAYJBLGgRngVvGhI5/4FpAKNEc2T78=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=ErdmSrQ2bzS0Fh2oD7UF3myHuqonHSISKlBF2HjVWBWye891pDe+84fv6SUIUH8v/WCXGllEfWgjavX5Ojvj84B+jPHf+ShcJ5k5EYZ0NC8ZPfyy2hEe8bxqqnPZ3MMOe5rgBgsWAfv9ZvaMBSxUrzSw7oh9/7k7Z++dFBF97azorZaG8vR4ePXo8ojRnyqXQqIdf5VsDBmjIrFdh9vyzX7u9RJp7fAG9bkB/LWDQGbLTIRCJnAd9a3sGOz12srJakcyWko6iST+1TprxU1UZXyQFqhGOjupSMUh/vqiec/mAckPWs5OO1/JnEOwa8kQGer4hrwHWi6oe2Pci8mMBw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pRCbrfhk; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pRCbrfhk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com [IPv6:2a00:1450:4864:20::32f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9N6KTCz2yMn
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:24 +1100 (AEDT)
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so4603305e9.3
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373142; x=1796977942; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BnQYlE11sCUhlOAYJBLGgRngVvGhI5/4FpAKNEc2T78=;
        b=pRCbrfhk+LZtq0Z8V/NlLuUxKOakflAhMVBhD6Kw7nqw7F52agO2ip/doqujF2wBB1
         pR8HX8pZrVGsHAl0XMZjZ81VERLthTHPQuWmwmMFmY9hcmrPwmBvIvBZNqHz7iQQX1MA
         JbTWwN3oRZ7tCiS5vV9ix2U02+5ulFFKjIZhpq5Cw2S6VRi/ifqK+sbGaq20PnzCxCSz
         YZbUXhAapK/O5Gh0snG7QaLckO8xLIxWef/ngexLqnn94p5ACE54HiBWp6aOqMGtDpCe
         HKXzvOwIEUkd2UEV2Yalj9s1b5L+MC2diF0gN4/0EHnQNSdPfwPi8i8w7YqVV7dosGIp
         E5Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373142; x=1796977942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BnQYlE11sCUhlOAYJBLGgRngVvGhI5/4FpAKNEc2T78=;
        b=IjY4k6kIw5UR06FEDfjLXEr2ig9rJCGycXXl0nkBMx2avN3gdlvy6GAhV/+GO3B+Vz
         IW+S6dc3V1tTT9ApIWT0cC0K0lyVV9kK96l3uLlRkb15cNQp83dOsXgz0//TkcyV8JoI
         Qq5j+YiIEHkY78ZDYnQUF5wbuL/zkGR1qNoVJs/2JgEXTGBnHTpZNkFFhFBXJ56iIto8
         yFEj57vmMPpKhhl98b/bfJG6nWY0iIbdQGjsCgln09c+QiRPC5IWCyH+M40fiU+PnfSY
         4DFNrKyEcB2YNUuHmniLPoXvAtX+FAxrD5pMjXUgiutKNtBXVahJdzHosXoP4yoVjV8m
         MLrg==
X-Forwarded-Encrypted: i=1; AL+hErFMjyCJ6gg1bcTi0nwujqJ0JZW6XftraQ4CtiYjW49HFK53Z4pk+PrFgwPWMMRoYMGokSQM5pC/E82LYQ==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/k0FrJ/JywxX/VTd/JLFKauUhI4wkSP4q8YDRPc68XS7Lx55XL
	mQ0GmbNam+X7i1wKhlnHenZIvtjnXdirteYwlv7gkA/9wF853LBosTa4WjuDEA==
X-Gm-Gg: AZFdTZdy0mQgHv4Y0WDKcOprkUXWCgguTbPbnb6OmDFTj1Sr45GH2kJaoH39d0l1x4W
	/s3QRXYdYOfitntJZW+P6bFr7Z5YZXnp9Smxv2sez3NXwTVouunnkd3jrxhjlLXSwSoznt7Fou1
	8sOOoZY1BkQ41aCQbhLs+BPDxn/WLsndhe+ttjQagP3fTPfikTv3rr7EOdKDx+3RQ6Jdw3Jn46+
	EV6qFN/jNxU8g8tYikCEH8N/886ThxmN8k4Rad+5YaHiZPjpBctsXoz0r5dpIdkDxiuWY+NPNY5
	ASM1S9dNcGyTS7A25nUpDDKZwAg+HzPeHst9cDky1yYzm6NpcST1ymwk7oWxuGJ3k4Xpw3+SKel
	qW5gvudp+dl21HHAvm5KosBQ+2RiIWX/Ep0Bmhwvdd+A1mJmnAPTDY5Ii1g3wTIWpi6C4RE4Tdy
	SpT9mwHV8vjJBIZljbrXbjv3kIoWFxkpeqg3MH7ZMA/EEf6Gj8LpsQP2mfO3UD8NC4M2meVASkp
	UevSjnaRLLI/wrM4X3mTYUImx/NIHj+bZYrOuRR25p+6/yy0eJ6o8hRVI2xG1tX/pNsgxGZfwuS
	arDUeOnhj5VqotN8KQWtql6pUKByyO0IGVPlbNOgcTiDd1wKmnpriZGr4WJsEx1lxZuS2Q==
X-Received: by 2002:a05:600c:3e17:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bbeb8bc0damr22718905e9.9.1796373141366;
        Fri, 04 Dec 2026 00:32:21 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:20 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 02/16] erofs-utils: lib: let threads format error texts at the same time
Date: Fri,  4 Dec 2026 08:32:04 +0000
Message-ID: <20261204083218.1068082-3-mike.malyshev@gmail.com>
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

erofs_strerror() formats into one static buffer, of which every
translation unit that includes erofs/err.h has its own copy, and
returns it.  The compression workers report their errors with it
(__z_erofs_compress_one(), for one), so two workers failing at once,
or a worker and the main thread, write the same buffer, and a message
may come out with another thread's error text, or garbled.
ThreadSanitizer reports the race when the compressions of a
multi-threaded run fail at the same time.

Format into a buffer of the caller's instead: erofs_strerror() becomes
a macro that passes a C99 compound literal, which lasts until the end
of the caller's block, so every call has its own.  The text no longer
lasts for the rest of the run, which no caller needs: every one uses
it within the statement that prints it.

Fixes: 830b27bc2334 ("erofs-utils: mkfs: introduce inner-file multi-threaded compression")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 include/erofs/err.h | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/include/erofs/err.h b/include/erofs/err.h
index 708a7b9..dfa23a8 100644
--- a/include/erofs/err.h
+++ b/include/erofs/err.h
@@ -21,14 +21,23 @@ extern "C"
 #define ENODATA ENOATTR
 #endif
 
-static inline const char *erofs_strerror(int err)
-{
-	static char msg[256];
+#define EROFS_STRERROR_BUFSZ	256
 
-	sprintf(msg, "[Error %d] %s", -err, strerror(-err));
+static inline const char *__erofs_strerror(int err, char *msg, size_t size)
+{
+	snprintf(msg, size, "[Error %d] %s", -err, strerror(-err));
 	return msg;
 }
 
+/*
+ * The text of the error @err (a negative errno), formatted into a buffer of
+ * the caller's, a C99 compound literal that lasts until the end of the
+ * enclosing block, so that threads may call it at the same time.  Use it
+ * only as an argument of the call that prints it: never keep the result.
+ */
+#define erofs_strerror(err)	__erofs_strerror(err,			\
+		(char [EROFS_STRERROR_BUFSZ]){ 0 }, EROFS_STRERROR_BUFSZ)
+
 #define MAX_ERRNO (4095)
 #define IS_ERR_VALUE(x)                                                        \
 	((uintptr_t)(void *)(x) >= (uintptr_t)-MAX_ERRNO)
-- 
2.43.0


