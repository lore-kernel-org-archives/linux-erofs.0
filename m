Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65664606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 11:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enACJyKC
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmkJr246zz3c4v;
	Sat, 12 Dec 2026 22:11:08 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797073868;
	cv=none; b=KhtCofipp7JfrfRZoaOniU2GwPy1SqTBlsezocBpr3IPYgxK8MAPm8VVgiDJjU5nAab62EIpslD0E1kMZWehTzptnh3A9ebZOFF5Y3NjNctZwxOEMJXQM+XOoKxvbamcltB1jeCoIegswWvtYnViFiljUwMg1DMh3nw47bNav4d1B4BamYAdaxHylpHT5iMHpCOH5WLzvM7Oj28qI1G/5GkgSRieS+YvhoAKimcyOHOwhFKKDuNNRATYE+wyKlPWVxWHR38yIlacuOmcswGHl8ph/xzIRdiMWXKOD7z6WSnxHHYVHQoVBc4ScrztKTMNLvzZs1JoiuriSl2rx4gozA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797073868; c=relaxed/relaxed;
	bh=gPzyqZs+ph05AxDheuK8p+IPc49qOyt2MPLKroUOV58=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=W88yAKDXsmqb9nItAnkttiJBYrCZBI/dxSfyez1cy/9NahoCCbnyUp0EFWjskEyuiSjVqqee54Sbb1FCyYLzRhp5U7noEoZYwvJlCpSbIQGHlNbshm6pfmF9x9cx8BB6kwTEcIT1ZKiGbw7wSTlGG8mzsuD2rJGNKwVIisHUbaS3hnHHEIF5Cs2jvkdcPxkzj0Jcn938RG285n7Oiaj5pvVe+QYO0uI6+AOnWYv2hjsp/LEEkv9hkrGn0riVLoZNNhxsT9lKkVbYMqZqOeamH3zAGd/aEhTiF2dT39InQn5fZI6fpIGJZHMyMdz2Dst/P6hToDaHez2dKmYkq0Tqtw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enACJyKC; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enACJyKC;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com [IPv6:2a00:1450:4864:20::32d])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmkJq2fkNz30WF
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 22:11:07 +1100 (AEDT)
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so16684815e9.2
        for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 03:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073864; x=1797678664; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gPzyqZs+ph05AxDheuK8p+IPc49qOyt2MPLKroUOV58=;
        b=enACJyKCg+69kjrPn4FtgYViHHT9UKG/DvtG9wgtAEgO+3gLgcQGh+8L1ZK1+c1xbp
         Rad8IqA6MHhuzGgNiLqrKMtCYW2l7K4A/PwxXyPz8QbCsq0xrasS7mTs2+x7wzBJhlTc
         qwzZZp37SOpw/4TAZJkQhvQCtVbdbqZjibn6S37gBWf9xZ/vT2Qw7TaSUCSN+9BSdCzj
         wdGQI8UxUGLWYPI4sRKzyND4TRSd6HmuHYSfzPcUwBocJMf9rIt7wtCgnKfwW2dkXMG2
         OrwdpPy5/t21tvlfOjx0ktnHupY3J1PWEr1aYE+ypwjYN3he9cXzUjGEzR8uGZb/BBHZ
         RBfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073864; x=1797678664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gPzyqZs+ph05AxDheuK8p+IPc49qOyt2MPLKroUOV58=;
        b=I4wSuNr1mOxRlzZ6OOC8fb/MpAt0l5xjWpvFDRkn0FBBnzFoOCRVM02eR5apC+N89A
         836pwGYZXWX5HsM++lyA84N3x5chxfFGKl8O9UwuyWziCSDgq1OJVV52uaOFt6rxfHGF
         +pfZn4HkK5/XO1lz88hrVd6YuCmi955KymnqZ1PQ7r9STXAQkpHuoV+8afFJusjGGlEo
         ZwuAwX5yKHkoAvk5uqHR2Zv3aO5XMyYt7AyEm4zAJiggY5ulxS8dSkKOOmwdHFIUIY9I
         ubAyNs2nYMGgCmEuHuXKVgaWcZuDvNlk8znQSpSP7c4txR3IMeALCBY8dk2pwap1my3C
         qtHg==
X-Forwarded-Encrypted: i=1; AL+hErFkomXPuCs8N2VwAqTY0G3OOHhoaGUuFzSIk5zno+rdnAjPIGusRfs9OWrzKuuYvvDoduqKmipI97CE7A==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9vS1Q98icsVYrwnZAbIArgUcWSzO6cXgsc3SFKoVTCBY70y4Bo
	+xDUdPmKup/iiE8APe5bdD8Ys5XQOokGE3Go8sZLEOXxJATzff8Yh7bdZdT23tgJ
X-Gm-Gg: AZFdTZfP+poXD3CVMh2zENpK+lUVL8dQSH4PUTJ3f+5yvsXce6sjlJLXPiUeTjwoRI/
	j1dadjX6xPplWVsLx5kG6wVEMJLNsF7pyGS1LZyOEw9Cnx6ifwnNnaxm/MTvjPqocy7X4buI93w
	yudUzbyaVdOKIGqHl37nw0D3W+mXm/lOvAE0Wak2cv8Y8LSGAr6GmFaZQ6VMLkhWLpZSNoI3xqD
	Fgk1YCEtgGuzwK0HEL3wL4iwZ0aNL2tUy5O/AiPF9e1n5b/+F/co/vzHQp1OBodo7/0iWbaghH7
	9qUJZevYywfT8qAFoEzDWvzL5cEtBtuKn1S6lQVL8LlQDeUBjqENw5Pa/YxpZlqrm89hUVDg+DP
	4576WVHXfNUh9czaOWLEgAxg+eamll8qt4TPUx/5odLcjcpo7obFH8ZDtcjHaVoXboBSPhOX0Bg
	YC+/y6y8dIYWKwn1AHI5LbSBmAPfcPHPDMcy2InYc5bLuyMfpt6QeVBUAYB9EMnGt3D0KrdT8VD
	KT2MSuwpEozyTxStice8vRj+YnPYEMtydcy6jXKMEeKnd9An27oGDefjQXwWQ6hMuSZ26rFaB4P
	X3XdNJsqt37y9EKWxoCyBVPH3XAj5csfZQYs58SqDjYN5hDUmK4o1+lg5mXTuQkH0zdE7SLwKiV
	g3n/+8p2Fpi0=
X-Received: by 2002:a05:600c:1993:b0:4bc:338f:6aba with SMTP id 5b1f17b1804b1-4bc368747bamr14910725e9.10.1797073863695;
        Sat, 12 Dec 2026 03:11:03 -0800 (PST)
Received: from build-server.colo.zededa.net ([80.81.249.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9545sm11061025f8f.6.2026.12.12.03.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:11:03 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH v2 06/10] erofs-utils: lib: tar: fail on a header read error in headerball mode
Date: Sat, 12 Dec 2026 11:10:52 +0000
Message-ID: <20261212111056.2192924-7-mike.malyshev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212111056.2192924-1-mike.malyshev@gmail.com>
References: <20261212111056.2192924-1-mike.malyshev@gmail.com>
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

With --tar=headerball, and in ddtaridx mode, the parser takes a header
read that does not return a whole header for the end of the archive,
and a failed read is one: a read or decompression error at a header,
which in these modes is every read, ends the import as a success, and
mkfs.erofs exits 0 with the headers before it.  For example, a .tar.gz
of headers cut in the middle:

  python3 -c 'if 1:
      import tarfile
      with open("hb.tar", "wb") as f:
          for i in range(40):
              t = tarfile.TarInfo("f%02d" % i); t.size = 1000
              f.write(t.tobuf())
          f.write(bytes(1024))'
  gzip hb.tar && head -c 200 hb.tar.gz >cut.tar.gz
  mkfs.erofs --tar=headerball --ungzip cut.erofs cut.tar.gz

prints "failed to gzread: <fd:3>: unexpected end of file" and exits 0.

Take only a short read for the end in these modes, and fail on a read
error with "failed to read header block", as the other modes do.

Fixes: 660921b13a76 ("erofs-utils: tar: support ddtaridx format informally")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/tar.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/tar.c b/lib/tar.c
index e2c6d6e..5bae730 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -854,7 +854,8 @@ restart:
 			ret = 1;
 			goto out;
 		}
-		if (tar->headeronly_mode || tar->ddtaridx_mode) {
+		/* a short read ends these streams, but a failed one does not */
+		if (ret >= 0 && (tar->headeronly_mode || tar->ddtaridx_mode)) {
 			ret = 1;
 			goto out;
 		}
-- 
2.43.0


