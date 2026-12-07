Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634BB606A31D
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 00:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=g7X48C2q;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=mfB5BHJw
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjzvN0b71z2y7p;
	Tue, 08 Dec 2026 11:13:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=66.159.254.51 arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796688784;
	cv=pass; b=m02lziz8YatbTzMa9zQHPpRKk3PEYblJDCQR+60snYX9K9KOrw3zxitFRMGkT1VGrjD1+vUXshcQTwKtiJ0TcUbyG3M4znWEyKCZCnYqHmDIhXq9OpHBEBQARzG9EkIaSWCJ/nxB2cFG3suMnIfr/wMpsaLA7kzgpGBfCzu2UhZvpThtrgeMl4Tod3gsUW/0DPQd6QI4qY4JNqWhhEH/TXQMR7I4eyUUyYHs2y9YQEc7h3Qw5Dh1zF9U5WkQ6h4BMFSnTow+s9R1GYtxp4tI8xbZQ1ALIKfrODkTRSLbQJUKYQZCem356vO2xqAEqNnQjnNqZacNBpB64QZVjDLCDQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796688784; c=relaxed/relaxed;
	bh=5z5lfnu015UR/S7xZSc4ak2iQEXmpygehot7gVIxyKw=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=issOmEKNqEKOmflcVlvtdeiTN0iqEw3K1InFliDa9ACR1sPf06vjmspSNt9SIJxgMSDR0btXd+J+YK6zYnyi+jeDy+Yk2VE4r6A07T0TQSW8BUKnY3+4qnEVqqWrsxMWvngdCEo04lpFcA1eQGrt359JToRONlOQ8l27FrV/mYLY9i1kt5ctJhLDkJ+h73MalHlrCFvuKl2p65ojp6xCF3bk+fwWf90xXoT3XAoHbn0mY6ujrpGOl5l6yoP/wI7Ptlhg/6dv3Z9D6eTlvRGSleBWa6QZdvNwIc/llzbVCCC1GH8it8NFJ9+GnvQYZWS1/VO2vpZDgGqG6ngoGY/PYA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae; dkim=pass (2048-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=g7X48C2q; dkim=pass (1024-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=mfB5BHJw; dkim-atps=neutral; spf=pass (client-ip=66.159.254.51; helo=mx18-00a35602.pphosted.com; envelope-from=cody.wu@mbzuai.ac.ae; receiver=lists.ozlabs.org) smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=g7X48C2q;
	dkim=pass (1024-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=mfB5BHJw;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mbzuai.ac.ae (client-ip=66.159.254.51; helo=mx18-00a35602.pphosted.com; envelope-from=cody.wu@mbzuai.ac.ae; receiver=lists.ozlabs.org)
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjzvL4s6Vz2xqL
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 11:13:02 +1100 (AEDT)
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NaPeJ4083875;
	Tue, 8 Dec 2026 03:53:52 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=sel1; bh=5z5lf
	nu015UR/S7xZSc4ak2iQEXmpygehot7gVIxyKw=; b=g7X48C2qy3vtUiqJkfYBL
	ejhaV1TPikI+ouJFSTHuCOxw403c5os/9ZL57n5lhi/ccusIHNV06qmfTVti6BFD
	6FwvGuFnIkd1DEKmOBgKc0dd4FA4vKk5Dp7hzOtL1S7Q1Hj8+/Vt+dyg08gSqSHy
	jJSBt3PU0AKY5Kqu+7fp1/TdSbIGio3lWIayuQRyDmZBymvtNeBeqUxaAsbAvCBX
	zzeFXatK/xal8rDJdbysTKwHNz0TUI/YWU3tEHVK3sce8txbu8DFTRdvgAx5TrDx
	ipuP80zZV7ftacHCRix7Q1Vewm9idIoXrt4q0WVJrGZPJnIIYrgH4ftheRziBOMP
	w==
Received: from au1p273cu002.outbound.protection.outlook.com (mail-uaecentralazon11020128.outbound.protection.outlook.com [52.101.159.128])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4jcsb6hey3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 03:53:51 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F5pqCrKYe2gzMMWdEK/MwRQUZwQUK/MSMC8uTwM2hUIhxQjZE3lV8X6U5PI4BNT9GhgY9aAFpYIK0ZfyO1qoElWIA0ugHs4HRugxu/YMSo1yvaZ16RJYYFiNjUwMOTB9fEaWZiH+WBITSsBUNJFsg7a0T++EewUKJVR/RxItUB9jmaKBgGKT0ZLR2KW6h+6FJdLvCIhcyFqWt9yDusUxv0ldfI52xaI1M1fMWPlaJ0H00/iddtTMhHQwMiD2Xy8EafwP7YG4eDfghVlxzamc68StZwHy+8HZKge9Pm9rqwEGL1U8BmsgcRzhyl9gnvax+YkuozzEO4XbH32ljTvSpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5z5lfnu015UR/S7xZSc4ak2iQEXmpygehot7gVIxyKw=;
 b=vnrHimNvS02MTE+Ebs3mbgTL5YytPXX6LWuXWZvlAiQHCbdIWXWJbeCNXrrmwHJEt9zMuH19LFK51yQE92S9Ptss8ZDkAA321yiriMESiBqj8ylkSmRvmdQTHh4EEaIn48mkwI+aH6FJnxB438TStNFdJ0evXvH+ZZ2raZCJx4Hfm/NvTpvHddNZILfhmfq5MRe/coF1ErHdL0NlaEmR5cIzjXhSo1aGwrmPq/O8/My1JEkcA16Yb8JIYm/PR1DAYMqpJtRRT/3TULaSZqTBngV4CdpoXfSj8Jb3JRkmRvLaUUBWguS9/WkArxAhkFvCH8Yzl98Z8b9EC4BTGuSmsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5z5lfnu015UR/S7xZSc4ak2iQEXmpygehot7gVIxyKw=;
 b=mfB5BHJwzGj2OmnjyCfCNLpI+CJxv/sndj+fCt5ICUNRJTz9fB+39k31khIopJ1OIa876fkknzBEfUG+32AJb9HAEb9o92tJ+5ojXvNDrrF4JTOc76n8SfeHXJbBGt6izR9T99eO6dxyqumXz21LKRUfAQK3AOdUKQW4ez83E7Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
Received: from DX6P273MB2314.AREP273.PROD.OUTLOOK.COM (2603:1086:300:c1::5) by
 DX1PPFCF1BCDE1C.AREP273.PROD.OUTLOOK.COM (2603:1086:308::1a9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 23:53:50 +0000
Received: from DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 ([fe80::fe49:7015:de37:9815]) by DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 ([fe80::fe49:7015:de37:9815%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 23:53:50 +0000
From: Cody Wu <cody.wu@mbzuai.ac.ae>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Gao Xiang <xiang@kernel.org>, linux-erofs@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, Cody Wu <cody.wu@mbzuai.ac.ae>
Subject: [PATCH 3/3] lib/zlib_inflate: speed up inflate_fast() on 32-bit machines
Date: Mon,  7 Dec 2026 15:52:24 -0800
Message-ID: <20261207235224.1685-4-cody.wu@mbzuai.ac.ae>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261207235224.1685-1-cody.wu@mbzuai.ac.ae>
References: <20261207235224.1685-1-cody.wu@mbzuai.ac.ae>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SA9PR03CA0003.namprd03.prod.outlook.com
 (2603:10b6:806:20::8) To DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 (2603:1086:300:c1::5)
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DX6P273MB2314:EE_|DX1PPFCF1BCDE1C:EE_
X-MS-Office365-Filtering-Correlation-Id: 38047841-0649-43f6-5f57-08df54bd579d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|786006|366016|376014|52116014|1800799024|11063799006|5023799004|6133799003|18002099003|22082099003|3023799007|260925021311599003|260925021911599003|10067099003|56012099006|260925022911599003|261022113327099003|261021130227099003|261026130827099003|261026135527099003|261021135927099003|261021133027099003|261026140227099003|261022115727099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261021123027099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	SeKfKcexP/BZpRbqOhe8fkMjNlOqimHVub+xk2P4rVHDG0QDJsQqyWbFUf8JZbSEOsW/Gm0NYeaGdDSDsdZLHebVBL2vdEQcoIgyAM2ysvrXSn8UOIEVk/L1b2X0ooze0+6K2yXPd4IdVotWsKO7JrXfs2KWIvACt+gQrXWNZr0daTNFG1ooSWobehRbbwPY/sCtHUcAU1SqB78m3wuD73pcBJWDVv8AOzTKZAhPYB/IygQt96Rp2XDzbLJNReNMeS0aY7yKkfFbtd+sdyHB2UABV4WwtCJ0jotfthmysTYBu0LkErHHYBQtQw1Z2yBIoRJ1OpqtohiLQthCmGBEitzAxuV1035sdjRtInCK4NObw4XcTO+bdkq6o9jMtAFTJViG9dmj9PNp5tO8hzGkg7Y6VYk9uZye993dw+u0wEVfl/N/nbLvdJuq8QGq4ujXUSV0djsJxzg44lWvctTCqhMH2bdxyN6O9rzBJhdp0JRKPrHHa/EDlCgrkv/4xDgB6jHcAEaCIA5Ml1G7Y2jWBoEs/IOvcL77Op6jA3CyHVGAHgFHeuvoeqX2iqAzosW5yFLA9p6/Vg7AWeDA9Sw6zUH6jDXnL2+kPmPekcvsvM7URbyDxOU/TpdvOG8s5dwwW7eyLh/iHoc6v1csGz/xhiMtoFgYnLKJ9wB5//C5puDtu5SVZMG3jGdoF01YqiAPfYPeO7n1RF9xJAozLYSwpxJdpzZcaMvzROafw4TW5vg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX6P273MB2314.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(786006)(366016)(376014)(52116014)(1800799024)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(3023799007)(260925021311599003)(260925021911599003)(10067099003)(56012099006)(260925022911599003)(261022113327099003)(261021130227099003)(261026130827099003)(261026135527099003)(261021135927099003)(261021133027099003)(261026140227099003)(261022115727099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261009223027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?f8TZuJo87rYkZHNgWZOjp8o6deP9FQthTzgItaCGtPbUb5gxzc1LxtNoYws1?=
 =?us-ascii?Q?L5Wl6TD74C4ezyd3affeRa/Mwh5RwbdX3FM2wmYTv8PnXfCYinTlkog6zClB?=
 =?us-ascii?Q?/Mxd9z2OQZ5k1238Ksb/LHPUAmaZDspg22qMwEKzrztopLyzyfITXAohTYbJ?=
 =?us-ascii?Q?4bb/zL2qhhjAkZLR9FHGFLh4YqGQBl6NGERBwHgQSR39EIXho0sqQAlnYXgO?=
 =?us-ascii?Q?e4s66aif0robuBU40ysKcxggvBQIx735dJWmZ6SGhcNFxECw6L9pdyhHAAzR?=
 =?us-ascii?Q?8Db1daYIXw0KKoV2hcLSlW9XmxSFdtDfRZLaTjtQDiLBRCZigxJb90lgksSZ?=
 =?us-ascii?Q?pf11iiLszHOjdMipFmoJGX9scq+8FJ32JAOaF3FCkMqrvJQXJxh+jPKADAPQ?=
 =?us-ascii?Q?rTVp0pGu9jYvIX8T5lcWKW3OHQ/6T5Byj37PMLwIoKCbk/aK7OnL8biZMQw8?=
 =?us-ascii?Q?0sGrIgvuo8YTZ0YJKovNpoURHlYiIZPs1VcxRzmZPEiLB0fRAS+ts66mQ5Zz?=
 =?us-ascii?Q?rbi3C6e3/0iY5wqa1fWYjtFZROINUvGTtNppD8aJisbZa24J6z0YuG9I/U7y?=
 =?us-ascii?Q?bRMIHvtWeguXEi/4QRRCB2z3IULUi0QcPRjIMrh+twg7hxkrrHLor1QnhmRr?=
 =?us-ascii?Q?LOhSCdk8J79DhjMhFtanuqV3xpJtG2E7ntDA3GJQbIgCTZc5Z7wKOsdS4QXO?=
 =?us-ascii?Q?SgXN9Khx4WKyw/hv+ZtcJK9ls6m3y6hOOMFStOSo85flZjRB0b/YhikOKFuk?=
 =?us-ascii?Q?Z/hN5R/urmWsBx8e35CrzHqDOA3iKQFuxRSpEwI2uRU63/LAXsOw0yux8fGu?=
 =?us-ascii?Q?/uZbUH1Wls0VG5R0MnFXTlQ0PSBsw3yKEIKfEYpDfEufQVBctmf4oonR12Ah?=
 =?us-ascii?Q?kWqyTmAiCLXukJD9UeWxYNT3ekoNj73vDDLQ6CM6efY6N1VoRBr9AViPC9lH?=
 =?us-ascii?Q?91fK/PrTaQbabh5IRx1njXnQFiTBDxlo3X1dzRYQXVLDaTDjbc9zCm7NQ9OC?=
 =?us-ascii?Q?9lt+jgmnWSscu7p1IqEQpIfBrjid0JX470Fu6/RkoCULMVpvbu1+OhEZmLHc?=
 =?us-ascii?Q?HUS4xlMmdakdNZllPWu4iDzLWhPIIAskMLvB8n7mU4eRNlfV6edTmrB4sVIL?=
 =?us-ascii?Q?3mMAnJyOzYqg+mKZEbhApEIYSDxvPoRleew69J6qyUambEKKmqroKgCB5yee?=
 =?us-ascii?Q?bk1M9lBs/F69lqPMg6goUUYzDIkGPW6btqGSPBGQ3s7uQ2gXUq4iSppMEXdu?=
 =?us-ascii?Q?iGrbwj8lt8FJzfN83WsZnm2FtlFTu8g3fJn4f0Dzjd3dwwHAjWx5KI/O7T+Q?=
 =?us-ascii?Q?fuuLGdD8QMPDOjL8+8poPa/3AszYnxRPJ7cU1cggVQgTx4vWTjrLTbHf0pdr?=
 =?us-ascii?Q?TFykBGsFwiKSBg2csOWxn6zc/38Mr+8qB7HrYraUncUymHUqDVZHaviQLhnp?=
 =?us-ascii?Q?ymspLm7Jxv6Q+85YHrNPGL3RHUhtuCN4EP2KgiTZSa9G3aPqXwLAXJXTUyf3?=
 =?us-ascii?Q?h+3O7RbWGqsUPdz90Qy4q7jzIC7a5/Qrql7phEi9J9XKN1I9mUELtHgJEsz9?=
 =?us-ascii?Q?Y+aBUswCLREd48ZK1soAF9yBC5rP1mNNZ2yemHfYm/pGQ6uQW/KRroetoyrG?=
 =?us-ascii?Q?1vzYSEwyd2tG95IBvQhf0RmuHmIZ7/dwcvGjtSNDvOqnIRXUN4xoXAbgxyRa?=
 =?us-ascii?Q?3Bd0/CoOAq1f16SK7hLirSivYMaiWRouRKLBPsr2IgFRD3Jv2D10wtPRn4oH?=
 =?us-ascii?Q?/axLQRqmBw=3D=3D?=
X-Exchange-RoutingPolicyChecked:
	EJqPBBAF/I+NJp3DU92r7y9aG9iFDHBYV7N2Q+GiBVAe3zy8Q4/wkoivzVUCcVIXDCdBpE3MptqRtvSLSicGPIphp2hH7od+QirgDEhHU3zXwnDtqJYNhCB45NZ+v4AQTksdiEoARbQ40ncBlx2yt//i7t48AbyXOQoepnCHdKfcZ1i/lJNj8hmfhmEv/EGJdgSPPYqRekzoIRPbBqwqkwYJmihb4lIL6fa0vc93JoC1RL+CHfT8FYvT+OcMJMzv7yioJtc81mWthuFEGP85YM3jkpY9ZJJS0YwytIa6oa3FwDfurIkB352iFUlELS0jALNhvqW/LVVYkPT398krUQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	8qK8a9qHBiL+VHF/CRH3HVr56z6dQIHwMxCSza3rgIsXCxWcImmzd9ru5FJytZ9pkfhkzO+9YMQdjXXNLvAl5chb3gEiKxXYwy8tfCyU00vDxzLLJgnF+Inbiu36Ot8XACSsUOLjbWAHz77NRE924BJYWvSPOyCiJkNzuHrC9sGgeOoC7COxgIPgT1ojxgs9zbPUwTFMbSCTGgfO4jPduAwd5yGoKq/K0dEnNBDckye5+rZYB+yVG2thI/O9BN0q0305VSOrD/WbljXFHAltpFaicWm9kAma8vS32pmW/BALKpr2m5u9zT0fbqcR/HzXlOWmKCx0/9ZeDlN4sD5nPCVDoEepID+HYmu136Jbl2bpoHUOkpug0raWHw7REk0FMosTjRxwv1QDlsJYjZOyBtx0VYBu5cP/0Nhja09YljiZ+jKvgTPGYGrwrOPxE2ueItywQ1hhtwzaUp8oJpobtgg8Zl7UlTQ30xi0fGxzGOBXnA3aLlCFF39URJQhU67m3PwHfQppVbDrBDbybA6czhEiqhqTMlbmOvVAsJju6iRwSQDFJis45K0lGTeqOQ7jDQTJj9vqEWov/G6qTfeBkJYUxy1VsaqYn+POFvVlu4wOuZN+pev2i4sJvVUnJKfG
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-Network-Message-Id: 38047841-0649-43f6-5f57-08df54bd579d
X-MS-Exchange-CrossTenant-AuthSource: DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 23:53:50.8083
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cEt3kzGiXieM8DB0oZr8U9puZsweSO3Pe9rj+VuG99GuDjJqF363cKv48gQKMC93rF7O9k1yF6V8BYBx5p938w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX1PPFCF1BCDE1C
X-Authority-Analysis: v=2.4 cv=D8HSufRj c=1 sm=1 tr=0 ts=6b174710 cx=c_pps
 a=vPxqpWRS7xpVHjJhWmL56Q==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22
 a=NEAV23lmAAAA:8 a=SVhvynpJN7uwKH8ekrYA:9 a=7Bw92gUKpM48Eze6:21
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX83NxIcAm30G4
 /vVlCaPuXOm6Y6lNss66e8uAkRzl/ZMdZPqm3WnsDi9scX+ZvnFSWnybw1oo/dIUZLeawWlbWGK
 NVbEHU2eqrLdAYCwdwyJKue6dBXJGQ/Pfn2g+/8WVkjiGGh2mNUpxE2VsNoz7ITYdlrCbKeV665
 5FVI5VkJT1PkRqDYw199hLNUL7Z6GBKSHuX26vu5nq86qdS+A3HpWK3V11JOGF2wIojIDuhqJGH
 g1FCyWBgXGRlL3VBZjMRqmyOocGe+/11rC5DdJJv/vCS3sFUDUXRHORyA1fJ1ozICuBVibbq3gd
 UxhMAHoDvGo1oP0zQpt6Iip50wVRwbzY0m0kOuB50v3V/ycEpLoHHMpoXHByjaeff/qc7dB16c1
 6XXd85xZJdO/cvlJTDF34zaxnb9Q/wTlS3KRKiBT0yTbhBZJG+fNqT71dURm+dPk95LjUmWSLBb
 TMwp1Mj0KOHMAGtvAuw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX6gBQa5/c7QiZ
 jxbRPRbapl4YX4HexVUy45sjyGFejK6nx+zSUbaOMteUzXXS24ltCJLl0T3R7d9n1rLJeyyEZX/
 CEofozXy6zCVmSWurMexnvFH8KtLvwk=
X-Proofpoint-ORIG-GUID: 73UrKXMaPnpmHkQ6ZZcL5rcABb2V7lyD
X-Proofpoint-GUID: 73UrKXMaPnpmHkQ6ZZcL5rcABb2V7lyD
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11989
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 32-bit machines with efficient unaligned access, let inflate_fast()
first run a loop with a 32-bit bit buffer, refilled four bytes at a time
without branches, that copies matches with the same copy_back() as the
64-bit loop.  A refill leaves at least 24 bits in the buffer, enough for a
literal/length code and its extra bits; the distance code gets its own
refill, and its extra bits another when too few bits are left.  The loop
runs while 11 bytes of input and 273 bytes of output space remain (an
iteration writes up to two literals or a match of 258 bytes, which the
copies may overrun by up to 15 bytes).

This is the loop that Mark Adler added to zlib in its change 3491b75ad347
("Speed up inflate_fast() on 32-bit machines."), in the kernel's style.
On big-endian machines its loads swap bytes, as the 64-bit loop's do,
where zlib's 32-bit loop loads a byte at a time.  copy_back() now writes
runs of one byte with two 4-byte stores where long has 32 bits; its code
for 64-bit machines does not change (the x86-64 object code is the same
with GCC 14 and clang 18).

Every call returns what it returned before, with the same output, the
same input and output consumed and the same message, for valid and
damaged streams alike.

Decompression speed in MB/s, before -> after: measured as in the previous
patches, but as 32-bit x86 code (-m32 -march=i686 -msoft-float -mno-sse
..., without -mregparm=3), GCC 11.4, level 6:

                       whole stream  16K in/64K out  4K in/4K out
  Silesia               411 -> 618     386 -> 539     349 -> 404
  Canterbury+Calgary    422 -> 634     398 -> 543     350 -> 388
  enwik8                310 -> 500     289 -> 421     256 -> 296

Levels 1 and 9 are alike.  With clang 20 the gains are +47% to +72%
whole, +33% to +45% in 16K/64K pieces and +2% to +8% in 4K pieces.

Tests, as for the 64-bit loop:
 - Built as 32-bit x86 code with ASan and UBSan, the unpatched and
   patched code decoded 5.1 million streams in lockstep with the same
   results after every call, and gave the right output for 255 million
   splits of periodic data into exact-size output buffers.  The same with
   the 32-bit loop forced on in a 64-bit build.
 - ARMv7 (with this loop) and ARMv5 (without) under qemu-user, and
   big-endian s390x with this loop forced on, 24000 streams each.
 - 30 million libFuzzer runs as 32-bit x86 code, and 7.3 million with the
   loop forced on in a 64-bit build.
 - i386 and arm (multi_v7_defconfig and multi_v5_defconfig) build with
   gzip-compressed images, so that the pre-boot decompressors build this
   code too, and lib/zlib_inflate has no warnings with W=1.

The patch, the tests and the measurements were made with the help of an
AI coding assistant (Claude Opus 5.5).

Link: https://github.com/madler/zlib/commit/3491b75ad347a8560027750e25b1fb0c9e3e5d0c
Signed-off-by: Cody Wu <cody.wu@mbzuai.ac.ae>
---
 lib/zlib_inflate/inffast.c | 207 ++++++++++++++++++++++++++++++++++++-
 lib/zlib_inflate/inffast.h |  13 ++-
 2 files changed, 210 insertions(+), 10 deletions(-)

diff --git a/lib/zlib_inflate/inffast.c b/lib/zlib_inflate/inffast.c
index c664bc2..76fe1a5 100644
--- a/lib/zlib_inflate/inffast.c
+++ b/lib/zlib_inflate/inffast.c
@@ -27,7 +27,7 @@ get_unaligned16(const unsigned short *p)
 	return mm.us;
 }
 
-#ifdef INFLATE_FAST64
+#if defined(INFLATE_FAST64) || defined(INFLATE_FAST32)
 /*
  * Copy len >= 1 bytes from dist bytes back in the output to out, and return
  * out + len.  It may write up to fifteen bytes after out + len, so the caller
@@ -53,10 +53,12 @@ static __always_inline unsigned char *copy_back(unsigned char *out,
 			from += 8;
 		} while (out < stop);
 	} else if (dist == 1) {		/* a run of one byte */
-		unsigned long run = *from * 0x0101010101010101UL;
+		unsigned long run = *from * (~0UL / 0xff);
 
 		do {
-			__builtin_memcpy(out, &run, 8);
+			__builtin_memcpy(out, &run, sizeof(run));
+			if (sizeof(run) == 4)
+				__builtin_memcpy(out + 4, &run, 4);
 			out += 8;
 		} while (out < stop);
 	} else {
@@ -65,7 +67,7 @@ static __always_inline unsigned char *copy_back(unsigned char *out,
 		 * first dist are right; the next step rewrites the rest.
 		 */
 		do {
-			unsigned long v;
+			unsigned long long v;
 
 			__builtin_memcpy(&v, from, 8);
 			__builtin_memcpy(out, &v, 8);
@@ -75,7 +77,9 @@ static __always_inline unsigned char *copy_back(unsigned char *out,
 	}
 	return stop;
 }
+#endif
 
+#ifdef INFLATE_FAST64
 /*
  * The eight bytes at p as a little-endian number.  __builtin_memcpy() keeps
  * the load inline where the pre-boot code builds with -fno-builtin.
@@ -256,6 +260,192 @@ dodist:
 }
 #endif /* INFLATE_FAST64 */
 
+#ifdef INFLATE_FAST32
+/*
+ * The four bytes at p as a little-endian number.  __builtin_memcpy() keeps
+ * the load inline where the pre-boot code builds with -fno-builtin.
+ */
+static __always_inline unsigned int load32_le(const unsigned char *p)
+{
+	unsigned int v;
+
+	__builtin_memcpy(&v, p, sizeof(v));
+#if __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
+	v = __builtin_bswap32(v);
+#endif
+	return v;
+}
+
+/*
+ * Input and output that each iteration of inflate_fast32() may use: three
+ * refills of four bytes (the first two advancing by up to three each), and
+ * up to two literals or a match of up to 258 bytes, which copy_back() may
+ * overrun by up to fifteen.
+ */
+#define FAST32_IN	11
+#define FAST32_OUT	(258 + 15)
+
+/* two literals from the root table fit in the 24 bits of a refill */
+#if 2 * LENBITS > 24
+#error "LENBITS is too large for inflate_fast32()"
+#endif
+
+/*
+ * Decode with a 32-bit bit buffer while FAST32_IN bytes of input and
+ * FAST32_OUT bytes of output space remain.  A refill leaves at least 24 bits
+ * in the buffer, enough for a literal/length code and its extra bits (at most
+ * 20) or for a distance code (at most 15).  So the distance code gets its own
+ * refill, and its extra bits another when too few bits are left for them.
+ * Returns at the end of a block, on an error, or at those limits, with fewer
+ * than eight bits in the buffer; inflate_fast()'s byte-wise loop then
+ * continues.
+ */
+static __always_inline void inflate_fast32(z_streamp strm,
+					   struct inflate_state *state,
+					   unsigned char *beg,
+					   const unsigned char **inp,
+					   unsigned char **outp,
+					   unsigned long *holdp,
+					   unsigned int *bitsp)
+{
+	const unsigned char *in = *inp;
+	unsigned char *out = *outp;
+	unsigned int hold = *holdp;
+	unsigned int bits = *bitsp;
+	const unsigned char *last = in + (strm->avail_in - FAST32_IN);
+	unsigned char *end = out + (strm->avail_out - FAST32_OUT);
+	const code *lcode = state->lencode;
+	const code *dcode = state->distcode;
+	unsigned int lmask = (1U << state->lenbits) - 1;
+	unsigned int dmask = (1U << state->distbits) - 1;
+	const code *here;
+	const unsigned char *from;
+	unsigned int op, len, dist;
+
+	do {
+		hold |= load32_le(in) << bits;
+		in += (31 - bits) >> 3;
+		bits |= 24;
+		here = lcode + (hold & lmask);
+		if (here->op == 0) {	/* a literal, and maybe a second */
+			hold >>= here->bits;
+			bits -= here->bits;
+			*out++ = (unsigned char)here->val;
+			here = lcode + (hold & lmask);
+			if (here->op == 0) {
+				hold >>= here->bits;
+				bits -= here->bits;
+				*out++ = (unsigned char)here->val;
+			}
+			continue;
+		}
+dolen:
+		op = here->bits;
+		hold >>= op;
+		bits -= op;
+		op = here->op;
+		if (op == 0) {				/* literal */
+			*out++ = (unsigned char)here->val;
+		} else if (op & 16) {			/* length base */
+			len = here->val;
+			op &= 15;			/* number of extra bits */
+			len += hold & ((1U << op) - 1);
+			hold >>= op;
+			bits -= op;
+			hold |= load32_le(in) << bits;	/* for the distance code */
+			in += (31 - bits) >> 3;
+			bits |= 24;
+			here = dcode + (hold & dmask);
+dodist:
+			op = here->bits;
+			hold >>= op;
+			bits -= op;
+			op = here->op;
+			if (op & 16) {			/* distance base */
+				dist = here->val;
+				op &= 15;		/* number of extra bits */
+				if (bits < op) {	/* for long distances */
+					hold |= load32_le(in) << bits;
+					in += (31 - bits) >> 3;
+					bits |= 24;
+				}
+				dist += hold & ((1U << op) - 1);
+#ifdef INFLATE_STRICT
+				if (dist > state->dmax) {
+					strm->msg = (char *)"invalid distance too far back";
+					state->mode = BAD;
+					break;
+				}
+#endif
+				hold >>= op;
+				bits -= op;
+				op = (unsigned int)(out - beg);	/* max distance in output */
+				if (dist <= op) {
+					out = copy_back(out, dist, len);
+					continue;
+				}
+				op = dist - op;		/* distance back in window */
+				if (op > state->whave) {
+					strm->msg = (char *)"invalid distance too far back";
+					state->mode = BAD;
+					break;
+				}
+				from = state->window;
+				if (state->write == 0) {	/* very common case */
+					from += state->wsize - op;
+				} else if (state->write < op) {	/* wrap around window */
+					from += state->wsize + state->write - op;
+					op -= state->write;
+					if (op < len) {	/* end of window, then start */
+						memcpy(out, from, op);
+						out += op;
+						len -= op;
+						from = state->window;
+						op = state->write;
+					}
+				} else {			/* contiguous in window */
+					from += state->write - op;
+				}
+				if (op > len)
+					op = len;
+				memcpy(out, from, op);
+				out += op;
+				len -= op;
+				if (len)			/* rest from output */
+					out = copy_back(out, dist, len);
+			} else if ((op & 64) == 0) {	/* 2nd level distance code */
+				here = dcode + here->val + (hold & ((1U << op) - 1));
+				goto dodist;
+			} else {
+				strm->msg = (char *)"invalid distance code";
+				state->mode = BAD;
+				break;
+			}
+		} else if ((op & 64) == 0) {		/* 2nd level length code */
+			here = lcode + here->val + (hold & ((1U << op) - 1));
+			goto dolen;
+		} else {
+			if (op & 32) {			/* end-of-block */
+				state->mode = TYPE;
+			} else {
+				strm->msg = (char *)"invalid literal/length code";
+				state->mode = BAD;
+			}
+			break;
+		}
+	} while (in <= last && out <= end);
+
+	/* return the whole bytes not used, leaving fewer than eight bits */
+	len = bits >> 3;
+	in -= len;
+	bits -= len << 3;
+	*inp = in;
+	*outp = out;
+	*holdp = hold & ((1U << bits) - 1);
+	*bitsp = bits;
+}
+#endif /* INFLATE_FAST32 */
+
 /*
    Decode literal, length, and distance codes and write out the resulting
    literal and match bytes until either not enough input or output is
@@ -350,6 +540,13 @@ void inflate_fast(z_streamp strm, unsigned start)
 			goto leave;
 	}
 #endif
+#ifdef INFLATE_FAST32
+	if (strm->avail_in >= FAST32_IN && strm->avail_out >= FAST32_OUT) {
+		inflate_fast32(strm, state, beg, &in, &out, &hold, &bits);
+		if (state->mode != LEN || in >= last || out >= end)
+			goto leave;
+	}
+#endif
 
     /* decode literals and length/distances until end-of-block or not enough
        input data or output space */
@@ -545,7 +742,7 @@ void inflate_fast(z_streamp strm, unsigned start)
         }
     } while (in < last && out < end);
 
-#ifdef INFLATE_FAST64
+#if defined(INFLATE_FAST64) || defined(INFLATE_FAST32)
 leave:
 #endif
     /* return unused bytes (on entry, bits < 8, so in won't go too far back) */
diff --git a/lib/zlib_inflate/inffast.h b/lib/zlib_inflate/inffast.h
index 5614583..ed393a0 100644
--- a/lib/zlib_inflate/inffast.h
+++ b/lib/zlib_inflate/inffast.h
@@ -9,14 +9,17 @@
  */
 
 /*
- * On 64-bit machines with efficient unaligned access, inflate_fast() first
- * runs a loop that refills the bit buffer eight bytes at a time and copies
- * matches eight or sixteen bytes at a time.  The test is on the compiler's
- * long rather than CONFIG_64BIT because some pre-boot code is built as 32-bit
- * code for a 64-bit kernel (the powerpc boot wrapper of a big-endian kernel).
+ * On machines with efficient unaligned access, inflate_fast() first runs a
+ * loop that refills the bit buffer eight bytes at a time on 64-bit machines,
+ * or four bytes at a time on 32-bit ones, and copies matches eight or sixteen
+ * bytes at a time.  The test is on the compiler's long rather than
+ * CONFIG_64BIT because some pre-boot code is built as 32-bit code for a
+ * 64-bit kernel (the powerpc boot wrapper of a big-endian kernel).
  */
 #if defined(CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS) && __SIZEOF_LONG__ == 8
 #define INFLATE_FAST64
+#elif defined(CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS) && __SIZEOF_LONG__ == 4
+#define INFLATE_FAST32
 #endif
 
 void inflate_fast (z_streamp strm, unsigned start);
-- 
2.52.0.windows.1


