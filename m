Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637BE606A31A
	for <linux-erofs@archiver.kernel.org>; Wed,  9 Dec 2026 21:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBX3Lciy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jl7Z75Z9Yz2ySC;
	Thu, 10 Dec 2026 08:02:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796850127;
	cv=none; b=b7aFKWeOTJiIyXPKR2cTFRCo0kw3F/l/W4tCEXesRWHrocmj4hiEmwc4dPGNNgIIjpUXY1atclZwaJmTTUQ6ESTfyk3KlkptbSIFRUgIBNXLl+odppwxEUTJF0we9tyUA4t9DGmOctPRctJdupN6QeHCDXtVRD4WSSo+S8EDd8CAE61X+EybAzn50o4hyty5HqD9yaZBTYzf9DxyP5zMjffA2dTPWQjejztKw8bCWcRDR8Uig/Wf9BmDuGpzIm6X+hxwaqdh3cNLywmL+RmkJt97OZP3I1Rqj8P2ejXN9qp/koYK2/K0wIx0+XkH9VlSGom/nLPQrZq9zprI2N1YSg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796850127; c=relaxed/relaxed;
	bh=Hdi/w7zHpTVCj3QVFzhMKBLYC1nZi182mQJKyvD8PyQ=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc; b=lKShj5/BMXI6lTKJiBXas/NaPZbcqhx9h4CMQcu+rPh555tOoTKkkIE25wtHRNzXYemFfFsGuqp5xKRdq8J8rUE/I4vc98L16+TM/+uwvPiKPTrAUK4K7ZBaHyTPf4CaV+Moi24EoyUQcLJVdTonTN3jK8ykt4azy3BAgYRnMh8G3CYj6jQ07mPhdB/3yizv9/BZgll5hmmR6fadJ6/v2ltoVzCpPr4l0ViC2e4lUK6Klc8vY8aja/gvG8g4o0fy7YCyrCFeLkz/9nbXDkdYjuSaDrE4AzetlpZMsnc01AIAceXRN9YKpwJypENsdhUS0aVenttfKWW6GVmetjSW0g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBX3Lciy; dkim-atps=neutral; spf=pass (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBX3Lciy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org; envelope-from=brauner@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jl7Z60SXbz2y1Y
	for <linux-erofs@lists.ozlabs.org>; Thu, 10 Dec 2026 08:02:06 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45AB340131;
	Wed,  9 Dec 2026 21:02:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEAAB1F00A04;
	Wed,  9 Dec 2026 21:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850124;
	bh=Hdi/w7zHpTVCj3QVFzhMKBLYC1nZi182mQJKyvD8PyQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GBX3LciydGugN3i4pDwkVPa99/Jdh57XnRcHgjEN3q3/GmR6CeoqZ+PQhVxpF6LRl
	 7BN0TgUyajymuEP3d0qWq0CbzpKNGVPp5m7XQUAtw6HawFPKMz8gsp4Dg1NVNrxv3J
	 BKKjHwL4/C1k+UsvtGCq7aH5IMARlW5FI06JKiLm7l7cRUdyajao9u+VCA4utiij7C
	 PNWzxatIviW5GqPBFoy9qRp8YXSt/4BaiJTCJeiwi8LrCKE5l0yhss0cmRn4iIRbk+
	 HPyiq6xiVfAaHGAnShHSjFBpPXRBHmq/2BoZy80KbWyIGcKV/00XNWF/uTBZUeTtYR
	 B4luPBZB/R+9A==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 22:01:18 +0100
Subject: [PATCH v2 09/10] erofs-utils: mkfs: add --uapi16-verify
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-uapi16-manifest-v2-9-1f83b72b0894@kernel.org>
References: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
In-Reply-To: <20261209-uapi16-manifest-v2-0-1f83b72b0894@kernel.org>
To: linux-erofs@lists.ozlabs.org, Gao Xiang <xiang@kernel.org>
Cc: Li Guifu <bluce.lee@aliyun.com>, Huang Jianan <jnhuang95@gmail.com>, 
 Yifan Zhao <zhaoyifan28@huawei.com>, Chao Yu <chao@kernel.org>, 
 Miao Xie <miaoxie@huawei.com>, Fang Wei <fangwei1@huawei.com>, 
 Lennart Poettering <lennart@poettering.net>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>, 
 Chengyu Zhu <hudson@cyzhu.com>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3465; i=brauner@kernel.org;
 h=from:subject:message-id; bh=PPjXYLfRaQ56FNrXSDzQ/DcGgqmLGzgrqeipRi6IZgk=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGcGrTl6gKR/YJgU7Usrj+uuY0mH9aY5IMF+0N
 MMBwlQWRSmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnBqwAKCRCOsFbVPuyx
 LeB8EADNdVA8NubYOBORrkK6nWVQxZlcs4yGXlpR2DEovJz5yiAJ1EqbEP9D7wMueppsEHfdtYk
 C5wC8aObJCzFNxZAR26a6wl0YJtFh1rIyu0oaMdTiafo3AZzcto7WQe9VNOX6KFISSO57PSonyN
 BPHvMTQGKCpp5WQUspfGA/MwbPSwceG1lNYE/1QgzAWpC0g8783cUeXM6YMm99n1CGwrjk7n2l5
 uYO4rQqtFtHowUKrJ2okAj26JNxaAFxTQ5wLSvkkgKNHOKl8PHQQXI7WOQlfv7h3ihIti4UmD0J
 CKXnBINvjFxuuTOcLCg0HGvdWp0NpxJD1q/8RV5aLE9uAqi2c1cAuDjNN887QXAHNN/dbfKaDPf
 PPZAmfhiJzdP6Yk0rLEghK8zJAdo4hUP+lOzljAxJa0MiPtSHw+8WNQOvTZHHFFTCr43PU6i9tu
 Pv9QlCeHM7l2OJSfu5N0VS17qLU/QZH7TkRmjIPLII9wAfrFpAzp/rGq0ksjzVdETdR6KTchUkm
 zba5vhd/LAyQjBx4l/0WgN6A5ruH67O5jldv70GNs4QhYG0gEqR3qnY0QDhWwP/eFHHmkFQA9sd
 cYuDGfSH6DNEeOI3tlsoGZYlX+IGoS91BpKOpv71Z3JupTaWXDl6HM/Q/4PslpJ+6NuzSPU7dku
 TW1bPIZIcVcTAnw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an option with which mkfs.erofs only takes a UAPI.16 file manifest
when a pkcs7 signature of it was made with the key of one of the
certificates in a file:

    mkfs.erofs --uapi16-manifest=tree.Uapi16Manifest \
               --uapi16-verify=certs.pem tree.erofs DATADIR

The option takes the certificates, so nobody can ask for verification
without saying which keys to trust. It only goes with --uapi16-manifest.

The manifest is verified before the image is opened. So a manifest that
doesn't verify leaves no image behind, and an existing image at that
path isn't touched either.

Without the option nothing changes. Like --uapi16-manifest the option
only exists when mkfs.erofs is built with what it needs, here libuapi16
and OpenSSL 3.

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 mkfs/main.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/mkfs/main.c b/mkfs/main.c
index d52ebf4..b217f52 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -112,6 +112,9 @@ static struct option long_options[] = {
 	{"omit-fsmeta", no_argument, NULL, 541},
 #ifdef HAVE_LIBUAPI16
 	{"uapi16-manifest", required_argument, NULL, 542},
+#endif
+#ifdef HAVE_UAPI16_VERIFY
+	{"uapi16-verify", required_argument, NULL, 543},
 #endif
 	{0, 0, 0, 0},
 };
@@ -249,6 +252,10 @@ static void usage(int argc, char **argv)
 		"                                             headerball=file data is omitted in the source stream)\n"
 #ifdef HAVE_LIBUAPI16
 		" --uapi16-manifest=X    build from UAPI.16 file manifest X and DATADIR\n"
+#endif
+#ifdef HAVE_UAPI16_VERIFY
+		" --uapi16-verify=X      build only from a UAPI.16 manifest signed with the key\n"
+		"                        of a certificate in X\n"
 #endif
 		" --ovlfs-strip=<0,1>    strip overlayfs metadata in the target image (e.g. whiteouts)\n"
 		" --quiet                quiet execution (do not write anything to standard output.)\n"
@@ -1557,6 +1564,13 @@ static int mkfs_parse_options_cfg(struct erofs_importer_params *params,
 			}
 			uapi16cfg.manifest = optarg;
 			break;
+		case 543:
+			if (uapi16cfg.certs) {
+				erofs_err("duplicated certificates %s", optarg);
+				return -EINVAL;
+			}
+			uapi16cfg.certs = optarg;
+			break;
 		case 'V':
 			version();
 			exit(0);
@@ -1572,6 +1586,10 @@ static int mkfs_parse_options_cfg(struct erofs_importer_params *params,
 	if (manifest_file && source_mode != EROFS_MKFS_SOURCE_LOCALDIR)
 		return -EINVAL;
 
+	if (uapi16cfg.certs && !uapi16cfg.manifest) {
+		erofs_err("--uapi16-verify only works with --uapi16-manifest");
+		return -EINVAL;
+	}
 	if (uapi16cfg.manifest) {
 		if (manifest_file || source_mode != EROFS_MKFS_SOURCE_LOCALDIR) {
 			erofs_err("--uapi16-manifest cannot be used with another source");
@@ -1914,6 +1932,18 @@ int main(int argc, char **argv)
 	else
 		importer_params.build_time = 0;
 
+	/*
+	 * A manifest that has to be signed is verified before the image is
+	 * opened, so when it doesn't verify no image is left behind.
+	 */
+	if (uapi16cfg.certs) {
+		/* the names of a hard link are judged as the build takes them */
+		uapi16cfg.hard_dereference = importer_params.hard_dereference;
+		err = erofs_uapi16_verify(&uapi16cfg);
+		if (err)
+			goto exit;
+	}
+
 	err = erofs_dev_open(&g_sbi, cfg.c_img_path, O_RDWR |
 				(incremental_mode ? 0 : O_TRUNC));
 	if (err) {

-- 
2.53.0


