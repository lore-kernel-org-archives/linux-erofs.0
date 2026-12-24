Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4813606A31A
	for <linux-erofs@archiver.kernel.org>; Thu, 24 Dec 2026 02:06:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aqrln.net header.i=@aqrln.net header.a=rsa-sha256 header.s=fm1 header.b=Li8fXSDn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bzhNmwNN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvsg80gn5z2ySH;
	Thu, 24 Dec 2026 13:06:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798078004;
	cv=none; b=DnYlXScC02rg3XXrkMlbSNWzXlHuu+xHT4Kd2cQIygC3h+4zJ1GOWU+OFYHZ9aQFqOYa7NEi+t1cHeZq5bqxFMF07l1ECbArFP0kmB4ECGQvNEFBDy25q/A/ceoEJQQjaw6diTJZWqMkz0HLuPYHH7AyE0yrKcc/hPyAZjXDxo56Vvgi1/2NbuzUCujUhanU4P3w83eMujIlfcxgBHESSaTS99/I+SAGjh11nZmtdR1CTWR0NJbi3A3a+yQ0gXmriTxiioj+Tu0yxHocku21BRYsRlyK2PjjXtEaxz1dsDs7x2eHgL2UAZDarvqK43C60TnFQNdWAGJy859T/eb+ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798078004; c=relaxed/relaxed;
	bh=nHqRz9zuYfMU250r//16JSUPFjr3/uIxLF9yvk43JWs=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=gyNz44kDmQrrdqOjzxldfoKwWjy4itVjGSFnFrH7GmTPi04VS3B8Rr+ugfVx6iPmkNft1KRArdJc2YNJuQkbIPvvAa7dmtYY+PtkIFmViKXUTx8JVFB0/+RRSoCqWbLQK7YCf5d+z226s8DG06c5JcknKDYdSqd/6zZhAVxEpGmFFwuXozb5Q1HwCapzCCgLlKnK8Gmz5zvGecNHYonuO1Vj5nwU/DBhyXthtEn1Rcbs00Z2JafP16+BIclbu3IYEYPCqDZgDao5Pq0Hd1mLfpIcJe9wECtwxhD0uKt/PhcU8NShwhEIlbCRnz0rHKNUx5VsIpN5PACN10fEvbGJxg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=aqrln.net; dkim=pass (2048-bit key; unprotected) header.d=aqrln.net header.i=@aqrln.net header.a=rsa-sha256 header.s=fm1 header.b=Li8fXSDn; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bzhNmwNN; dkim-atps=neutral; spf=pass (client-ip=103.168.172.148; helo=fout-a5-smtp.messagingengine.com; envelope-from=alex@aqrln.net; receiver=lists.ozlabs.org) smtp.mailfrom=aqrln.net
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=aqrln.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=aqrln.net header.i=@aqrln.net header.a=rsa-sha256 header.s=fm1 header.b=Li8fXSDn;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bzhNmwNN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aqrln.net (client-ip=103.168.172.148; helo=fout-a5-smtp.messagingengine.com; envelope-from=alex@aqrln.net; receiver=lists.ozlabs.org)
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvsg55fxGz2yS4
	for <linux-erofs@lists.ozlabs.org>; Thu, 24 Dec 2026 13:06:40 +1100 (AEDT)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id E6955EC00B8
	for <linux-erofs@lists.ozlabs.org>; Wed, 23 Dec 2026 21:06:36 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 23 Dec 2026 21:06:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aqrln.net; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798077996; x=1798164396; bh=nHqRz9zuYfMU250r//16J
	SUPFjr3/uIxLF9yvk43JWs=; b=Li8fXSDn1b4mD4vv3OXlVhlbbjWcHIZSVbl0c
	a8hI1zCc+37oTneKxS7wdV8V/qxhq+qtZdFDnldfey8aVW4qi0y75qymQFZph6+3
	B01OABDiZ+GnMGCqHzE3YH7dIafIaj6C7vFKSVvOl0GLb06150N7r5cCvlf7hjBV
	Ki0apLDIt2XUhFxh6zkThlsc7ktOV+q2QIgUyS5un7Laul7uG3MYDfJ/jiGkfZ0x
	KGPyxGFwoudfSJbYogxv0Vxe8mc3ZI7e4c06sYjUGtJCGm+MxxGOCjOiHUkKOdW1
	e1ppiWa8ofwCzH78GeF8PgQYSbjDNFFgeT7yHCc2dO9eQ4W0w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798077996; x=1798164396; bh=nHqRz9zuYfMU250r//16JSUPFjr3/uIxLF9
	yvk43JWs=; b=bzhNmwNN9G4H19bvzIZgP/c7xPzwLZr/HW8z85xwKfoE8dL3AQN
	mqD+lIP+hBvCkos2LRaGv5nFyhI1rZ3isuYAWZlBHBNJ5J+IdE7DMjktXQgaVhdI
	DZ9vJxib6faFjTHzgntwZ/p4tiKgoXlfoH7+2zEeytp6EajePtMMKmXuq30Wnuzm
	mzjY0hdYdm2rkmECgdofNZtBYU5ckWPlo7WvG/IggCUpm9GGolUUMpZruVPGCNNd
	UZOQj31colYVrodZJXqm1ylYvpEOzCWiJMv3B2tZJWpVJcpDxmdkObov3A6gaVlt
	8TLgGQbn6wAN44xxaVib25Y60VGwkJPOUaQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=aqrln.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798077996; d=aqrln.net;
	mf=PGFsZXhAYXFybG4ubmV0Pg==;
	rt=PGxpbnV4LWVyb2ZzQGxpc3RzLm96bGFicy5vcmc+;
	s=fm1:rsa-sha256:kJ9aGpnb3trBDdp2tHnzPmV8eBy5FIFZzk40DO0YHMHOIAU
	YlHdI/17jS1ovBqJEbLJqtL7vo/m1BGVexg+EBshy22VjAxn8cNd0MSBIG1ssISW
	YUBIObpt07GqT1kkvM/T7pDbgBDed3P4kFR2MGJFl/0665MEcUD5L8uEr64Ab0aZ
	5pC+8Xz2ltNc70mfX99XY0dnXtVg98C0UyQI+gFf0puQ1AE/Rw/JPdFDsNZ/UkZ3
	Eu0/BFjm1Mzu7PVscX0DItV4mOxZeg7Ys+7LNj7+15AOKxIJTnjnWMUNUS55C1aX
	xE1VL94/p5at7jhSnHXa9ERMkOu6S5ue/V+CoRQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:+S2mOU9vi75HPnsJy5i3hv7dE4ajNsY9vxzHme+alxo=:TCDdjVv7cFOpUdBvVZ9EIsdTPTgRKJe1oqLamh/65iE=;
X-ME-Sender: <xms:LH4sa3dD5rHf92kGaq1Yrp99mcaSsjD5OBqx5V4svlyXvqRJ-M66Ag>
    <xme:LH4sa0qbLbVMcvD5HpdAY3Z0BLE7-GvDQcRhajur-qEm0ZR9bSovXbmr0JuCr4cLR
    35lFHb_CALMuhRdS3QQWW6twZ7YNhqovxOAXcoWM4VIeQ2eY69VeqQ>
X-ME-Received: <xmr:LH4sa96ipaaQ4nTM7C8Mw9aJtS0fMpjMdiP1n8HLEk-cA8LGJ5roT-uoB5CHVBHZZt5jfwk>
X-ME-Proxy-Cause: dmFkZTGFlTLWK4A7uiWNj7i/CyjAgetchzgAB/b6qQle08EciCo0f6SxqDpjUndGOpOMwL
    BDa4Hi2O73P/BQkA2228kbIYf8McPKULXrJN9jbkcO8AeeHeSz61W/4Vx0gzBUs5TJdbv+
    zemEzbfx9d5wX8z+U2lkAQdr9rEiEE9k+x9pcioHvlkfh2afFO8nJsVN4hIuWPzrcdNDHv
    xn2IQR0rw1uPYon1ihkj3pD533dvhUD0h3zBWyjcX5MZN7tn5eXiaYb+jOGf9wcHRcLjDI
    gA134cj4eMz8Be0qSuksZbNeWr54COhZ8inktlQ22XKZjOuLsbDDBK5hQRaa9IuzPxOuli
    BceZYZ7SqqThmvH8R6dFDE6TbpIu3UcSdyuAyUdwVRU306fMP3VKwlfFGtWxUD9imfBqAY
    2Otk4m01mU8I/ooaBuUhu7AtiWmRIt/cYKLCGQhNItA38nZqNZh6L3ainKepWx8FEvy9GM
    42WIWxYVs3c66AZnpOEwEQMIyjB+nbl5tGTnvYAjyaUy8qSfwAbEFY94gzghb6+hMrIgqX
    BN8XhVZ9DRvrHX3ZjA46NXr7IBCnb8yR5wONln5oLo2EtqVmX2Np42wbchIO/dzi9Ijduu
    dEeVlZ06qHIQj53i+IAuCp+1/pXY/xVQ+UzkpphOMPGfuEYzO+aZdBtHRIvQ
X-ME-Proxy: <xmx:LH4saypQTFaR8n86Cp4DxrIQvqkuivVwjYCZ5Gy8Gp4Yga8GFaDk1w>
    <xmx:LH4sa3hZnQtzP3-r01YsqQlhgjqgbOMstfPav2f03rvRZ7u_ZkB7dQ>
    <xmx:LH4sa0JpkuVpeDAo6LZfLG8387qSxydX72VXQllzpEygcsi6sjmAng>
    <xmx:LH4sa_Amk_yxKAvZxDr04OETMxW7izg5eWYBhhSssmcX7hMBCBTicg>
    <xmx:LH4sa5JQM8waVKG2Yvu3FLDA74KMsf0SKqgNdJUsdU-SHIFtS4USKTau>
Feedback-ID: i5f014983:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 21:06:35 -0500 (EST)
From: Oleksii Orlenko <alex@aqrln.net>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Oleksii Orlenko <alex@aqrln.net>
Subject: [PATCH] erofs-utils: lib: fix buffer overflow in erofs_update_progressinfo
Date: Thu, 24 Dec 2026 03:02:38 +0100
Message-ID: <20261224020237.1441209-2-alex@aqrln.net>
X-Mailer: git-send-email 2.56.1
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

erofs_update_progressinfo() formats the string into an 8 KiB buffer on
the stack using sprintf (and not e.g. snprintf). When stdout is not a
tty, erofs_trim_for_progressinfo() can return strings that overflow
that buffer.

Print the string directly into stdout without the intermediate buffer.

Fixes: a134ce7c39a5 ("erofs-utils: mkfs: show per-file progress")
Signed-off-by: Oleksii Orlenko <alex@aqrln.net>
---
One way to run into this that I know about is by using
"mkfs.erofs --tar=f" and piping the output when the tar file has PAX
headers with absurdly long names. I'm not sure if that is a bug on its
own and those should be limited to PATH_MAX but they currently aren't.

Regardless, the intermediate buffer seems unnecessary because it's
possible to vprintf to stdout directly.

 lib/config.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/lib/config.c b/lib/config.c
index 3470812..d72d4db 100644
--- a/lib/config.c
+++ b/lib/config.c
@@ -155,24 +155,22 @@ void erofs_msg(int dbglv, const char *fmt, ...)
 
 void erofs_update_progressinfo(const char *fmt, ...)
 {
-	char msg[8192];
 	va_list ap;
 
 	if (cfg.c_dbg_lvl >= EROFS_INFO || !cfg.c_showprogress)
 		return;
 
 	va_start(ap, fmt);
-	vsprintf(msg, fmt, ap);
-	va_end(ap);
-
 	if (erofs_stdout_tty) {
-		printf("\r\033[K%s", msg);
+		fputs("\r\033[K", stdout);
+		vprintf(fmt, ap);
 		__erofs_is_progressmsg = true;
 		fflush(stdout);
-		return;
+	} else {
+		vprintf(fmt, ap);
+		fputc('\n', stdout);
 	}
-	fputs(msg, stdout);
-	fputc('\n', stdout);
+	va_end(ap);
 }
 
 unsigned int erofs_get_available_processors(void)
-- 
2.56.1


