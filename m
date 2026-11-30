Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 488CB606A330
	for <linux-erofs@archiver.kernel.org>; Mon, 30 Nov 2026 22:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=Xc9gn6no
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jddV73zCxz2y2T;
	Tue, 01 Dec 2026 09:09:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796076575;
	cv=none; b=St/XL9k83KNjHrz21nRmDr5YaKn8bA7VuuqG6RSI7LuDNPAlGgpZPOz5cqTWksHf/DUyvj9w+NiasmbTx/1ypOxHXzhiR/1durAQjtbBNBThhN5kfgEPsr2O4jzPxq47pLFGDsm1gBAaJycAYGF8HA4CgsEGNGP5aBUt+pZyPMW0PiWMMFGoUbrqF67B1c7gUIDRKX0FbLwmX7NXHBkXFcwmytPjz4ba+G+QH/nkmcHp3GkOT8cyLgLBSB+QseaAPutB2tbN4cHPMoJNNoFB1vuM4Wn/xn/90nb0xkOvoib1INLlPfE+oMviqXQtkhTxxDFXslUcE220QT3/Ow0QuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796076575; c=relaxed/relaxed;
	bh=CcaB5amkygGCHW2+FsT1GazVvFaOWu37g00I9p9O664=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=c8G9u3yEsOWvigXHjrCZT6CHX4aF6n1eeAPIK7vFq/Z+D+xWjZK/AWvvMHIZFR/zL1MCOrzUA8evhlRwD18D3zNVgn8zHu2Uw3dmsJop7jhfl8Q6xR2ksW+Ed9U9URWkmtzpYZlA42zH0AsNAa0kBxTighIPS62473jzfAYuPdZ/koQEZrZoC/8l/0rFZSqsAC2zw6M3Aus6BfvlaH7x0T3f/8JPp0lKn3+5Rz6Gkx5a4iI/cl13g4qCvcUvMoUiXC+bY2dvQ5qHGqc5Ny5mmv/FaywAotQsjlcU+miHDGMSAXW6h9hI2BodepNNF8Z2vnaH/vuWeKv86X9NauAWXQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com; dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=Xc9gn6no; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org) smtp.mailfrom=docker.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=Xc9gn6no;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=docker.com (client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com; envelope-from=xiang.gao@docker.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com [IPv6:2a00:1450:4864:20::42c])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jddV54y1Wz2y2R
	for <linux-erofs@lists.ozlabs.org>; Tue, 01 Dec 2026 09:09:32 +1100 (AEDT)
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1332045f8f.0
        for <linux-erofs@lists.ozlabs.org>; Mon, 30 Nov 2026 14:09:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1796076567; x=1796681367; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CcaB5amkygGCHW2+FsT1GazVvFaOWu37g00I9p9O664=;
        b=Xc9gn6nomV3rKrr4zn9t7zl3wFe3P9skCBCpgThzvV3xCQKGl7G7UTOWHYlNJkDeDU
         u2i4I+MSZ+tBrfyl27y2HEYnUekplYyl2ureYUkaloW8w3cMsSxEgBTlGJRnzv4e5mCK
         iyiRgQWBgHxWPiBy34nVJCwMu/IydcoYH19R29WlOALlxZZcQiqOh3k/XD9gLCvFFGPX
         C4hIqH3F695K1W8PE7MRbIYQH2VA87idUSMLyZzqwYeIKGJyLuMVabLuFNDWKt04iWP6
         8AO5qXjko4GpyBvx8LfgZxt1axB2QGfp+ZyXLFh2T9SdanHmooznr3K+GSVhhy2ell+J
         NENQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076567; x=1796681367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CcaB5amkygGCHW2+FsT1GazVvFaOWu37g00I9p9O664=;
        b=J1AUuP7gYwXyc8gVE+PkJV8teg0r+OxLNtR46O+kJLDEPVTHGa874z7asbZ6/Sa80I
         l0aVqdkCwTr3SNVk9SV64hJ46nSTr7+/DGBIVRegKMI0IKr3zZHNakrBhuIy/Ups3jg1
         EO6B/jecKrRyx/F42gJX7L5DrMjYyDslxO/Sy+jPjSbVQsUD5hJwhXaoFv8ISS1ifTXc
         7k3pxF9/McWFHBuU9QlL7Hc/J/g7/uRtc1sx0ER7308Dw3AQMLp09uswJbDY9+5kAgYL
         k1TPv9EDuIIjfdRKoLUJf9wCUokXq+lxZJKN1wbGNJMN/5TM/orDE98ZPZc2l//Tq6bR
         SoOw==
X-Gm-Message-State: APuU4Z/Jp8xc0YZs7VmchKtLfWTLMoMJeTR4jUsk1ABwu9O+TsIm53Xv
	LDZpim+fJxDvw45OB71oS0fY52JoZwd0FueJjuaCAKHtWd5SzWRVk8hzi0Nqa+iTfqADEq2Jd53
	1Nnp1xcE=
X-Gm-Gg: AZFdTZfKKZOLQTGJrAHCkcVH2o/Up/Tkj4sdoXAMbLaR49onXHG9KBLkbF2in402pc3
	V+o8YjN7upBEQxigO0kCKkK1FKSA0Q9gQJPaPsssaBsJ/ZhVaRz8rGo2AyIligtqHWSdo24KtKb
	tVTL49ge0HOmWP8yI5psIQmXvxuimkcjbUEDQsD6jJ48d8SEMuXhnXm1Vu3lwUkunu5RGW/e6tf
	YjI6YJGD5v/W0PkvsKMoml0Ra62s4z55NPIDT4vP/g6+zXXn64mMyx1Fy9WjcUpABuioSAtRe+C
	dK7WBc9N9QK6HKUqMsrg3aYeHvpacYsRrUkSahJVrifZRWaYTaLWW/guViFbFxTyHXz6MJN9tvB
	eLHnz/xNfjF/YZUOmra2ZkIaOmdMoSGw0OP4WDwkAnrGB/50WsBpKv6r3Qs2EH+Tf1q0oiiAcRB
	QwOVvHgcG44Td8ltJ51ErJ5S/BDOVZW1I3lczZjL+Ljm/clrm6QEeKORGpJHmiLE3mbuxSHeF22
	JFkniI6Jfi2uHuaI1gqA0HdbWRXgjLk2cm0HCzsKQKSZQ1nXmAHZg1s2sjhNrRfq9Hrz6PSiMEV
	NPZFI8PZ9S4eQCbrEb1HEWvBeN6iYpdEtMRL+v+Pa/sR4ZwQypwXEGgx7N8j4QmQOMw0
X-Received: by 2002:a05:6000:2903:b0:48e:d40:a87c with SMTP id ffacd0b85a97d-4aa579a8cabmr88028715f8f.16.1796076567348;
        Mon, 30 Nov 2026 14:09:27 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:380d:98fb:54a8:aef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm68585363f8f.52.2026.11.30.14.09.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 14:09:26 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH] erofs-utils: fix Libtool command length detection on Darwin
Date: Mon, 30 Nov 2026 23:09:21 +0100
Message-ID: <20261130220921.38806-1-xiang.gao@docker.com>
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Restricted Darwin environments can deny sysctl -n kern.argmax.
Libtool then leaves max_cmd_len empty, causing integer comparison
warnings while linking archives.

Use getconf ARG_MAX with Libtool's safety margin before LT_INIT.
Fall back to the conservative BSD limit if the query fails and
honor any existing cache override.

Assisted-by: Codex:gpt-6.2-sol
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 configure.ac | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/configure.ac b/configure.ac
index 24a3dd9..166b054 100644
--- a/configure.ac
+++ b/configure.ac
@@ -43,6 +43,22 @@ AS_CASE([$host_os], [mingw*], [
 ])
 AC_PROG_INSTALL
 
+dnl Restricted Darwin environments can deny sysctl -n kern.argmax.
+dnl Libtool leaves max_cmd_len empty when that probe fails, so numeric
+dnl comparisons during archive linking emit "integer expression expected".
+AS_CASE([$build_os:$host_os], [darwin*:darwin*], [
+  AS_IF([test -z "$lt_cv_sys_max_cmd_len"], [
+    lt_cv_sys_max_cmd_len=$(
+      arg_max=$(getconf ARG_MAX 2>/dev/null)
+      if test "$arg_max" -ge 4 2>/dev/null; then
+        printf '%s\n' "$((arg_max / 4 * 3))"
+      else
+        # Libtool's BSD fallback with its safety margin.
+        printf '%s\n' 49152
+      fi
+    )
+  ])
+])
 LT_INIT
 
 # Test presence of pkg-config
-- 
2.54.0 (Apple Git-157)


