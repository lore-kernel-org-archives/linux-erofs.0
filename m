Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B24D606A31D
	for <linux-erofs@archiver.kernel.org>; Tue,  8 Dec 2026 00:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=NHFz5ObP;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=EASm00Sc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjzvH5gVqz2y89;
	Tue, 08 Dec 2026 11:12:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip=66.159.254.51 arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796688779;
	cv=pass; b=EvB5g3VyZVCfyfQ9KEmvzasEoA0PNEE3J9mOyzdcxZmgteSYhtCC7sHB4b+pKzUCFVup+hMfx3AyXgUYGLj3fwijtm8Ixnh1AJqo74qzvS8MtdFSyD1z0VncfC3edc5HFRm0ETzt7/RhZjN8QXOX2m3J4z2Ia84GHGqi6jXYWYcyzrut6HnwFb1H7qnqUBGDanhuO+jX72E4ksBlZ9mSRsTpt9QqI3C0tWqEktzDVVF0m9WZPOv7+ibtHLqS5PeFpFyPF2WIHvKS1SBK9w5IuIr/KRuiLwTol0tNp9+StScS8dOQh5NFpdu3dz6DkUbdDUDykksJ/8mh14TsljP4Bg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796688779; c=relaxed/relaxed;
	bh=VZI9CqZs/5BAxFXphMLERqsZW15lOqvK6Ls/KHtPq6c=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=OyibtTbP8h0F2J3PiS7+eyDUDYGyeRL0KPtNHeTjtaqPLUI1vqW7dQxcFl8OHYA06IJQ3X8eoAzT9jwO28Trl0/MQCbO7KyZc4xvlrl+RwsuKoJo1y8Xnp42jd4e4icxGRRTsKpbpnqLNn1pRT7gOKDGo0Iq1SD37CCfIELRamsMTituV3Cqqkybe/5HOMBVYIYN8fkk6nyCP5hdr4ylm+dVRA6jO+gIIgjIaakXZnnpu8B08zS0rzKDhXVExGUSEmTaaz5xVluHu+FZhH1e/JeacUmAESaYyWa+jiosbbAy7z90LJ8+WzQ8yODFEBr6ea1j8d7l77ZcZWlY23WWbQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae; dkim=pass (2048-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=NHFz5ObP; dkim=pass (1024-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=EASm00Sc; dkim-atps=neutral; spf=pass (client-ip=66.159.254.51; helo=mx18-00a35602.pphosted.com; envelope-from=cody.wu@mbzuai.ac.ae; receiver=lists.ozlabs.org) smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=NHFz5ObP;
	dkim=pass (1024-bit key; unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=EASm00Sc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=mbzuai.ac.ae (client-ip=66.159.254.51; helo=mx18-00a35602.pphosted.com; envelope-from=cody.wu@mbzuai.ac.ae; receiver=lists.ozlabs.org)
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjzvG420rz2xqL
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 11:12:58 +1100 (AEDT)
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NOUZt4060808;
	Tue, 8 Dec 2026 03:53:46 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=sel1; bh=VZI9C
	qZs/5BAxFXphMLERqsZW15lOqvK6Ls/KHtPq6c=; b=NHFz5ObPs0aNJ5wOcYMDb
	eybAfTVbkg5HfTB+7rIdlMtcd7wylBCVhW/jDISiU6Cx+Sx3gHTs2SYQEapatZYX
	sxs3+mpARu3hEcePbvr/9KEfV7zoEMVpwqeZAM5bbCURN48eS8igDsMR6nT/pwyR
	E1G+srLaVQeSJdtXxb6pvlziX5QU44pnAqQ7qey+ZdZqZrG8R/9Wk2iBp5nDWjP1
	QbItffgufMAOAfH+oxb15NGsH2R6GkXP5bk/Iz9nSFpSrRDlZjXndILvGJtBu3yQ
	flR214M4QOjJ6URr+epunqev2rqy3Vi8I8SkyRbQ8mUVWDhUUo/dV6KHepABBwW2
	w==
Received: from au1p273cu002.outbound.protection.outlook.com (mail-uaecentralazon11020137.outbound.protection.outlook.com [52.101.159.137])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4jcsb6hexy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 03:53:46 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DiToKKDJUg+N+Kmm93/xbIFcT3J0EVo1vj84ueVLknvW+d0DUw9CZN9Fs187c0Cv1x4pIP1MN7nweVf40eJ/I6EBxAGn5uYsnqLjidPFJwoXUT78TYVJuP/vXDcsEGTq2Jg27rTDzHQzjMgS2xNviAstfnOUPmP8P/HKtrWsC9V8ko6PBuV3Y+XtozOVus/Ud0gBrFIxosB1Y3VyLfQEm/Fw72Dvw6A3tGcWr8fCnPnArPuA7ggyhlHvEYC6Bq+Tk56UwvaGIBGIgmfK+WuJ0hL1V4wY2YyqGBbpHCD37aKZlfFtT94BcBwX98PP6LYDyaS83NhH5mP3COzUmywKrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VZI9CqZs/5BAxFXphMLERqsZW15lOqvK6Ls/KHtPq6c=;
 b=AlrWz0JBNoj2zIMsfO8qDv6Z8FhRz3fCGTuIkg99fRglReJyViwlOdI8tc6l5Ywc7UPfEJ8/BHoq4FhuK8lqb9jAb9EYFXO9dgadL74g2X767UgHLkpzPSgESfrfnbh6hSifQ4kxbCKSPwtmZmHWkfMerix/JMegHssJjh8i9g3QESBkVeZBhLgst0SoO9EiJSDRj9DdmsT6OnhQ7WscrKs5TxwbhgJ0vfQCwn/G/YZZVFdQCOSR91mucVqSX88enYIYL7AkXSNVRXvlAEOUSFdpjShb3+95xKb54s+ssY3VMnGmtC4GT86mwXs9ziBTAY+Ad3p8+x1ZR3Y3P4dvjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VZI9CqZs/5BAxFXphMLERqsZW15lOqvK6Ls/KHtPq6c=;
 b=EASm00Sc3ftne/cC1y3LLmnttgW/8WsBHi/Nz7BKdfz+/p/V/xixL+chutbqD+9rpP21ymi609Uc3sf7Svfpn98twAKww6L8pFY8CZ4F4Lvs5KyO+kEqFtNwhlyy7g+0hIqRedPelH+X4aRqx9o4mF7qQrQjcqQvWQcPqRqA1+o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
Received: from DX6P273MB2314.AREP273.PROD.OUTLOOK.COM (2603:1086:300:c1::5) by
 DX1PPFCF1BCDE1C.AREP273.PROD.OUTLOOK.COM (2603:1086:308::1a9) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 23:53:44 +0000
Received: from DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 ([fe80::fe49:7015:de37:9815]) by DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
 ([fe80::fe49:7015:de37:9815%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 23:53:44 +0000
From: Cody Wu <cody.wu@mbzuai.ac.ae>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Gao Xiang <xiang@kernel.org>, linux-erofs@lists.ozlabs.org,
        linux-kernel@vger.kernel.org, Cody Wu <cody.wu@mbzuai.ac.ae>
Subject: [PATCH 2/3] lib/zlib_inflate: speed up inflate_fast() on 64-bit machines
Date: Mon,  7 Dec 2026 15:52:23 -0800
Message-ID: <20261207235224.1685-3-cody.wu@mbzuai.ac.ae>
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
X-MS-Office365-Filtering-Correlation-Id: cc5b9f30-d6b3-4156-144b-08df54bd5414
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|786006|366016|376014|52116014|1800799024|11063799006|5023799004|6133799003|18002099003|22082099003|3023799007|10067099003|56012099006|261022113327099003|261021130227099003|261026130827099003|261026135527099003|261021135927099003|261021133027099003|261026140227099003|261022115727099003|261028144727099003|261026121527099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261021123027099003|261009223027099003|38350700014;
X-Microsoft-Antispam-Message-Info:
	697L941DzUQRLQ0q6Ymf8yXu270GJE8lxKtIjcd9qGmlYLtyli/qSfV4+7jeSkTuHpNfTGkJmK8nbemmCE1w1VtvZ9f2qZMNA0lbxd86PjWBIf0OZJ3MgDOD103aPKDNNWp38HzbF6l04VwotT7z3u86Wr8YofBOnjJ5we5YEYw0pKaYDDmMh8ThmBhFdagxzsD3Ku0xdizbzsdwOsfTYgpFVBTqDH23MYhECiCJKqeQ36xWZYsZ9/y+9c212ERX1agluKgOTNBezAwUxlgaAMA4HjH4ioWuiNGN/bNZS05VFBVZJbmj940TO+EytfO2NOoXQ10eiU+YJYZnud3qU7ULvG1Wl+gLZ1xgAbgsB0rZYvOmlG4jj6OhzYrbZzPSg0vfYexNLrTOLaMUN48R1ZpOAGRm4MdPF9atxSAjeGbAFBEtj2iYR0tGBbnH8I2fYE3vBr3rC+EhLbD/CgkJfwYhq2X+ySDRkkgJ8NocBOpzAIYRY7U63VSGdtiVbQobMUT9wDgVD16rqlqWIkW5cH/8PFYzlwmIIK6iSIccVTUJl2PpT2cTlWd/d2uxZu6Siuxnpuuvar1yjOdbgj1XhTVfpr1o27LFKZL8Xb5JmpBkRcvthxeY1I1LHIHGLXWtyGOBv8Mu5GmoLyjW7bnJHqF8QcT+pDCD0pNZC1zp+XN9Y25w71BEeoMR/YH2A1imTUzCqSbbxwOcrUp1XWO41+hnMuJFBKW2g2F3xPRQrFE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX6P273MB2314.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(786006)(366016)(376014)(52116014)(1800799024)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(3023799007)(10067099003)(56012099006)(261022113327099003)(261021130227099003)(261026130827099003)(261026135527099003)(261021135927099003)(261021133027099003)(261026140227099003)(261022115727099003)(261028144727099003)(261026121527099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261009223027099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ne0Ej53oCEf42mC+tpb6WQaP2Gl8YPJpg6g4OakCyGjGkksgV2nUrqPrBf4I?=
 =?us-ascii?Q?WSSOWGUCOw0BpUlEywElFqGnv5HB6xSw7nOs8IzdtbIqHugifHpae0OUOwXW?=
 =?us-ascii?Q?J4qTp1zY1IrbYK/S2ImXgmJ7EBfcVDpyhXQrDZl8eTiLzz6M+YqxMs94e8cF?=
 =?us-ascii?Q?XH3hTGCVIBryGdkG15seDgxmMtEKNxP+WU5jpVpMv0EjRqikTCRqALcY4VKZ?=
 =?us-ascii?Q?vPdajFF2n12utBFu8dRpWdJ4AIjzBRu+j88KsBjqPVkQbXo0RfbA9jGnNZQ/?=
 =?us-ascii?Q?TpCi0cKf0viNWGp8pEh1fdhBvEB7SuWb5xLM6m7s3mQ7tKcm5ylv3K3zMhVz?=
 =?us-ascii?Q?ar8+SWoRtPuWXzdf1MSpg6deToBqrMbXX2O2fOxdhxL3UKqgYGfGw4gURJdw?=
 =?us-ascii?Q?f2fdt1oA9EUxrffxQYkoQs8h/32wZUygyxo1hyxdx6FnmXb7kHIpqB+s/Btq?=
 =?us-ascii?Q?z7ibjpkRCQbxb9zLUGpyRB3GEOSbgr6RRTDHbREUuNcQzRWAReuIDDnCl6c+?=
 =?us-ascii?Q?MgpUVMgLxnS1dY3m0kzEoawD+sgiZA4lmS3QcAO1e2BarC/0K6KHNJZPDWRo?=
 =?us-ascii?Q?M86gN39ECplq7LIEFMX65kMc4MMckSmi82/nrIqihyE6bJvS2QEdgzjtrQd8?=
 =?us-ascii?Q?stOC42VOx0GuPgJAjdguvpjcfq6H0ML7Uu/AHsZe+ruI2aP6z//DxDiZZEUa?=
 =?us-ascii?Q?32204pynLS+wQNIWEsuYq7iIW2ppCrTP4bBVsQk9f7hhJ2XeoTz1500/7uOZ?=
 =?us-ascii?Q?5u80kco1qJbiyA2YAv3CYZRaOptbeyme1N0Gm3Y46OCDuGWg2q7ZYcDQmeje?=
 =?us-ascii?Q?3F1XkSaAq/nHl9AyusTTtRJffw1YUyDNlec5En4j74GLv/yC1RKQSmcfqDSM?=
 =?us-ascii?Q?5VycoP8Y+IJlQZdXrqC1vkZOJknrS1Fl4/Nri5bsEg1R3iRC6hgIczy5FggR?=
 =?us-ascii?Q?iC++tAXIpVo9kevr8jj3ohJ+0F6C793QUS1kuFRnBTlHvumP/afPb25Ywv3y?=
 =?us-ascii?Q?WO8lny/1e2P/rZ+qY2XoeM3EQ9sTSVVR4DjmIjIM+rRmLx+31MKzmK+ApBtt?=
 =?us-ascii?Q?dchtdags0//S8BbdVcNsIYFHJsivsp76Gqw16DsuVDGmk5Zpz1JSClHLEzDo?=
 =?us-ascii?Q?hVEzRjc0gPCPTC4AXc40yWATiodmyxT0oaGrIz7WfexjxZS7D6fp7NlZOW/X?=
 =?us-ascii?Q?XpF0Ycvr/tPZd29NJ1QqkRS7c0GeJI5txZOBd2EFWX79sThJumpZSPq4Da1C?=
 =?us-ascii?Q?ictc76aWJsj6Rz789vwVkHSyRpYJghoFndKclKq9v/zOwW1CH+SMPaMWNsLH?=
 =?us-ascii?Q?To8/swCjYYi+4cmxHaSQTCgqqwJKeCzsNU1PJ0X/K8cAkFTp+b7hT7gdl35g?=
 =?us-ascii?Q?/jJfa1v4WmuCBNW/42bo8udJ3tLMQVBugRxkcHCJHEh2bmDe4vIpkY4yM3DI?=
 =?us-ascii?Q?VYtXgQSJiuD4cjr6BUP6DfOaK6a7rsJ40/erbvbUWgbAvHG/I6iton+qAR5K?=
 =?us-ascii?Q?R7DszYe+6SVpYcRCYNdyFPBlEKLvn6DBOX7ZsXB87oRdQx9MUViKogHpc2L+?=
 =?us-ascii?Q?FfQaxBRf0ixE20iqzXpBxt/0odxAqwvc3i5EPZdgowe/qaqyljvdS2wb6pu8?=
 =?us-ascii?Q?RO1h0LebEbvY2lujjDCjrh31ONpRain2bSIqU/OuB2Is2Yhh/acHdZueI274?=
 =?us-ascii?Q?Po9rCmxu8IlWzuOS/6GsMnHNSp50ElliipmdUFINU/zVLJha7I1cCWtTw0kb?=
 =?us-ascii?Q?zkEl65rkbw=3D=3D?=
X-Exchange-RoutingPolicyChecked:
	feW4KIZccTCJkSHxuZfDwiAFh7ugZNsH1IEHI/mpbsLqoPMnzWlZ+DsinvSKO9Ngc0fl4p65YpQb2/6wwtQdrYRfEQ0i99CGX9ZI9CkcaZcdDHYjcWRBJ2on+rqUOTOonzoxXwY5WFhfnfmfVmfQsZOc2U1czIBAazWle+ZCqf7osFqNpXXPvQUzcLe58qLoh0S45pZb6lavQNmkWK5juTZFdeyerg+O94RIbwgQMkB28KqxW957jT0buC/bOntCW/ZbxEJguDIt96+93yWrGzPlLlG54E08g9tbq/6BFCURWIUYf/QGl9pMG38Ql8XiUKp6jmXvuWwxA1hzO8XCMg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	KgTeWHLQmkF/+8aBXgPw7Y4Ex7T641rDMGWOGmagBGRCzJkgtrIoTnW16YIqXp2ZjkzqYtZyycE3m8qk3cMdm70dwP0x1TqFZxHiVKG8wBGKbPGXbRNPDQP2CH+njb8+rqRMNQjs8YAuP5m3AL60LSlv95IRrBComHPO7EfoRjfDQfCsot0lhJ53jCMiaNznwIYAkRfIHiHPgYYNARvR9L23pzF52o0Zu14G9PQ4EG3+85Aos33rPFGU28VxhNx+Ir0oiobw8QmMCEeaguu8p9kNAfhdJ+L+JfBUmKVQGX0aGMBvCrK/ltgajDaSWtESxRRmbbsWO6bvF8qV+uKGk4yDAvpD8a+LL6TZadijDteRSNe1EbGGnI/HmSrZ6Y3jaGB4TOca8vsIZqRBOhveL1fljynEa+YRV0bJG33YLzD0/F7ZdZ8y0kXliBwRriQDP0niLjSw9KW2oiCEUnrVWVDm9dV+Hzyz9ADBiqqOwXxXpDDnZS92gTwYyhAs8oSLAte2zB1jyOCue22rNQrlVPu9A4cDpzMAtKYw8y2arrb4zHk5vY60L0j95S7dvivvG3ggvxdZZlRAn4jdAh92H7I6h0yNdtBrB5ZIcogyVgYnosj+touMo7rfbOZRotc1
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-Network-Message-Id: cc5b9f30-d6b3-4156-144b-08df54bd5414
X-MS-Exchange-CrossTenant-AuthSource: DX6P273MB2314.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 23:53:44.8691
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ObXR19bFxeQGcvtvydKqr0ubEgfWU4cIPdbwUAYhPfPQDtsbXZqS8RVKbtmpMX/bcj+8PbTmYXigfe5mfW9eCw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DX1PPFCF1BCDE1C
X-Authority-Analysis: v=2.4 cv=D8HSufRj c=1 sm=1 tr=0 ts=6b17470a cx=c_pps
 a=Xf9cl28oHtMfzi5FYwYYPg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22
 a=NEAV23lmAAAA:8 a=bX_i_gHDE-L_wEL_hKAA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX/jHYHYEkx+mK
 5nMGy0FQkcvPui300NML4+k0y1DcyJBkPWQqws2mr+JruuQJeMX9xANwOI3HZUhAwsoDcWATND1
 vpuFKiXjOyJyBODiRmG6OlzEHEF+0k+RNSshstaB0XSg/tUBA3do7Ws3IldD3RQiAByogecA4zL
 6f4D8Y82DBLr0uxwla9+DCJ+qoMPn7RPQ1M0CCu+tAl8A1jm8fhhb93WukkZ7rM9vow6p/p6pgo
 +IwIuru+Vflq9KaApqT/KMS0xOyeIlv3TMxbAvvy4w2t6l7Z8ULWzMYMs9trEbYrNa5udID5/aQ
 00lFn48lIxhTRvWvDozquv/fiXnW7TH7LpjhYTgcMZ8IHWeOE82chkczXD+9GZfI9er4y5K4bqN
 Bbfw2lPHIu749PbeYPNaHD1n712HpAQArRvltZk6JiDdtdJbTMP5bSleY7MHJOafyxThrzEW9Js
 fKCSizQzzn1QUJnWq4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4NSBTYWx0ZWRfX30RvUsYWSnI/
 sbMzknHE3pT6DuKgpom/ko4GNllgHHa9B7XoHK3dvF7UO/yrVxTk6+3I/s3nInoAG8UlKotxEe8
 9I/+Ga5gLibkHlbJ9XlpftPMDtVS0DE=
X-Proofpoint-ORIG-GUID: UMynSaLKMQpgSclcaKaKE-xXX744nbTl
X-Proofpoint-GUID: UMynSaLKMQpgSclcaKaKE-xXX744nbTl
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

inflate_fast() refills its bit buffer a byte at a time and copies matches
two bytes at a time.  On 64-bit machines with efficient unaligned access,
let it first run a loop that

 - keeps a 64-bit bit buffer, refilled eight bytes at a time, once per
   length/distance pair or per up to three literals;
 - copies matches sixteen bytes at a time for distances of 16 or more,
   eight at a time for distances of 8 to 15, and for distances of 1 to 7
   writes eight bytes per step and advances by the distance;
 - runs while 16 bytes of input and 275 bytes of output space remain (two
   literals and a match of 258 bytes, which the copies may overrun by up
   to 15 bytes); the existing loop then finishes as before.

This is the 64-bit loop of zlib, from its commits fc3dc8a7c0cb ("Speed up
inflate with 64-bit fetches and wide match copies."), fd3c7155de0e ("Use a
byte swap for inflate_fast() loads on big-endian machines.") and
16697f8310ef ("Remove a test in inflate_fast() that is never true."), in
the kernel's style.  (zlib also keeps its inflateBack() off this loop; the
kernel has no inflateBack().)

32-bit machines and those without efficient unaligned access keep the
current code.  The test is on __SIZEOF_LONG__ rather than CONFIG_64BIT,
because the powerpc boot wrapper of a big-endian 64-bit kernel is 32-bit
code.

Every call returns what it returned before, with the same output, the
same input and output consumed and the same message, for valid and
damaged streams alike.

Decompression speed in MB/s, before -> after, measured as in the previous
patch (x86-64, GCC 14.2, level 6):

                       whole stream  16K in/64K out  4K in/4K out
  Silesia               511 -> 800     474 -> 704     419 -> 550
  Canterbury+Calgary    517 -> 839     485 -> 732     418 -> 546
  enwik8                373 -> 654     344 -> 557     300 -> 402

Levels 1 and 9 are alike.  With clang 20 the gains are +61% to +85%
whole, +50% to +70% in 16K/64K pieces and +28% to +39% in 4K pieces.

Tests:
 - Built in user space with ASan and UBSan, the unpatched and patched
   code decoded streams in lockstep and gave the same results after every
   call: 1.28 million streams with this patch, and 5.1 million with the
   whole series, whose 64-bit code is the same.  The streams cover zlib
   levels 0-9, every strategy, windows of 9 to 15 bits and flush points,
   and half of them are damaged; input and output are given whole, in
   4K/4K or 16K/64K pieces, or in random pieces of 0 to 65536 bytes.  Also
   on arm64, ppc64le and big-endian s390x under qemu-user, and in
   36 million libFuzzer runs.
 - Every split of the output of 96 streams of periodic data, each output
   piece in a buffer of exactly its size under ASan, 255 million decodes.
 - With gzip-compressed images, so that the pre-boot decompressors build
   this code too, x86_64 and i386 build with this patch, and arm64,
   ppc64le and s390x (with DFLTCC) with the whole series; lib/zlib_inflate
   has no warnings with W=1.

The patch, the tests and the measurements were made with the help of an
AI coding assistant (Claude Opus 5.5).

Link: https://github.com/madler/zlib/commit/fc3dc8a7c0cba1550bfeb4b815cac87c8f6fe70a
Link: https://github.com/madler/zlib/commit/fd3c7155de0e7cae0f129e2fc2fa4d2df07f170d
Link: https://github.com/madler/zlib/commit/16697f8310ef64707ff25a9c90754ab79431fc6a
Signed-off-by: Cody Wu <cody.wu@mbzuai.ac.ae>
---
 lib/zlib_inflate/inffast.c | 241 +++++++++++++++++++++++++++++++++++++
 lib/zlib_inflate/inffast.h |  11 ++
 2 files changed, 252 insertions(+)

diff --git a/lib/zlib_inflate/inffast.c b/lib/zlib_inflate/inffast.c
index 2843f9b..c664bc2 100644
--- a/lib/zlib_inflate/inffast.c
+++ b/lib/zlib_inflate/inffast.c
@@ -27,6 +27,235 @@ get_unaligned16(const unsigned short *p)
 	return mm.us;
 }
 
+#ifdef INFLATE_FAST64
+/*
+ * Copy len >= 1 bytes from dist bytes back in the output to out, and return
+ * out + len.  It may write up to fifteen bytes after out + len, so the caller
+ * must have that room.
+ */
+static __always_inline unsigned char *copy_back(unsigned char *out,
+						unsigned int dist,
+						unsigned int len)
+{
+	const unsigned char *from = out - dist;
+	unsigned char *stop = out + len;
+
+	if (dist >= 16) {		/* sixteen at a time, no overlap */
+		do {
+			__builtin_memcpy(out, from, 16);
+			out += 16;
+			from += 16;
+		} while (out < stop);
+	} else if (dist >= 8) {		/* eight at a time, no overlap */
+		do {
+			__builtin_memcpy(out, from, 8);
+			out += 8;
+			from += 8;
+		} while (out < stop);
+	} else if (dist == 1) {		/* a run of one byte */
+		unsigned long run = *from * 0x0101010101010101UL;
+
+		do {
+			__builtin_memcpy(out, &run, 8);
+			out += 8;
+		} while (out < stop);
+	} else {
+		/*
+		 * Distances 2 to 7: eight bytes per step, of which the
+		 * first dist are right; the next step rewrites the rest.
+		 */
+		do {
+			unsigned long v;
+
+			__builtin_memcpy(&v, from, 8);
+			__builtin_memcpy(out, &v, 8);
+			out += dist;
+			from += dist;
+		} while (out < stop);
+	}
+	return stop;
+}
+
+/*
+ * The eight bytes at p as a little-endian number.  __builtin_memcpy() keeps
+ * the load inline where the pre-boot code builds with -fno-builtin.
+ */
+static __always_inline unsigned long load64_le(const unsigned char *p)
+{
+	unsigned long v;
+
+	__builtin_memcpy(&v, p, sizeof(v));
+#if __BYTE_ORDER__ == __ORDER_BIG_ENDIAN__
+	v = __builtin_bswap64(v);
+#endif
+	return v;
+}
+
+/*
+ * Input and output that each iteration of inflate_fast64() may use: two
+ * refills of eight bytes (the first advancing by up to seven), and up to two
+ * literals followed by a match of up to 258 bytes, which copy_back() may
+ * overrun by up to fifteen.
+ */
+#define FAST64_IN	16
+#define FAST64_OUT	(2 + 258 + 15)
+
+/*
+ * Decode with a 64-bit bit buffer while FAST64_IN bytes of input and
+ * FAST64_OUT bytes of output space remain.  The buffer is refilled once per
+ * length/distance pair or per up to three literals, so each literal/length
+ * code starts with at least 56 bits in it, enough for a length/distance pair
+ * (at most 48 bits).  Returns at the end of a block, on an error, or at those
+ * limits, with fewer than eight bits in the buffer; inflate_fast()'s
+ * byte-wise loop then continues.
+ */
+static __always_inline void inflate_fast64(z_streamp strm,
+					   struct inflate_state *state,
+					   unsigned char *beg,
+					   const unsigned char **inp,
+					   unsigned char **outp,
+					   unsigned long *holdp,
+					   unsigned int *bitsp)
+{
+	const unsigned char *in = *inp;
+	unsigned char *out = *outp;
+	unsigned long hold = *holdp;
+	unsigned int bits = *bitsp;
+	const unsigned char *last = in + (strm->avail_in - FAST64_IN);
+	unsigned char *end = out + (strm->avail_out - FAST64_OUT);
+	const code *lcode = state->lencode;
+	const code *dcode = state->distcode;
+	unsigned long lmask = (1UL << state->lenbits) - 1;
+	unsigned long dmask = (1UL << state->distbits) - 1;
+	const code *here;
+	const unsigned char *from;
+	unsigned int op, len, dist;
+
+	do {
+		hold |= load64_le(in) << bits;
+		in += (63 - bits) >> 3;
+		bits |= 56;
+		here = lcode + (hold & lmask);
+		if (here->op == 0) {	/* up to three literals per refill */
+			hold >>= here->bits;
+			bits -= here->bits;
+			*out++ = (unsigned char)here->val;
+			here = lcode + (hold & lmask);
+			if (here->op == 0) {
+				hold >>= here->bits;
+				bits -= here->bits;
+				*out++ = (unsigned char)here->val;
+				here = lcode + (hold & lmask);
+				if (here->op == 0) {
+					hold >>= here->bits;
+					bits -= here->bits;
+					*out++ = (unsigned char)here->val;
+					continue;
+				}
+			}
+			hold |= load64_le(in) << bits;	/* 56 bits for a pair */
+			in += (63 - bits) >> 3;
+			bits |= 56;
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
+			len += (unsigned int)hold & ((1U << op) - 1);
+			hold >>= op;
+			bits -= op;
+			here = dcode + (hold & dmask);
+dodist:
+			op = here->bits;
+			hold >>= op;
+			bits -= op;
+			op = here->op;
+			if (op & 16) {			/* distance base */
+				dist = here->val;
+				op &= 15;		/* number of extra bits */
+				dist += (unsigned int)hold & ((1U << op) - 1);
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
+	*holdp = hold & ((1UL << bits) - 1);
+	*bitsp = bits;
+}
+#endif /* INFLATE_FAST64 */
+
 /*
    Decode literal, length, and distance codes and write out the resulting
    literal and match bytes until either not enough input or output is
@@ -113,6 +342,15 @@ void inflate_fast(z_streamp strm, unsigned start)
     lmask = (1U << state->lenbits) - 1;
     dmask = (1U << state->distbits) - 1;
 
+#ifdef INFLATE_FAST64
+	if (strm->avail_in >= FAST64_IN && strm->avail_out >= FAST64_OUT) {
+		inflate_fast64(strm, state, beg, &in, &out, &hold, &bits);
+		/* in < last: an iteration starts with 16 bytes and uses <= 9 */
+		if (state->mode != LEN || out >= end)
+			goto leave;
+	}
+#endif
+
     /* decode literals and length/distances until end-of-block or not enough
        input data or output space */
     do {
@@ -307,6 +545,9 @@ void inflate_fast(z_streamp strm, unsigned start)
         }
     } while (in < last && out < end);
 
+#ifdef INFLATE_FAST64
+leave:
+#endif
     /* return unused bytes (on entry, bits < 8, so in won't go too far back) */
     len = bits >> 3;
     in -= len;
diff --git a/lib/zlib_inflate/inffast.h b/lib/zlib_inflate/inffast.h
index 40315d9..5614583 100644
--- a/lib/zlib_inflate/inffast.h
+++ b/lib/zlib_inflate/inffast.h
@@ -8,4 +8,15 @@
    subject to change. Applications should only use zlib.h.
  */
 
+/*
+ * On 64-bit machines with efficient unaligned access, inflate_fast() first
+ * runs a loop that refills the bit buffer eight bytes at a time and copies
+ * matches eight or sixteen bytes at a time.  The test is on the compiler's
+ * long rather than CONFIG_64BIT because some pre-boot code is built as 32-bit
+ * code for a 64-bit kernel (the powerpc boot wrapper of a big-endian kernel).
+ */
+#if defined(CONFIG_HAVE_EFFICIENT_UNALIGNED_ACCESS) && __SIZEOF_LONG__ == 8
+#define INFLATE_FAST64
+#endif
+
 void inflate_fast (z_streamp strm, unsigned start);
-- 
2.52.0.windows.1


