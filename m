Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18051606A31A
	for <linux-erofs@archiver.kernel.org>; Sat, 12 Dec 2026 11:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhVp9N+F
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jmkJp5WHRz3c3v;
	Sat, 12 Dec 2026 22:11:06 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::434"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797073866;
	cv=none; b=OzJ5WsM5+d3q0IQngrKchQJ8lfjvDyTOpBJfsOPn31W3vVp6Ztlhjt3ELKAN6QMIpx2KFn9zDcjTDmyx+e/eL5YVXRBPKe+lzmWBfRklxZWPzsNwvYF6xiPLntd0eXv/Z2J45OCfmPLQdAgOiAhMw763+0ehJpfA0XeLfNjH+HGbcQsKQVrU55Jr2v8A4vvDdUPEuX3b/57h4Uo8EEI0EjcAIZRkPBiBA95nO17IQZD7L4JwbLBX8Fvz8UKja/kbFYzFsSiKtEg2G3iisfv+2R3BlUX8q2pq1LkHtHsANHZRi4AFAs+wZb3zR+7aPJokc/Dc/aQTkcl/biKFx26NqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797073866; c=relaxed/relaxed;
	bh=nqiioOSNNtDZvLfAYx5jvSXfAMhnS6PKCV/pUPuUyrs=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=XX761T4SoMd6Ov/jsPw5E6O9LglI/RmveMpZsnr4B/0mtrBIE9nM/Ws0FcwxNzYyZmsYEQkMqLl6Kt2BmOkRZvCZUDtkfb9uDM3ugHhDXdmkgXsA4J4K0C7a4gBECehKDI2Hn48jCrzKzo6OPo7ephJ9EGVYRQHLhO21Z8xRAFJt/dNk0ZE1oC8y01SMbRwy1aRIIQcSdNUYtlABdBHIpylSRoNCOh04rlPVTGOR79cI6aeq1Qa8B6F51W7uXiUVOZ7/IO8IOvWV6VhoFbJ6oNDz9UensXX6LS9qxwDm+rPkfiqtCR/wtlK3sDijVFxaLt8WWcvRSzIsC+2Q3VM6aA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhVp9N+F; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rhVp9N+F;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com [IPv6:2a00:1450:4864:20::434])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jmkJn5K4Pz30WF
	for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 22:11:05 +1100 (AEDT)
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1460958f8f.1
        for <linux-erofs@lists.ozlabs.org>; Sat, 12 Dec 2026 03:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073862; x=1797678662; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nqiioOSNNtDZvLfAYx5jvSXfAMhnS6PKCV/pUPuUyrs=;
        b=rhVp9N+F6PV7NUujK72eqGVY/i82bE8tKbVnRgWMDp/EXYvA6hDzgJVhaLrGYAjEBi
         EOP8kwhw3N3aPkP3VbuQJkDDRF+63BNxfaru2axEK8IOEhE5L/Sd1ax/KHx2lAbB6aJz
         G5kIQRvVhfX55TX/jSXxjdVW/n39R3RyXV100+1WiI2auLg9n4jr6piGjg/aAEV718sM
         zQbJO4qZhszqtdug1LQ6ggZ9lloZjXvaXj7m9IMOZaa2k/QPrAIO3DQVM4Gcj4oBt3se
         q7Fb/qRkm/lJ804TjJFWErl1duZJnV7nbshJXl4LPGVifpoMMbFUdpuw+CBxXq8SIQ53
         Fozg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073862; x=1797678662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nqiioOSNNtDZvLfAYx5jvSXfAMhnS6PKCV/pUPuUyrs=;
        b=ZkN2nsfSGTu+ndotOUCVXBpAcwBYBeLHwL15RLzgrMM1rRqjvGBUKgIjy7lNNUoAxb
         8ynjq02VH91z7X+AMjzKfNZXUIp+akh2QksMdPINCvpmP0VP7onKks4aN262UoJ1jbu4
         OMOfuInZvIywZyYbOtPMlBDYOSh7V+ACySO/wED0lh25h4CYLaFIXp1dVnR0vPvWiwKt
         j09s6pNcMHELFEsDktsRxIMBoSTI6Kz6oFfRhYPLTbYGMmYl2SWpFICyPFjem5By/XH3
         x+Iq7RO5cmb1BSIxC1vhPFsATkiNCwM8eii0xgJGT/qAbtNW3Za9btIMq7Ojti8Owc8A
         gtLg==
X-Forwarded-Encrypted: i=1; AL+hErHOetqrtueiCNG83Rs1Nibk6kfKLyExUDNzseabFDmAMaOHPqywJ51mfXRHpnRbGIghmVnnohWpHMB9Aw==@lists.ozlabs.org
X-Gm-Message-State: AB4q+uG5tAQE0JOGtk42LIeMPpwlXHZosBfLPiJLiabnkXW+/a/W15Zx
	H2gpuzk2CeCEzIoEBY/N4TC8LV1fkbgcczl0KZVftr5nunXKIQgzDXCRlyUyse8n
X-Gm-Gg: AZFdTZfo2yiVo1AX50cw0Z4tLxVIUCVoEBiNnwYjo8TdqVqL58tBwXvNiK9vITBqGZO
	6ACUNSTihUwcNrN73RwDk0CzIOsQmS/J7e/SsUnRoxEEKz0qG67bq7RxE1D5vM447/JZt+iwPRW
	9pysugzjf+SXX1z4OGn6rd+EoM33+iqq12QwLw5uaC7fc/Euxmq00d8DFWyhZIBNPdfreoQGolU
	k8I+80D2/cSs8oAZdPCxIMa6I+zoQcDssVciNh0scxShDrkgj2LOzB7+LtgF795t/xJnIenkKM9
	i5ccRF66UwOuZBccxEKlO4OIcMOgZj1jIObxlBTunLJc1s/uUeAHmlyiQkg3OrfUGqG+SHnQqN3
	M1rx0V/LNe1EZ5cvlRZB7JfPQqDlFvY86HrDUv4L/NpF5b64iFcr2pc95ZV2O8GJ8asAdST49QY
	HipK2xmGxeIM6dBms2joWwuxnuS5rqX4BtI4MgfGneNuNSqQGn5e2GlrV7sB8l6H7R5uG5jYFhP
	lKvqAI8QE26TKYYfTmnIn2N/9dhpmM1RcujU5yef4yKZUmorzhVUKqgBwIeC4fgCX9jqulVasjr
	MIk5FhFK9krHRD4yAMbpE77LHE0sD1aO4gYXhtKAZC/51+BXXDI7l9a9LEowLx3YwlDrh8w8qOl
	b0oUsYNPc/ew=
X-Received: by 2002:a05:6000:188e:b0:4ce:4963:cbdc with SMTP id ffacd0b85a97d-4e559c4f565mr1355920f8f.17.1797073862007;
        Sat, 12 Dec 2026 03:11:02 -0800 (PST)
Received: from build-server.colo.zededa.net ([80.81.249.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f9545sm11061025f8f.6.2026.12.12.03.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:11:01 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH v2 04/10] erofs-utils: lib: tar: fail on a tar header cut by the end of the input
Date: Sat, 12 Dec 2026 11:10:50 +0000
Message-ID: <20261212111056.2192924-5-mike.malyshev@gmail.com>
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

A tar without end-of-archive blocks ends where the next header would
start, and the parser takes the end of the input there for the end of
the archive, with a warning ("may be non-standard tar without end of
archive zeros").  It does the same when the input ends inside a
header, although no writer ends a tar there: the input is cut, and
mkfs.erofs exits 0 with an image that lacks the cut entry.  For
example, a tar cut 100 bytes into its third header:

  mkdir dir && echo hello >dir/a && echo hello >dir/b
  tar cf dir.tar dir
  head -c 1636 dir.tar >cut.tar
  mkfs.erofs --tar=f cut.erofs cut.tar

builds an image of dir and one of the files.  GNU tar and Python's
tarfile read such an input without an error, as the entries before the
cut; bsdtar and busybox tar fail on it ("Truncated tar archive", "short
read"), and so did mkfs.erofs before the warning came in ("failed to
read header block").

Take the end of the input for the end of the archive only between
headers, and fail with "unexpected end of file in a header" inside
one.

Fixes: 0c1571392aec ("erofs-utils: tar: support archives without end-of-archive entry")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/tar.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/tar.c b/lib/tar.c
index 62609a0..a822a72 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -837,6 +837,13 @@ restart:
 	tar_offset = tar->offset;
 	ret = erofs_iostream_read(&tar->ios, (void **)&th, sizeof(*th));
 	if (ret != sizeof(*th)) {
+		/* the input may end between headers, but not inside one */
+		if (tar->ios.feof && ret) {
+			erofs_err("unexpected end of file in a header @ %llu",
+				  tar_offset);
+			ret = -EIO;
+			goto out;
+		}
 		if (tar->ios.feof) {
 			erofs_warn("unexpected end of file @ %llu (may be non-standard tar without end of archive zeros)", tar_offset);
 			ret = 1;
-- 
2.43.0


