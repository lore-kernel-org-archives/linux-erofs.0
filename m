Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B47B606A31A
	for <linux-erofs@archiver.kernel.org>; Wed,  2 Dec 2026 02:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MJa4Ehv1
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfLZf3SrZz3fF2;
	Wed, 02 Dec 2026 13:00:58 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::330"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796176858;
	cv=none; b=Xo3p07NOzZ44S0gbca5i+W9nCrU0Dc0zzFqVY1aY6hUstOzx9fPjh6gZs6cr6kY3tB1KxH0AJWTBRbnq7Ihfm9uv83nBIdPyGGbPC1qwiOK66LpWFfparHx83LghUus2CERc8Z2FxDQjQIyXehp80XSETuh/cW/6PiJcmuqRaLv6nrm2Bu5O/Yq5asJAobGA866DQPsoFBwaxHXoUDeQk9380f2FXkYm6HRpI+OvjrAqJhmctADoCrOPGZc79prD+1d0PITXOAAqHr6+hJm/h+BeXFLLAf/E0TKJQQXvyZW5cAZvbXQp9oh0YuEUOmQMT75GQ8BLUqjZzjXdDWJjOw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796176858; c=relaxed/relaxed;
	bh=qJ+uINFcOBkiRuqTiC/6/gYVN6k7WXb6dBpZbjgmo5o=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=FzGecxYB6Wvt+sNf7R4a6bJWna0jqQGF7yhl8AWIiSOPGTYIhYwGHigL9V2MxX4M1j9C2fogHsadTv3IYIBRJxNRPVY4yE63Ew9MKcniujb05c8g88aIOWaT3iH+y8dVxXmhESj4TgAb4h8dBeCdRFWurVAYMPSL3Vnc8fz1yOTYMR5QCH3giXlwTQ7K0TyK8RxyV1EhZFkY2wfSRt/+vng8p3ykmlM5/Tn0KXOP7NaQFHV7eOd5zLubH0PVqNm7s6NeaG6nH2RHXFqiWL/bbHL2d+LPVK4/zH08w/GUxm7ki//e7wR/PqzWKDFbFbndceb84qri42SR/dUoFkIj4A==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org; dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MJa4Ehv1; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com; envelope-from=uekawa@chromium.org; receiver=lists.ozlabs.org) smtp.mailfrom=chromium.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MJa4Ehv1;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=chromium.org (client-ip=2607:f8b0:4864:20::330; helo=mail-ot1-x330.google.com; envelope-from=uekawa@chromium.org; receiver=lists.ozlabs.org)
Received: from mail-ot1-x330.google.com (mail-ot1-x330.google.com [IPv6:2607:f8b0:4864:20::330])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfLZd2TZBz3fD7
	for <linux-erofs@lists.ozlabs.org>; Wed, 02 Dec 2026 13:00:57 +1100 (AEDT)
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-8470d7d430fso6157728a34.3
        for <linux-erofs@lists.ozlabs.org>; Tue, 01 Dec 2026 18:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796176855; x=1796781655; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qJ+uINFcOBkiRuqTiC/6/gYVN6k7WXb6dBpZbjgmo5o=;
        b=MJa4Ehv1RKL18pI4YD6SNkwIYCNRC71ZQNbfIVQPiIU/Gj2jyos4raUGNkgc53LGLr
         9gePLWdGAToDHW/7hDuIRBvQOqcwSgJXRBChIF2tYZCOI/3BflntyIbJMXVNmY017rUt
         HV5UiFpp9TtMOK+leSSoW1wQvy2saeadi/Lvc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176855; x=1796781655;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qJ+uINFcOBkiRuqTiC/6/gYVN6k7WXb6dBpZbjgmo5o=;
        b=EtRa9TIaHeOtSKFuNj3YEAITyLLcIhNRa37rqQg9eiJd4YPmO6oEqY7YxgV1/uXKOm
         WVjgeDps4dpCCOCbhCaZ5EZJu0q23I+rXh3nMWgnjHcYPPeFhCUzLF4oWs7Do3/oaf0V
         si1oXrYUECIAQnNaup1UDifN+s3AfiYXmAOPxgX9BwPwV9655OvejWet0mYPGZI0tfE8
         ZqFSz+XadqRVk+q9fXb+excyVBOgfv9xk6gIeOVyxe6InOdEfyMLNMAI4AruOuYv2loT
         1TnlM8we96xdk9IiXHDDJnt/V+bnRyjZXcZrwSuCu923J6urqpH4Ox0+WQbwOlQw37wr
         0qkA==
X-Gm-Message-State: APuU4Z8v3RcY0iaRb6RmaZ/410FP9refgXYRpAOxTEhHLxFvPMBkGJUp
	eelYeeyZAiS+3+IFXVMF/Ysygg/V389fgzAEk5mxyCMYMmnKJMfIrtfWRiZHkam/bWo9N2ztnG7
	5hFGkBw==
X-Gm-Gg: AZFdTZdSDg1Gfoa4RIPXhiGGHseEuJnLC03zarnbpUeAGILYIWkR/KF3pKSxTIpBuyL
	93uAHCFuSsohBaMdsF47DXgvdgditRaHxZ6YbLA81lfmt4jABpRJ4TYX/RAVXsu1YXQqwuqx393
	I6DsPODVxk9EFJr2Iss/hktjXwHJTOvibI9JW3LrrOb7jw7g3v/ET1db+hQICEadPwoTpXmA+YD
	YvGf/UPjvbUPE2j14vM9SzWt3L00o93UH9TJBhX937HydkCLLPwf+RdZBljsGhP5XOVOZRLC2eV
	+7HDOtrN7vjxFj0FtwzPpf0v7sRLEedtTVyZ/S9lNMA8wnc4cWqTAwDNbIK5aW9PoKWjim/j+Pk
	OL3ekv/PMGzcQTaiYZuuYKfYrqZKeblAdnNjbQHfIgNi81T5cwxuHEhz9vPZOD8rqGcZJNM9W6R
	3hMAhzEpF1pAfAipqte78GPFil+l6ezAyYgLoR1jMqI3HrbXgxHBmdkVTH4ZXncx83SeaMI9JZ9
	JA4SJs/pEFjvUZVdqEevFzfUGJ7xadDEZzuEnLJ3pRamTTFHwnmYwAWceXXVPPqKUwW/n00dJ+4
	EtLvWFrfoAYuY8bG+vRXscxGPfSSx97OrOLcotxaNOXN6iHl+pMptPnJH6mVHlnikq5v6A==
X-Received: by 2002:a05:6830:43aa:b0:81c:b9c6:16cc with SMTP id 46e09a7af769-86315611552mr43033116a34.6.1796176853949;
        Tue, 01 Dec 2026 18:00:53 -0800 (PST)
Received: from localhost (139.118.171.34.bc.googleusercontent.com. [34.171.118.139])
        by smtp.gmail.com with UTF8SMTPSA id 46e09a7af769-863168bdc75sm30188354a34.8.2026.12.01.18.00.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 18:00:53 -0800 (PST)
From: Junichi Uekawa <uekawa@chromium.org>
To: linux-erofs@lists.ozlabs.org
Cc: hsiangkao@linux.alibaba.com,
	Junichi Uekawa <uekawa@chromium.org>
Subject: [PATCH] erofs-utils: include/io.h: fix -Wsign-compare in erofs_pread()
Date: Wed,  2 Dec 2026 11:00:53 +0900
Message-ID: <20261202020053.1331597-1-uekawa@chromium.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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

In `include/erofs/io.h`, `erofs_pread()` compares `ssize_t read` against
`size_t len` after checking `read < 0`. When C++ consumers (such as
Android's `update_engine` and `apex-ls`) include `<erofs/io.h>` with
`-Werror,-Wsign-compare`, compilation fails on `read != len`.

Cast `read` to `size_t` after the `read < 0` guard so `<erofs/io.h>`
compiles cleanly under C++ `-Wsign-compare`.

Fixes: 01b4e57cf8a0 ("erofs-utils: formalize erofs_pread()")
Signed-off-by: Junichi Uekawa <uekawa@chromium.org>
---
 include/erofs/io.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/erofs/io.h b/include/erofs/io.h
index 96309fd..7a4e3ce 100644
--- a/include/erofs/io.h
+++ b/include/erofs/io.h
@@ -99,7 +99,7 @@ static inline int erofs_pread(struct erofs_vfile *vf, void *buf,
 	read = erofs_io_pread(vf, buf, len, offset);
 	if (read < 0)
 		return read;
-	return read != len ? -EIO : 0;
+	return (size_t)read != len ? -EIO : 0;
 }
 
 void erofs_io_close(struct erofs_vfile *vf);
-- 
2.47.0

