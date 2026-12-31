Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED496606A683
	for <linux-erofs@archiver.kernel.org>; Thu, 31 Dec 2026 20:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qEgf5CYc
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4k0f8M5lFqz2xNC;
	Fri, 01 Jan 2027 07:45:07 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c001::2" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798749907;
	cv=pass; b=OO0CuxWdeZmqZpfH11hx/QfZTYnIziYNn0qdgCe55SP+vYlK2y1Re41hNI03MExkFmeLwtw/S7PExjnVaROzbideIg3kPzlh4YcKCr6jS6OvOvg1cZhdSZBWEaGgVgBTpb5pcM9Ylg2P2qQ3CN+rDqzOOniRLoxBEpLTz3tJHV7A/P/pKUHAC2DJPRzAVC/N78qHdI9Zbq3gGjfoft689dv7LH8ejFsXZOjSS0YpuJwsxwmc4EbrvW+LfOD9bmaHyivwa8bQj98spJR6+3PVDRsN2cOMLf9oXzdE+zZff30UQw0vQj8+hk/ehbOMP25a8irGOwmPpZsjEJiTroTMLA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798749907; c=relaxed/relaxed;
	bh=gRn+AgviADdSZ3gNoLtV+abcP1W8E+0Jyw9IcwuuS+I=;
	h=Message-ID:Date:Subject:To:Cc:References:From:In-Reply-To:
	 Content-Type:MIME-Version; b=OtGVroT1S2kNn+t11WXDTq9Li3aMjpdF/n1iL5ebHe4k4M1FTaKcvt+PQJdVAIouSbaY7FMbbK2wHQbX5/pzLwAJ1kAjHgLrcsqhYy3DY55rwfp7r+ab6erRD4EIoRTueSidqGDyeBWhRTiYa5JFyWXcPWZmKGrKDZcAlM8QkpVb+e4eJd8WS/qk+7iyI3Nqx1TXhwRYEkgv8pPJ81FrQS4WPQ/Pxu+Lm3OdkByPBACCxifmPMm6Wb06QANfviSpfvrkwX1mBhOC7NBiEZlp+8PjUKsWxSP99Fsl/oAstpTBJ4CLTspZPt/7s3c5f5b44Cv+wKowPHX8uq8iN0GmbA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qEgf5CYc; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c001::2; helo=sj2pr03cu001.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=qEgf5CYc;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c001::2; helo=sj2pr03cu001.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org)
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazlp170120002.outbound.protection.outlook.com [IPv6:2a01:111:f403:c001::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4k0f8L4MGjz2ySH
	for <linux-erofs@lists.ozlabs.org>; Fri, 01 Jan 2027 07:45:05 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ysyGc7UrolsOJpasLH+o4NiRvispT8NluG8OEZSTlI/Vl+gS8ci/XI1udpT3/zXpFUSSujSGUXKnVdY4iyYjyuAwopcd4u3WP7gD0gY4jwcB/JVbjLadO9CIKEdhtK8vDXhWh2XRbXVjotg1K/XUW+84F/G67vTCQmcBSBg5N3XFAz3LASojlvnAdg30uTum4xR+MArBLQ+aBivKEgcBMkbY2RdGam9Mw68aWForzQVfSSSQuBMEO1cOnh+zACKO6ioe4QX9todUe6x4Y4j9A8qBGqEkeyfEFID9r+uuDPO20rWAkZqE0MM0jN4CXTkL5SCJ20M9yctOJvByFygMuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gRn+AgviADdSZ3gNoLtV+abcP1W8E+0Jyw9IcwuuS+I=;
 b=eEIkQSV/jd22Tcc0q0E9HgTCzAB3FwoHuyLpWl2TzCzVfQVlkEkx4tN7loDc/f9/P5gKU6heSllxUQLwjwQWIUKLfjByEt6QkrIhVlYmtB3LRk/L/56l008D0tr/IrVyPw748I/ZSVLuva8PY64OwA4JTpyUxLgNQwVfvGFypNyk8lyFqfVT4RMHK+AInVSC1z/AVJ2g2CnC7jqPmSAmt80FaTITWxcLx2mwfNlucrjVA+xX5FrZEHrZRr2kn0m8qgPkI0gVllgQUtyy4qOdcHv0Kn/bkIC/oyWriIjTAjpJDpWbtriJ8vu0XBJWyrmY+LFUy51Fj0zkFAPPQfcIoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gRn+AgviADdSZ3gNoLtV+abcP1W8E+0Jyw9IcwuuS+I=;
 b=qEgf5CYcaMSRGflt6hteXovppm+hDNCwcfIE5SE/7XhYDEK31tozoA8kE1z/mlCtqPKlwByDYlOfOjXUG2Stf0F/EQvBgANnj00HPbu0zcP/O8Cl/l2T3U6h3Np91sjN1EzbYgxUB/XIGMNOXb/k8biFwi6hT3rGgVqmrabv36NDc9pP1Urb1Dqm6oghVICmxrOspdpxj/w1SpufCxdJu91qL3jNibeU26vfShJgZ+OrZ/KD2uTVL0g2TEVnADA5Q1qjwYOP++zUnrDdtH1iw+idWjLsg3ncsUyQOIg0vUDmK+CSGPeVkZ0F3IFSXjCoaODEBV/3NCUZr+PXtJNwIA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 (2603:10b6:510:38c::12) by MN0PR12MB6223.namprd12.prod.outlook.com
 (2603:10b6:208:3c1::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 31 Dec
 2026 20:44:47 +0000
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f]) by PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f%5]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 20:44:47 +0000
Message-ID: <eee92c38-f668-49bb-bbb9-1f0a464382c2@nvidia.com>
Date: Thu, 31 Dec 2026 15:44:45 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] erofs-utils: rebuild: check LZMA and Zstandard
 decoder limits
To: "wy.xu" <sereno.xu@deepseek.com>, linux-erofs@lists.ozlabs.org
Cc: jcalmels@nvidia.com
References: <20261215-compressed_inodes-v3-0-5c161302ad6f@nvidia.com>
 <20261215-compressed_inodes-v3-1-5c161302ad6f@nvidia.com>
 <3e4175b1-6199-4edb-8be2-f179d6c49c36@deepseek.com>
Content-Language: en-CA
From: Lucas Karpinski <lkarpinski@nvidia.com>
In-Reply-To: <3e4175b1-6199-4edb-8be2-f179d6c49c36@deepseek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY1P220CA0046.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::8) To PH0PR12MB999112.namprd12.prod.outlook.com
 (2603:10b6:510:38c::12)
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
X-MS-TrafficTypeDiagnostic: PH0PR12MB999112:EE_|MN0PR12MB6223:EE_
X-MS-Office365-Filtering-Correlation-Id: 56553ef7-2d14-4a84-8589-08df677ee8a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|261223233116899003|22082099003|261028144727099003|18002099003|261102123227099003|10067099003|261026140227099003|261026121527099003|261022115727099003|261021121427099003|261022075727099003|261022105027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	cY/OGSCPw1z6xs0iwPDivDyLqywEGqkFtrhgjTN3Rzrj+LBjoDRb2hO0MoY1k53ctx817eOin+up2Z8O5rG+pcW1V1OWsdI5WAZ8HZhDizGxgTBPMLJoVAtu4OqfDFcDmPYFTZeFy5piCpKJyu6Vz3H+r1+kQMxK2s8dACD8JEZxEBcRNN1yOLSW1tpFBausYTJERoWlPzDNpO/9NjfE54JC69BGQMhgzgq2c5+PTsgPVcButoGOxvN34ZlUWnO7WA+tn3yo48ggb2fSjaZCdOa+kamS9qcCCYP08tSEi5+YMKJZCovgn25r0JH0IIMgf1Yqwkff8pSrd5cnvAAUJe4PMumPkQZLKCtYycDzoWpDBugYX7GZcWoqQV8XC0JYSeX64VyrCTEF1yPfE7jocCfUf/twZ21cAX2MVxiWVh/jDHIGD6Z4TSEC05OzrOtxZOmz6JB4RG1AO4NxVBybigHhhMwR/bxJ9TvT+epn9Br2wjAf9qksqntLzfAL+saxtEtwcBl29IOqzxN9Saqkh8Vnzb4NXIdoNzofq5f6rc4gZX5lAd0XoUoZR9qi7Zv+Rh5kjeBpFdqQCxfPNQYISPDXILlor77PV9vWEEB74nRinp7KWqeM/jkxij/OQIrY5gzd21cEElI9ycpOHIIXDAe07nydVAp9aNd29LyfyaM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR12MB999112.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(261223233116899003)(22082099003)(261028144727099003)(18002099003)(261102123227099003)(10067099003)(261026140227099003)(261026121527099003)(261022115727099003)(261021121427099003)(261022075727099003)(261022105027099003)(6133799003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RlFKc1ZSaWFuYjBvQ0JvUFRIUjFpeisvcnIzNGwzdnJsNzdCcnRJb0ZpdTg1?=
 =?utf-8?B?SG5ERjliOVhMVlBXWFVBcVEzSm9ieFdXS2ZyZHdJTm1aZmxXQkxQNFMzbE5r?=
 =?utf-8?B?R0IxNHo2c2FJa0J6bDhpNmJkWTEwdmdPbzV0UWRoZ1Q1SWdGSkdnY05SMUNj?=
 =?utf-8?B?R3c5dkVqZ2taaTlSbk5MUVRzZ3JFdTJhSnlHbW5IRFFXK2thVUdkckh5VlVx?=
 =?utf-8?B?eTJXTzJZK0x3RG9uWUlKV2lKL3BaK1h5V1dzbTRkMjdiRXBqZGluSG1yeWRn?=
 =?utf-8?B?L1djbEdJNi9oRkVzMlpwTkZzd2NzanZLcHR4Vkx0c2N3bzdna3RZcVN4WUJH?=
 =?utf-8?B?ejYyUWVJalE2d1c2TDY0T2FLRldySzVjLzFVSytub3NkRDA1azVhVTFrd1RL?=
 =?utf-8?B?eXRaemtpbGpHeEhiTnVNTm5TVUJIcVdBdjFFTjZWWCtQUUtRNi9oaDVCZkFY?=
 =?utf-8?B?c2RiVDhSa1dBYmRtSE5laHh0UmxKZ2ExbXB5YVpMeGpRVVM1UXpPVHdNVnJq?=
 =?utf-8?B?Rzh1bGxOcHlPa1drcUZWWExOY1RQL0Q5emtmWXZjOHljck1kTWZHZVZkdTd6?=
 =?utf-8?B?KzNZOVJnSzhzQzJzQ2xqbSt5ZFQyTUtCSDNZSTRWUTZ3ZnRteU9UR1pzUDFt?=
 =?utf-8?B?WUlIdW5Nc2pHMmMzSnpLRjh0Tll3RXVWMUZydmNqTHFmZjJoWVNkdGFyclNW?=
 =?utf-8?B?Unc4N3krK2dSV0IxVGFBUHh1bUY5OU1qTnhxMGRtM09GTUloK1g5ejhCVU5I?=
 =?utf-8?B?WXYwalZWMjdyNjVxcDZYWHZnamhBQnk4TWhVNzZKSDdOQjE5SEpyamtPb1Fh?=
 =?utf-8?B?N3paeHhkQXBJREhwVkJjTDVFTlBlZHdBUmNmdmVqc3F1SlkvRUJjOVJkQXlV?=
 =?utf-8?B?ZHJOaHRYNThkUG54Zjg0QkhiZW8zQzRuQ1I3c0tCelJ0TkFWMm5HZEpPYkZG?=
 =?utf-8?B?NmY0REVzKzJ6R0N4c3JnNmwzUzNodWEvZ1FkRGR0emY1SUtCZVhKMUcybnIy?=
 =?utf-8?B?b2JNSDk2ZGpLd0dOR0JNUStmT0xmMURlYXJ3djRnQzJ5TUU3bkp3VEVRaG5p?=
 =?utf-8?B?MmJtdzd4U2RiSWxsWnpRRndXTUxQMjVxR2tHNFFUVjZqYXd2S05ZdHRPcmll?=
 =?utf-8?B?bUtDK0M5UGRVN2h6Z2hyZ3JOWlo2YkZRTmVhSzl1elJKbkVNYnZHeTRGd3Vq?=
 =?utf-8?B?RHF5Z0xiWUVUeGRGa1VRQmM2TGVKV2EyODc5eE1PaVdkMldLazdoK3BXUG5z?=
 =?utf-8?B?UGRuY1BoL3U5dzhDTWFxN1hiMkczMnhUUFVhL2tpaVlNL1NFSUZVKzYvbzRz?=
 =?utf-8?B?SWZCK3RBVVgzU3E4WmdXN0ZCQ2YzN01ia21PbjlQbjhFQjJwNk5qZ0lkcWpG?=
 =?utf-8?B?RFR5bks4dmRsTzhIVWtYSjhnVGFlakJSTERqelFMU0R2NWsyOGUzNDQ5R0JN?=
 =?utf-8?B?ekprQ2NRb1NBR3k3aERkcEpodjg3RVNkNmdHdDFFM2VWdWU5OUticGdCSk9K?=
 =?utf-8?B?Nmx0amhXMVhmbDMvdG1IYWRlSzk2MHBpU2NYdkxnL1FVNkRFbjBoZmFyQ1Zo?=
 =?utf-8?B?VFNHZjhCdFZjWVhFWkFYWEZURDNsK1hnYTJKQkZjMXIzdndzSzlyOHJsRHhL?=
 =?utf-8?B?QW9WVGE4MkhvLzJTZmZyNGxuWDAvUG1BK01OSXNPc0daSGZIWGw0UEpCbU1v?=
 =?utf-8?B?alBDUGJhTWNwTGp0Y3YxNTlkb0wxY3hneWNxS1Qxc0psK1NKeS94T1RYSm1a?=
 =?utf-8?B?eFhoRWUwWFhveG9VN0x3OE9EL0J5RWJTdGtuODJ0NXh5NHFRRTI3UlZJSkFW?=
 =?utf-8?B?akRIb0UrMTQ5Qk5ZTVQ0bXNuYTYxYTNrUlBIUno0dk43OEhaT1gydTZDQnc2?=
 =?utf-8?B?MmRxVHVua29aTnhwVWlweTZNQnIyZC9QUGI0SXZMbFEwTU1DcVBBbDJQZVN3?=
 =?utf-8?B?em5KUlhTb1BiQ29PVUdTSWkwZGV2aDVUREsyS3RtTXhvdjAvK3R6THdPVFhm?=
 =?utf-8?B?WXZnK2ZSSmRQS2VJUzJ5REtDY2RpdDJQSFBLMVdnZVhLOVFlRHR0WEowTEpW?=
 =?utf-8?B?S2R5OVNsc2FQemdjcW1hZ0pWL0xEenFuaE14MHo5VUJLQWtNQzVtS0NmUUlh?=
 =?utf-8?B?aGpzbGZqdXBuaFJmQjlraWY4NkZwakpBN083akhEWFdhZW53WkN5SHRLQUNr?=
 =?utf-8?B?MFNSS3BWOUg0OXd5Z2MwUGFGQmZGSWwrVHF4c09KTXkvbDFsUi9ZMXUzb2Qy?=
 =?utf-8?B?VjhyZ24zWmg1VnNMUFRuWGYxUnI0S2ZxRS9vZ0lTZVFMT2VHMmsvbHRHWjlj?=
 =?utf-8?B?cHFmRkx0QkN6VW5wYkdvbi9GYlBJZS9rRHVoekJpOVBTVk5GSmhYUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 56553ef7-2d14-4a84-8589-08df677ee8a3
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB999112.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 20:44:47.7463
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QBVN9ySYJcYVooTCaOSRC0kS8ahJlTT0DgES8oaNcNht7dZTiDnRur6qXkol3aibhkXoWSS+9rCzy7v6eiZ51Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6223
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-28 12:48 a.m., wy.xu wrote:
> Hi, 
> 
> On 12/16/26 4:34 AM, Lucas Karpinski wrote:
>> Keep each image's advertised LZMA dictionary size and Zstandard window
>> size in its compression configuration. Reject blob-index references
>> when the destination advertises a smaller limit than the source.
>>
>> On incremental builds, retain the existing limits and reject encoder
>> settings that would exceed them.
>>
>> Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>
> 
> 
> AI agent reports this issue seems sensible when reviewing:
> 
> 1. DEFLATE window size compatibility
> Should we also check the DEFLATE window size? Rebuilding an image
> created with-zdeflate,dictsize=32768 using -zdeflate,dictsize=4096
> succeeds, but the copied compressed data may require a larger window
> than advertised by the destination image. 
> 
> 
> Thanks

Hi Wenyuan,

I'll address that, this is an issue in blob-index builds as well.

Thanks

