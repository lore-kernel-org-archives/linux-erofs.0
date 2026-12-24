Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F58606A31A
	for <linux-erofs@archiver.kernel.org>; Thu, 24 Dec 2026 00:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aqrln.net header.i=@aqrln.net header.a=rsa-sha256 header.s=fm1 header.b=czJye/D1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F6Lt3Xix
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvqQD0sr2z2xjv;
	Thu, 24 Dec 2026 11:25:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798071924;
	cv=none; b=WKdJH/eqqTRWfEoTIERm8V7KT5Wxfn7AVwWp4oUxZEMggqDHWPFeHIVYcnF5WdYOn+T/plj+U8tyRgSU3qU3rJAwiPSVAwo/sxYKMGtqKBqr2G5OFpE298Ha7Qwi6Wx5CdhA4B50/000fexZvLSHWMKef0JzGktaH/akJwzhUtuzapAzDYGGqKqQD7RYRahzj4XI7nSECc+w5/DRYpHd88vOjzNQMuguKipeca5an5mMGzcxPuJu49O6uHVduiTTYrza+JIqdrdoTFNPQ0DVKkh8octsKoxI5z06Qu2Qtf+GJ6XFexLZrjvAQ+CHpZ6i93dzPLYtj7uMtJrG8hrbrw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798071924; c=relaxed/relaxed;
	bh=XaHMsxa4IlF0GgF5LNlo8i2AX+WrpDZ4WXaeK7FBPMA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version; b=mAHKfpEIRAR6a5E9i7CZtf0vftfa9LHteHncjnl9Fnxz2DmhPJjeo1m6YNzbh5xILPe0zCD4mCYVGvKBz/O3/pS5xMiybE5G24DOLoDELZk1RA67K52T6H17o2ElZ1FvOdUvmS7u4m7UJij45HMOrezpR7lkFstS7BQCbiA9Vgm76oRFO7PLzjrHxLyMdpeQ21OcEe8zEcjuf6ZFwt30elkze7zNu64gp1tj/GeuuqlqV99mTjb98g2QAxEhp2lszAKGpeGPu2QdRZFLB8NueyEAS09+85NFGGUSygIX35kztKpAcD5Xw9EF5RCdG/mlmkwQe75ar3TixqFE02Yqpg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=aqrln.net; dkim=pass (2048-bit key; unprotected) header.d=aqrln.net header.i=@aqrln.net header.a=rsa-sha256 header.s=fm1 header.b=czJye/D1; dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F6Lt3Xix; dkim-atps=neutral; spf=pass (client-ip=103.168.172.155; helo=fhigh-a4-smtp.messagingengine.com; envelope-from=alex@aqrln.net; receiver=lists.ozlabs.org) smtp.mailfrom=aqrln.net
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=aqrln.net
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=aqrln.net header.i=@aqrln.net header.a=rsa-sha256 header.s=fm1 header.b=czJye/D1;
	dkim=pass (2048-bit key; unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F6Lt3Xix;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=aqrln.net (client-ip=103.168.172.155; helo=fhigh-a4-smtp.messagingengine.com; envelope-from=alex@aqrln.net; receiver=lists.ozlabs.org)
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvqQ96rXxz2xSZ
	for <linux-erofs@lists.ozlabs.org>; Thu, 24 Dec 2026 11:25:21 +1100 (AEDT)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 10F381400253
	for <linux-erofs@lists.ozlabs.org>; Wed, 23 Dec 2026 19:25:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Wed, 23 Dec 2026 19:25:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aqrln.net; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798071918; x=1798158318; bh=XaHMsxa4IlF0GgF5LNlo8
	i2AX+WrpDZ4WXaeK7FBPMA=; b=czJye/D1EQlAQkMKsHgGsTqkDTBwxge+4Hakq
	MNTml/rYdvvNDt7Ba1XgsSxcF/paWGpMM17DzXHoYRJwj420rtXy5jCY643RlG8Z
	Ub3gba46WKSnbNGJRRv87v1NWriuoSn5SF95lYRral8PcZ3FCKgeR7z0TKQj+fGv
	rjmZqRfMQRN06EHb2uZXd04SYyhI5oNZwgMw57zZq5Sk383WgvXtk/yoWw50zXjJ
	xSH6x7Im5Ol8Rbhwhz8fjDo7QUKTFsFTRIqt/SBAWTq59SmDu8bClfdFXMbMiOXg
	aQb+3DmqQAfFHXSJcLtdJlp2VF2qHF3ATCVmOIdWX3EM2xwOg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798071918; x=1798158318; bh=XaHMsxa4IlF0GgF5LNlo8i2AX+WrpDZ4WXa
	eK7FBPMA=; b=F6Lt3XixKN1FuBaMyedP/CkMhrgem2YC+ruxK/4JY+vqDBZKqpF
	tGyRUwat13kF4Gcxj7IXuX2GH54MoPih0bVnc6zLWI0HVycKTKlgLbInpMHTtkaF
	Y50P4ZO3NCjhE2RGu9f2njFBNiORpLCcISETBUIbMBgPSYBt1r0DROcLbd/SS/wB
	U2c97pBrcFNHSoo199zZnKzXmUMw+/1KQbs6xjeceCnHSVFmXNAYseYfOB63hBx5
	nXKDsJreM0NUkPFCZmOVl5LlAa9xrCS4DTXpDmYCoBOGSNp6RkAP55R8eiYartWe
	Jp83VjMFe6x33YPSPuWc/8W4+UUbG6rRxsw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=aqrln.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798071918; d=aqrln.net;
	mf=PGFsZXhAYXFybG4ubmV0Pg==;
	rt=PGxpbnV4LWVyb2ZzQGxpc3RzLm96bGFicy5vcmc+;
	s=fm1:rsa-sha256:rOMv2Y/GyHA4Nqx3KsRkGZwbbbQqJtMza8JuNrCgPbyAuOt
	GTIQUd/5Q2sPgwP1PBaIcNRmzvjpzMt+ud0bIVrlMxeUiKOnnnQPR8DDCTW8Om9h
	Y9wcG3N5XHd03hc+KWneAh8qBs+3r0wJklV+rB4GS1+4hY4SsQYpsaQGJA2Rvywd
	jHF0/bQFSig2MygpRLkxzIOL1U3BSsi+Drirtjbc32P5sQbbxgxzhdAVl/mIjbfX
	WJWEfN2duOZag0g+m1yCeFlAbXanRC6oEix+zoGDOp2Gz2Pvrk9JyWrAAMGz/+iN
	LpjK9/t6jRygygYDcCuiVmvpdC+YV+jrleoAqZw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:Ed/Nr94Lc+rhPuCUHosceERfV+AvAUDGbPAV1cXZjnU=:7YQCH8aa8s1w1W34hTkXdk5Fv3jIXVlTZ+jL2XLkgCI=;
X-ME-Sender: <xms:bWYsa2bAKvGi4ybA291AYnd24HeETZjw9PDoz8Nsr_QBQIQzoy0Lpw>
    <xme:bWYsaw2H6ZvY7tojXW31wjTj6kOsU0OvwM8zAzpXrU-fHpcpUrrj8RFvgSLrFKzz1
    08Aam_u9LygRwdjctEsE09aBDKToydP5MmqzmkC6aNFXUswfvMaE-U>
X-ME-Received: <xmr:bWYsa-U2Piy3ZlJoWQbiOhYPu34FhlHIMs8LBUk3r1H235FQDqsAauwHONZU9BG3W922eiI>
X-ME-Proxy-Cause: dmFkZTGMAyDVEx7mlVn9e6pyKG4cilrgdnmLd3yjutpN26S+lNQ5303hdv9NltnoRtSR1b
    8CTrjyYbm7NKl3JwPOMiVw0rMs8wJuuGSJD59Fv9ZGj4FUs2WsNW2DdIQxvTUeyYZydKQk
    Sd2oQN6UMy7Q1cw1L+7B13tbQ6KAD3ul+Ct7D+p9B3+BVgSce+Y7C1zOyOll8KaoOfXL7E
    0KLUdZnaArGI2XL+ve+goEHIEcnT9x4Uwvhkm38sKIDDkS3uvN+h5F1x5K4z3H7XjeFKs9
    EjWDhj1cKfns9rEbbeDSXiBgY2rW9iAHSrBTQLdB6Nv/HEFq8VycrmR1lF1jmGi3NmR+hb
    NFYppwLEieBvCYYVwZp7H8ZjMzVRg9v0l+SqiwPK4fLHVAFccvVWdZH9V+DdXKmGrrYq9W
    QTxcI0qP5MR8uaRVJ71VPzHx0Ba0uVHhRij+0LAAwdtP+xM6yZFGfHNKQpslWY+W+pNX+5
    h+IWufMsuLKW1Kj3TVxHsoIupo80FafRAPswQZeIkRVFRNuxXXJ1CK37Wt5+4Fv0AFtPdA
    ZW6yFfjgbLMQRywsu2wrMIlxjdIHY6WdzsXm7opnZYy3zHwrGICuAFjqoiWSnFphf/2RZI
    n2uQkchVwK+wpUdMfqmX+KwgJHuxRQhdiKwXrb8+RVCdfU1bRRx32cd3i6eA
X-ME-Proxy: <xmx:bWYsayWhtdUjCbxBEaaLkHrsBYrEYeQHBGzI4_QcmpV8xBPd-SXP1g>
    <xmx:bWYsa1dWmjvHwlWuxksjOim_c4oFYChAR-XwGra62Fn39-0Rk8Wy8A>
    <xmx:bWYsazVuDh_Dr5GvRym9eDAQ8f9PiGUqu5gN7ARjNwq0jC8fopW4Bw>
    <xmx:bWYsa2eU1yx4AdSyiYiFPz65TBz24iJxK6YnbHtYQsT040FtglBZRw>
    <xmx:bmYsa30ofhwG9vE0TnJocRglZv-pKp1o2bw3_jNoP2F4E9IbAVoS3e0k>
Feedback-ID: i5f014983:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 19:25:16 -0500 (EST)
From: Oleksii Orlenko <alex@aqrln.net>
To: linux-erofs@lists.ozlabs.org
Cc: Gao Xiang <xiang@kernel.org>,
	Oleksii Orlenko <alex@aqrln.net>
Subject: [PATCH] erofs-utils: un-ignore lib/config.c and include/erofs/config.h
Date: Thu, 24 Dec 2026 01:23:44 +0100
Message-ID: <20261224002344.1383163-1-alex@aqrln.net>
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

The "config.*" rule in .gitignore was too broad and unintentionally
covered source code files "lib/config.c" and "include/erofs/config.h".

Change the rule to "/config.*" since the generated files are in the
root.

Fixes: 589ab3accd09 ("erofs-utils: introduce miscellaneous files")
Signed-off-by: Oleksii Orlenko <alex@aqrln.net>
---
 .gitignore | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.gitignore b/.gitignore
index 47578ea..07b5fc5 100644
--- a/.gitignore
+++ b/.gitignore
@@ -22,7 +22,7 @@
 #
 aclocal.m4
 autom4te.cache
-config.*
+/config.*
 Makefile
 Makefile.in
 config/
-- 
2.56.1


