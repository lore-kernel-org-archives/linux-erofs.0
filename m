Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AADC606A322
	for <linux-erofs@archiver.kernel.org>; Fri,  4 Dec 2026 08:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELePDyeM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgl9b2JBWz2yS0;
	Fri, 04 Dec 2026 19:32:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796373155;
	cv=none; b=BudfWqLhijVe7VwqSueceYtapIYsoYtB2flZ5rPUAw+pL6YuakqvyuyibPW3BWeJ8GhANMNNRyF362r5uNWyc7BbG/+PVuoTti/44kjt2dg4Zn+q54sb6RA54iu+eVgmya8lfy1gJGYL6pyv6NUnRTfB6htyJGDu1Ov18ZLUTtz6ngaxg7Uaec1ytVEujoh/QjPHGGlFeBp9FPVxqmEsze9DxdhGCoZmem8ehh3EAZrcM9pACUFUtNDnhAauxzKD975in36vSbXz11b6wJqnjApba8wrBvqu0AqxH2EmNCCdZkdHq0GvLSeCeqWV9EtBiVcmJVkIk6WnwxLtaUtvMA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796373155; c=relaxed/relaxed;
	bh=pjGpLtiju5lRIw4S9H9ck0L6ooFya/WvnX5JofO6ut4=;
	h=From:To:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=oEKo125uCmfH4ERubewowRWp3K7r5Io9GOjPd9MshJdaw0AldHWuNFju8EuuXc66+cdRlM3TIny8hMUonxg3l+iTBDO9qgrdUc0p9rUn4eErnOy8xkyH/DLDZa/qnbzV27IBEuleOSyn3RPkK2S059hwfpbhFALcUT9capfZXAsQ5svH9izoy8Rr4VTUFSOQ26+i/Oelc1F6y1JOkIkS0hqeuiozVDPfkp8IfCs4v9NF2uquFAMpeuV/Z1UjL2g3XM56Y7Lq5Id9LvGbQOtqznZH/EW4zJ87eTNxEd1NFKFAzv9dv6VqRuOq3kT0GTo5HFbP+PkTBdSJymMpyYxPqQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELePDyeM; dkim-atps=neutral; spf=pass (client-ip=209.85.218.50; helo=mail-ej1-f50.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELePDyeM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=209.85.218.50; helo=mail-ej1-f50.google.com; envelope-from=mike.malyshev@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgl9Z2vCFz2yQn
	for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 19:32:34 +1100 (AEDT)
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so61886966b.1
        for <linux-erofs@lists.ozlabs.org>; Fri, 04 Dec 2026 00:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373150; x=1796977950; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pjGpLtiju5lRIw4S9H9ck0L6ooFya/WvnX5JofO6ut4=;
        b=ELePDyeMnNiNWlk1LqdddFtbzUbsHhtMR3m7VMWmlpw/UECe8wcrsqYX7F0mwuSHAe
         ibsRHULHzFAX7zEjgmg6CiPaM08G5yTpcP4ER9SlGev2Y8XCRpG77PEgWTraQUj0LmDv
         i6vmLCmXb3V8MDbta01nutwFHyWdrAmhDQzwnfWeW2NUfoCzSv8EwiRUUt9e13IkaeRz
         sqyz+/divJMPGv69amgai6t6UJRqtz/PIviJpxcZ+Yoh1fF6vyrmdIxSo5QwEVgnvejd
         cjKxqpViEQYWNfWLzEYxxFXJt14rnlHMgdir484O4HNts9L4mRcZMRO3BSIX7yd5nros
         OohA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373150; x=1796977950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pjGpLtiju5lRIw4S9H9ck0L6ooFya/WvnX5JofO6ut4=;
        b=TPkZd0Go7jEdvoyUu70ZglvPzY2D9WerQwe5u1YGZf0ldz5MNlByNG4LTdhc065U3K
         ZhToLn/dhLJQZlyGDAjn5lAqacB0B2Uh97fIa4/32uW0umonlA+/zUTLIsN2emZZHjb3
         wL2iKOodzI2FT4/9hw2VeEEyH31UhCSp6+VDxORspyTeQp5und7qb2GDvEofoSzqsYZO
         BS1OpHoWEjRoO1YFUjXEXl3JC9i2AYiXyPaVO5As7o+lS0DaaF9dwOt8EpmdJDlefLiq
         qQ024fkdvd+144mR6CgnmCIjgcif4OTL9mRRdwcqsF8GJ/egjeuSL1Je/5QBndwz/9++
         CBOA==
X-Forwarded-Encrypted: i=1; AL+hErFmRFmD7a62eR0uNmcrsJT5PQx0GdgIEoa+UJDxX0QpXHkd5nqj01PpNXGljSdBdhN7hP4SjbQvNOVTGQ==@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/IdLwmRa0JxHW6uYaIMUKDGTtLXzn0oXRQ56bgE6LrlEHSW7GC
	/aIpC4GEstwRM+NfPIg80G1g6t/L2EjMbcRUYXPHAupn7Jn5Ekh96FqU
X-Gm-Gg: AZFdTZdp78JMVDtWnpnGBuyQKq3SGcUCJCluKeT1znnzKRH3CNzMW31eqafCmHxCWni
	Bi5Nt30HN6Tzx0gXFrEZTBvlto80gvJmf+6TkghEirLl38SdT4IfNknHxwqkxTaqq4Om9/s9xnS
	7NK4J1LvlubVgEEQMhejXJpAHCmJAXVnjAWkUO7MtNIjnPyXRimhwgwDDicZUb6pVMe+NBaOndc
	Cyrv7wENiLotDj5e1FF7FxeMIl7w8Hw7ZfYtADOWAiy/BO4T1uU5Eh3oY/tV/gGWzUFq2PpKaZk
	rjoJrLFUB/5Zw/XYUyU719og4Mm0f4ZzyfL+MX7I+koqnAlFk9ZfWlxW9jSZjbhBtdfP3uZB/VU
	4gqYGZ8MxLXzT2JJ2dMBrFzNZ8n7/jlWTiV4jCDmJ3aaENHhxUnAnT+8I1mZFg07h4Kfb5vn1Mx
	44FGLkgGu4BxYJ2Wy68GW/U1u8AnfqEFjtIWvucwkMlmXxWffM7nRL8Q2AMxuLUWaqMZNC7QJ+5
	ipG5jHns+XTnuheD9rJhkXrmg1YTjhOqE9P0lBmCdAhwvO/5sA7h3rPIs3Hws14YU16iKGH/THD
	kTU5Ywe486YwS8vaytj9IVy87ugIbIUw3MbpZZJbdQIyJC+TtjKSTtRZCuQS3PRUilEI4A==
X-Received: by 2002:a17:907:9618:b0:c46:c3ad:e1ca with SMTP id a640c23a62f3a-c52621bfbd9mr72989466b.9.1796373149912;
        Fri, 04 Dec 2026 00:32:29 -0800 (PST)
Received: from build-server.. ([62.96.37.222])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3852441f8f.32.2026.12.04.00.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:32:29 -0800 (PST)
From: Mikhail Malyshev <mike.malyshev@gmail.com>
To: Gao Xiang <xiang@kernel.org>,
	linux-erofs@lists.ozlabs.org
Subject: [PATCH 13/16] erofs-utils: lib: fail a file whose digest cannot be computed
Date: Fri,  4 Dec 2026 08:32:15 +0000
Message-ID: <20261204083218.1068082-14-mike.malyshev@gmail.com>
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

With --xattr-inode-digest, erofs_set_inode_fingerprint() and
tarerofs_write_uncompressed_file() ignore what erofs_sha256_process()
and erofs_sha256_done() return.  With OpenSSL either can fail (a
context that could not be allocated, or a failed EVP call), and then
mkfs records the digest of part of the data, or, when
erofs_sha256_done() fails, whatever the stack held in the output
buffer, and still exits 0 with a wrong digest in the image.
erofs_set_inode_fingerprint() also leaks the OpenSSL context when the
read of the data fails.

Fail the file instead, with -EIO and a message naming it, and end the
hash on every path, which frees its OpenSSL context:
tarerofs_write_uncompressed_file() now also ends it when a read or a
write fails.

Fixes: 5e7cdf7593ae ("erofs-utils: mkfs: add `--xattr-inode-digest` option")
Fixes: 210670413056 ("erofs-utils: mkfs: tar: support set fingerprint for `--sort=none`")
Signed-off-by: Mikhail Malyshev <mike.malyshev@gmail.com>
---
 lib/inode.c | 15 ++++++++++++---
 lib/tar.c   | 17 ++++++++++++++---
 2 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/lib/inode.c b/lib/inode.c
index 916ca77..ab28751 100644
--- a/lib/inode.c
+++ b/lib/inode.c
@@ -2092,13 +2092,22 @@ static int erofs_set_inode_fingerprint(struct erofs_inode *inode, int fd,
 
 		ret = erofs_io_pread(&vf, buf,
 				     min_t(u64, remaining, sizeof(buf)), pos);
-		if (ret <= 0)
+		if (ret <= 0) {
+			/* always end the hash: OpenSSL allocates a context */
+			erofs_sha256_done(&md, out + sizeof("sha256:") - 1);
 			return ret < 0 ? ret : -EIO;
-		erofs_sha256_process(&md, buf, ret);
+		}
+		if (erofs_sha256_process(&md, buf, ret))
+			break;
 		remaining -= ret;
 		pos += ret;
 	}
-	erofs_sha256_done(&md, out + sizeof("sha256:") - 1);
+	/* never record the digest of part of the data, or garbage */
+	if (erofs_sha256_done(&md, out + sizeof("sha256:") - 1) || remaining) {
+		erofs_err("failed to compute the digest of %s",
+			  inode->i_srcpath);
+		return -EIO;
+	}
 #if defined(_WIN32) && !defined(__CYGWIN__)
 	ret = erofs_io_lseek(&vf, pos - inode->i_size, SEEK_SET);
 	if (ret < 0)
diff --git a/lib/tar.c b/lib/tar.c
index 9fca2e9..1199f9f 100644
--- a/lib/tar.c
+++ b/lib/tar.c
@@ -723,16 +723,27 @@ static int tarerofs_write_uncompressed_file(struct erofs_inode *inode,
 			ret = -EIO;
 			break;
 		}
-		if (ishare_xattr_prefix_id)
-			erofs_sha256_process(&md, buf, ret);
+		if (ishare_xattr_prefix_id &&
+		    erofs_sha256_process(&md, buf, ret)) {
+			erofs_err("failed to compute the digest of %s",
+				  inode->i_srcpath);
+			ret = -EIO;
+			break;
+		}
 	}
 	inode->idata_size = 0;
 	inode->datasource = EROFS_INODE_DATA_SOURCE_NONE;
+	/* always end the hash: OpenSSL allocates a context */
+	if (ishare_xattr_prefix_id &&
+	    erofs_sha256_done(&md, out + sizeof("sha256:") - 1) && ret >= 0) {
+		erofs_err("failed to compute the digest of %s",
+			  inode->i_srcpath);
+		ret = -EIO;
+	}
 	if (ret < 0)
 		return ret;
 
 	if (ishare_xattr_prefix_id) {
-		erofs_sha256_done(&md, out + sizeof("sha256:") - 1);
 		memcpy(out, "sha256:", sizeof("sha256:") - 1);
 		ret = erofs_setxattr(inode, ishare_xattr_prefix_id, "",
 				     out, sizeof(out));
-- 
2.43.0


