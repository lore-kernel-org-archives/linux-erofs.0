Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086C5606A31D
	for <linux-erofs@archiver.kernel.org>; Tue, 15 Dec 2026 20:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rivh1HbF
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpphY6htWz30VQ;
	Wed, 16 Dec 2026 07:35:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c101::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797366925;
	cv=pass; b=dzIqUboR7TAtFusvNT/MzhxsTmN82nm2YixiHZfox+Yjkot+su1I9DeEizAxI4eHkRgMZtjqmhVgsPB011Y2py5f4AAvjboIhz1MQMfO1ic9P94MCRjZOXyGNO0jquyQFP+G1pOe68zNCteBZbhf3NMV/Ar49YfxGusiGn+OHkjKYpwhnbe6ydLYYrxU+uHIk/sti3ssUP74dpIg+WHJ3Z3gfoV8DEnaGaXrUUmVLYuxS9Nttiyj7owKgStL4jLByS9dmi3oKyqOUXh0wWOnIK6LEpuTbq/Op1ZQJSyll7T/KFT0ZRo5/VSCrXq/jPF45tuqfkzpCjV2aZUlBneULQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797366925; c=relaxed/relaxed;
	bh=3WIpcY8xul2p1MPbNqf/OVr095sK2kh2WQPHZOqQHVo=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=KEsptSPGeIcIJQomb+CcEfuZ3+CF5duNpeAf/XObS235xP0pALA6S9VE5wa/7e0Pi4QERdkvASGls9FPEqIpXdP6kgRXfKl/iWPod2OPfIpTwfTyTTiG1a7ve1jw8mGOMcHWxf3Mn8gq7hSln3+L4KywshDd+gFW4zltbR7SHBZa7F1mCXEc0bjSKs+MABSaYdG2cUtbfYq+MPazQrrBP1+FIQ7HQosfBti7XFFd061Kt+VDjXof6YkoKgeDa4keoHzeE8wWZH0yiUqmFwiqw2xe0POfHUvihNSyZeC6sMJJ33uJasVyIOFBfp4bxZubd6z6JWi2GYbpkTQDZaCltg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rivh1HbF; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c101::7; helo=bl0pr03cu003.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rivh1HbF;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c101::7; helo=bl0pr03cu003.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org)
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazlp170120007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c101::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpphY00vxz3c8D
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 07:35:24 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wYQ3aQiLFpdoyUczTVWaVlXc1U66AA9srBYlcxJQyB97HXCQ/PzMrUVXslwXMl2OgcD5/y6uaJ5hOuKFqQqvvVT+2iVIRNjJ7FX1pNBMdS71WEat+dxA5pfWp7ndqvxlgZySlffPBVILOw4Wi9VjNO9gTfrwpQ2uAimjhPmkuF4h8a8DvaZ5RGlpXc99KAvTEvQc9d0L0TOOqurn3AAJyVGmeDSI1Xe12xm2ABmsK2ksmXZO0tns8x4xadB9wwY0CKWxIqte9b/PL99BnvxesPExPENfHqbr4LDj6mtWSYdheqLGg1lyOZJgkUuxIFWTr6vFpBwM+NdIHLekpcR0RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3WIpcY8xul2p1MPbNqf/OVr095sK2kh2WQPHZOqQHVo=;
 b=NgyLncWDRyfFDF7gw4ubCrd04GSGOvbfUKUXzAsy9l7H6IDAnqhiCT3P/ZzqsGc4qt2TM5SkEAQ80Auk2Bk6yaMv7NlmhuFUXCxiIgm7zHLbrG1Qsp27HIekBk3opJ7/fVWAxA6FA7YKQsTBKv34H+J3ZXe2j9/cOMzR4Y5+f+zfDMYpgbSqwqcsgNSdS+1BojFAnzXysWziDTOJOkYnDO3/E1YI6mk5gYSr5JQXrOQbEfqBKFso/iN6L2oyvENiueFLozX7f49SK9EaxNvEqLRDwBuj6TEMdOg37DqmECt0L78jqomijO47zpKQCUF1uwrRBSIRjs8xK5f4YmUohw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3WIpcY8xul2p1MPbNqf/OVr095sK2kh2WQPHZOqQHVo=;
 b=rivh1HbFP9IVDSiihf3QMFAdcEfuJEURocpvL2fFwXiMQNRYhgG2gI8My/TbWQhRTzvAZECA0Qoqn3Lodb1oxeSxhtGcEnwJ/NVziNYjEuuodE6BA1SCcB2wHSSIIg5SkIqJCiwUb8SWFsyRqNWkX2Xku2rY9Y2zmwm2Y55FzmCbxcF4A8AMP2bCb3tw5xkMWb2D7w89vVHOBOqc1usmsdU1/VaQb5ZEimhnCMf2/Pm1GrbV/9d8AUrXU5Rej7Kt7C3IAsYUd8Hae83GG8swxS9i+Xm778W+IXBAJjApZ/OYVS0WUc2H7C967kOWvC77L+tMpDNbeDP4PHd53EZs9g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 (2603:10b6:510:38c::12) by CH2PR12MB4167.namprd12.prod.outlook.com
 (2603:10b6:610:7a::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 20:35:01 +0000
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f]) by PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 20:35:01 +0000
From: Lucas Karpinski <lkarpinski@nvidia.com>
To: linux-erofs@lists.ozlabs.org
Cc: jcalmels@nvidia.com,
	Lucas Karpinski <lkarpinski@nvidia.com>
Subject: [PATCH v3 2/3] erofs-utils: rebuild: extract compressed extent loading
Date: Tue, 15 Dec 2026 15:34:29 -0500
Message-ID: <20261215-compressed_inodes-v3-2-5c161302ad6f@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215-compressed_inodes-v3-0-5c161302ad6f@nvidia.com>
References: <20261215-compressed_inodes-v3-0-5c161302ad6f@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0215.namprd03.prod.outlook.com
 (2603:10b6:a03:39f::10) To PH0PR12MB999112.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR12MB999112:EE_|CH2PR12MB4167:EE_
X-MS-Office365-Filtering-Correlation-Id: 51864da2-ce6e-440b-05b9-08df5aeae448
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|10067099003|3023799007|261026135527099003|261022113327099003|261022075727099003|261102123227099003|261021123027099003|261022105027099003|261028144727099003|261026130827099003|261022115727099003|261021130227099003|261021121427099003|261026140227099003|261021135927099003|261021133027099003|261009223027099003|261026121527099003|11063799006|5023799004|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	SjHLqqR8G2/LFKKxb3oiwnHwklMvI92zYboySU6yRvDZ4xKOqzruQqS4r/ty61zuvRa1pzRQFOkKg3tE3OtvpXhYXz8620ODi1zC/BB4bP3AcywD5iEf4//l//0AUDb4+T0yFm/A0Wl12k4YiKEY4pL188RxxuTdJDCxdzjf+4XLXg6mDMqxk8wCdLXqJOUVzUivC3WGaSTdOJYQk/Hj48t7ENfbLaOrAIEYfFgMIPQvfJ7oaHNrPpYEDh/++A0v5G+ri8yGFeUCCPgkIcuhddr0qzD8on1hFksYuHE6ur+oGp5zkFv4j7ly+H6YAZ2jRdRtplc+UDa3ZzIfC4EPYR29qVwdqfs0KrIRieWn0vxliQ1NDLNVDLCmEfIR3m4VTe3BV2DvNyiJsgzMmScbGwXUAOlbkFX2ChnvehxY454+4lQMljZCo89nGUlK0rw/17HjzZlYDuXuhi7obHWGjx26xUePpz9mG9SwY7qaPn8HE3K54e8CN0KN8U9NDMCY2nMNGt9AzeHmh9fCBl1iAso3Ajmuyc8YnVhBWYrZY00AbZ2bGob2sWZUDCXe3YUYCyv5gN6pLX+seeIXDCLOyShAjyEMNFXOFXTI8/TwoNxIA4ssnq/hYkBp083QiSos91MsBI/RnxCnpwmzkkdvGvNnkaDxJNM3HRQaVol2rMQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR12MB999112.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(3023799007)(261026135527099003)(261022113327099003)(261022075727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026130827099003)(261022115727099003)(261021130227099003)(261021121427099003)(261026140227099003)(261021135927099003)(261021133027099003)(261009223027099003)(261026121527099003)(11063799006)(5023799004)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eTBvZnc1TmhNQkVub3NoMktEQ1NXS1dueUpuRi9iYUN4M1I0YXdmdHl4anFq?=
 =?utf-8?B?QlVndXJ0SWp5ZUVHd3NyT2d6ZnZsVUU0bXpnWDNhZ3hZNVhpN1pGL1l6dDc4?=
 =?utf-8?B?SHU3d1J3Z0cyMHUwRVFmNjFXUnNaRnJDWU9UN1IrTjlITkx1ZUthY0ZpU3po?=
 =?utf-8?B?V2xRR0hGbWFoeWwvUEg1bUtLQ3B5MFJrMlRqVFVxNkJjR1hRQStSYjBFdVRp?=
 =?utf-8?B?cWk0Rnh6ZERXZ01nNGNQQUZhTkxBaE5MV3VHa1ZvY3dZc05vaGh4NFVIMU9Q?=
 =?utf-8?B?dmlzcjZnSm5QcVVoS3k1ZElkaFJlbHNhOXYxSmVwKzNpekpVNUlhNDZyRXFr?=
 =?utf-8?B?V3cvTlp0YUxxRDVheS8rZTZyNDRPSEZzU3VWUVI3MWNQZUxGc21sWTRzMFk1?=
 =?utf-8?B?VG5sZmtRNkh2OEdNK1RVQWk0NWZrc1VUYkNrM2JKQVlieVhMd0ZhOWh4aWg1?=
 =?utf-8?B?UFZzdkx1QTdteHVydDFKQ204dU1xR0I4Umpuc1RraWJKZGlBMHRPaTkrSFEy?=
 =?utf-8?B?NUZ1QlZ5aWxLZWl2WU5WWlc3VUV3SzFkdmthYmQvOWZTVDB2S3RKZHQ4cDgv?=
 =?utf-8?B?SGtTbVJrZmVDa2FieUEwamxWdDZzMkJNUzVDN1FiTGlkNzl3UXRDcTBNZGd4?=
 =?utf-8?B?c21OSG13T0czR2pZM2poQ3ZmRDhuSmE3Ymd2VlYySFFtYk5Vb0wwY3U1ajBE?=
 =?utf-8?B?bkkzS0JmMkxGZG1uWEhLcys5N1VidTF0NXhkcGZMYjlwaFNydHM5L3c4Y0Ju?=
 =?utf-8?B?OG5ZYlNTTTNSbDRiTTBzOVdVcHdyVDdYMy92cnFJVDFxQlNVUEFEWDRRY3JF?=
 =?utf-8?B?NjNSRkJ2TlA1VjdDNUg1K21HekZwNWZFbGdWVUFBYnI4MFVhb3B5UHYyN2tp?=
 =?utf-8?B?czNROUZDUUlLNUtGdSswVDYxMkxEbmgzNlF3YU54ZjBPcHlDS3VhU0hXR1Uw?=
 =?utf-8?B?aHhKMEtqU1Z4SnExY0J4aERvckQzUExJMWdMYndKM3FVck1sK2k2ZDE5Z0VI?=
 =?utf-8?B?V3AwRWpsZUhBb1o3SERMbTBHa2ZienNWNTFXZTFrOTFFSEVZNE5tSnE0cFh0?=
 =?utf-8?B?WkkybnZUUFVhQ1ZMRHF6VDZqWjNJckZTQUZGSXRVOUJmWG8xWkxsYjJmaFBz?=
 =?utf-8?B?REE4ZUxCalYrYUVEK2VkWDR6WVkybWNob05mRGh2THBEMk5mQXVPajM3QTVj?=
 =?utf-8?B?SU1uY3BxNjNwVHUzVDYwWE1vRUlQWHlrVWg0aDAxcS9pM3RyQkp3SUNHWU1E?=
 =?utf-8?B?UWJId0VjNTNKWjMrUmVXdVlnK2Y2cWhISXlUWFA3VmR1MDBxd201bEhrL0Ir?=
 =?utf-8?B?ZHU3UkM3b2EzVU9CcmRIemhlSmM0eERSUmptL0lxaXk3NU9QTnZISjhnV3lZ?=
 =?utf-8?B?SmtVVEpTRkJFU2doUnZ0SG41Unljb3lpODV2bVdxMTg5bFI4aXRLTGlKT3Ar?=
 =?utf-8?B?NitaVVpXR2kvUHpGcVdmTWFXTmlsQTZ1N2hJZGFQbThodmFHMU5OaXFrZ1li?=
 =?utf-8?B?THpPS1VXR09wVzN4TklRdGhFbnl3MGMyRnFvdS9tUkx3TXpjdkZjSVdLTnZ5?=
 =?utf-8?B?bTQ5eHpONHAvN1ZONEhKY1d3YXZTajRrdUpKY3c0Y0dWVjY3bTI4bm90TU9v?=
 =?utf-8?B?eHJQNVE5TUdJcDRIbjJSbWdYVE5sbkdKSjhyT2RTTlFFbVlOWUh0bmxyekFw?=
 =?utf-8?B?OXB2SWRrTmc1M0NlYmROU29nZkJ2RkhkVTYyc2lxZlQ3MmxWTitGNlcwajZn?=
 =?utf-8?B?R3VOdUljWGVjRlBuSE1nY3lMekpZUVBkVTk3UTdsM0VwMXI1N2NYV094Z0tu?=
 =?utf-8?B?OXNUM0JqUTJ2MDJvb2lBVk9vWjJXU1RkN0tYdFQzMUdXNk0wZFZwaDE5N2Zw?=
 =?utf-8?B?blZ1MGx5enU5aEdBUFV2Nnk5c3hJOGliRVQzbTJXNEhHSXcvM0MyOWt1Zk40?=
 =?utf-8?B?UnhwNEpIVzhmU291MzJ5aEhvdHNPZmwweTFWYnl5YkprRmx3eHRNSDFya3BM?=
 =?utf-8?B?VlJhMVByNEpXT0tVRlM0c1hhMHJNSHdrM3d6ZUZLWnFZNzdPNHVwaFBsUDZD?=
 =?utf-8?B?U0xGTkRkb04rQnlTOU8vaDc4cWdVMXQ0UVZrSDR0OGVoK1ZqSERaT21WVDNu?=
 =?utf-8?B?cThrT1Y5SU5FeTFZdE9zREEzQVVPS3VjenJQS2paRkxqRkl2Wi8xVmVKdTB4?=
 =?utf-8?B?ajVjemFBT1phekd2TjNqMk5PdkxIZzBDZThDdWN4K3JmbVJvWkE0T3p1QTVj?=
 =?utf-8?B?ZEIyRm9WVWhzQnFHSGpsRG5OQ1VFWmMyMXJ6TUdaREU5QThuYjE3SFdhczQ1?=
 =?utf-8?B?alVrVlY2ZGhmUnJ1cTh3K2REcVVrRm5RRTROaXc4WlMxRldUS01JZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51864da2-ce6e-440b-05b9-08df5aeae448
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB999112.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:35:01.0015
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4hao5l+pma2HRp6WpO1mNw2KibpZ4bRO4/kXKX48r1bD3f//rEGWJlQt6EkJOXJZrxz1xksgfiJj6XWHdNTq3g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4167
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Pass rebuild parameters to the extent loader and derive the blob device
references and layout information as each extent is loaded. Keep the
extent list owned by the caller.

Assisted-by: ChatGPT:gpt-6.1-sol
Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>
---
 lib/compress.c         | 87 ++++++++++++++++++++++++++++++++++----------------
 lib/liberofs_rebuild.h |  3 ++
 lib/rebuild.c          |  3 --
 3 files changed, 63 insertions(+), 30 deletions(-)

diff --git a/lib/compress.c b/lib/compress.c
index bb99588..fa7d67a 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -2509,8 +2509,9 @@ int z_erofs_compress_exit(struct erofs_sb_info *sbi)
 	return 0;
 }
 
-int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
-				  struct erofs_inode *inode)
+static int z_erofs_rebuild_load_extents(struct erofs_rebuild_params *params,
+		struct erofs_inode *inode, struct list_head *extents,
+		bool *consecutive)
 {
 	struct erofs_sb_info *dst_sbi = params->mergeroot->sbi;
 	struct erofs_sb_info *sbi = inode->sbi;
@@ -2518,10 +2519,8 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 		.buf = __EROFS_BUF_INITIALIZER,
 		.m_la = 0,
 	};
-	struct z_erofs_extent_item *ei, *n;
+	struct z_erofs_extent_item *ei;
 	erofs_off_t pend = EROFS_NULL_ADDR;
-	bool consecutive = true;
-	LIST_HEAD(extents);
 	int err, device_id = -1;
 
 	if (sbi->blkszbits != dst_sbi->blkszbits) {
@@ -2536,7 +2535,7 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 
 		err = erofs_map_blocks(inode, &map, EROFS_GET_BLOCKS_FIEMAP);
 		if (err)
-			goto err_out;
+			goto out;
 
 		mdev = (struct erofs_map_dev) {
 			.m_deviceid = map.m_deviceid,
@@ -2544,7 +2543,7 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 		};
 		err = erofs_map_dev(sbi, &mdev);
 		if (err)
-			goto err_out;
+			goto out;
 
 		if (params->force_omit_fsmeta && (map.m_flags & EROFS_MAP_MAPPED) &&
 		    !(map.m_flags & (EROFS_MAP_META | __EROFS_MAP_FRAGMENT)) &&
@@ -2552,7 +2551,7 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 			erofs_err("%s: file data refers to the source primary device",
 				  inode->i_srcpath);
 			err = -EINVAL;
-			goto err_out;
+			goto out;
 		}
 
 		raw = (map.m_algorithmformat >= Z_EROFS_COMPRESSION_MAX);
@@ -2560,7 +2559,7 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 		ei = malloc(sizeof(*ei));
 		if (!ei) {
 			err = -ENOMEM;
-			goto err_out;
+			goto out;
 		}
 
 		if (map.m_flags & __EROFS_MAP_FRAGMENT) {
@@ -2571,16 +2570,21 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 //			inode->fragment_size = map.m_llen;
 //			DBG_BUGON(inode->fragmentoff != map.m_pa);
 		} else if (map.m_flags & EROFS_MAP_META) {
+			void *data;
+
 			DBG_BUGON(inode->idata_size != map.m_plen);
+			data = erofs_read_metabuf(&map.buf, sbi, map.m_pa,
+						  erofs_inode_in_metabox(inode));
+			if (IS_ERR(data)) {
+				err = PTR_ERR(data);
+				goto err_free_ei;
+			}
 			inode->idata = malloc(inode->idata_size);
 			if (!inode->idata) {
 				err = -ENOMEM;
 				goto err_free_ei;
 			}
-			err = erofs_dev_read(sbi, 0, inode->idata, mdev.m_pa,
-					     inode->idata_size);
-			if (err)
-				goto err_free_ei;
+			memcpy(inode->idata, data, inode->idata_size);
 			ei->e = (struct z_erofs_inmem_extent) {
 				.length = map.m_llen,
 				.plen = erofs_blksiz(sbi),
@@ -2598,14 +2602,15 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 				.length = map.m_llen,
 				.plen = map.m_plen,
 				.pstart = mdev.m_pa,
-				.device_id = sbi->dev + mdev.m_deviceid - params->force_omit_fsmeta,
+				.device_id = mdev.m_deviceid,
 				.partial = map.m_flags & EROFS_MAP_PARTIAL_REF,
 				.raw = raw,
 				.inlined = false,
 			};
-			if (pend != EROFS_NULL_ADDR && (pend != ei->e.pstart ||
-						device_id != ei->e.device_id))
-				consecutive = false;
+			ei->e.device_id += sbi->dev - params->force_omit_fsmeta;
+			if (pend != EROFS_NULL_ADDR &&
+			    (pend != ei->e.pstart || device_id != ei->e.device_id))
+				*consecutive = false;
 			pend = ei->e.pstart + ei->e.plen;
 			device_id = ei->e.device_id;
 		}
@@ -2635,23 +2640,51 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 			}
 		}
 		init_list_head(&ei->list);
-		list_add_tail(&ei->list, &extents);
+		list_add_tail(&ei->list, extents);
 		map.m_la += map.m_llen;
 	}
-	inode->z_lclusterbits = sbi->blkszbits;
-	err = z_erofs_prepare_layout(inode, &extents, consecutive, false);
-	if (err)
-		goto err_out;
-	return 0;
+	err = 0;
+	goto out;
 
 err_free_ei:
 	free(ei);
-err_out:
-	free(inode->idata);
-	inode->idata = NULL;
-	list_for_each_entry_safe(ei, n, &extents, list) {
+out:
+	erofs_put_metabuf(&map.buf);
+	return err;
+}
+
+static void z_erofs_rebuild_free_extents(struct list_head *extents)
+{
+	struct z_erofs_extent_item *ei, *n;
+
+	list_for_each_entry_safe(ei, n, extents, list) {
 		list_del(&ei->list);
 		free(ei);
 	}
+}
+
+int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
+				  struct erofs_inode *inode)
+{
+	struct erofs_sb_info *sbi = inode->sbi;
+	bool consecutive = true;
+	LIST_HEAD(extents);
+	int err;
+
+	err = z_erofs_rebuild_load_extents(params, inode, &extents,
+					  &consecutive);
+	if (err)
+		goto out;
+	/* z_tailextent_headlcn shares storage with fragment_size. */
+	inode->fragment_size = 0;
+	inode->fragmentoff = 0;
+	inode->z_lclusterbits = sbi->blkszbits;
+	err = z_erofs_prepare_layout(inode, &extents, consecutive, false);
+out:
+	if (err) {
+		free(inode->idata);
+		inode->idata = NULL;
+		z_erofs_rebuild_free_extents(&extents);
+	}
 	return err;
 }
diff --git a/lib/liberofs_rebuild.h b/lib/liberofs_rebuild.h
index 38b0b82..1291c2b 100644
--- a/lib/liberofs_rebuild.h
+++ b/lib/liberofs_rebuild.h
@@ -17,6 +17,9 @@ struct erofs_rebuild_params {
 	bool force_omit_fsmeta;	/* reject data references to the primary device */
 };
 
+int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
+				 struct erofs_inode *inode);
+
 struct erofs_dentry *erofs_rebuild_get_dentry(struct erofs_inode *pwd,
 		char *path, bool aufs, bool *whout, bool *opq, bool to_head);
 
diff --git a/lib/rebuild.c b/lib/rebuild.c
index 36699d5..6e90cfd 100644
--- a/lib/rebuild.c
+++ b/lib/rebuild.c
@@ -347,9 +347,6 @@ err:
 static int erofs_rebuild_write_blob_index(struct erofs_rebuild_params *params,
 					  struct erofs_inode *inode)
 {
-	int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
-					  struct erofs_inode *inode);
-
 	if (is_inode_layout_compression(inode))
 		return z_erofs_rebuild_load_metadata(params, inode);
 	return erofs_rebuild_load_chunk_index(params, inode);

-- 
Git-157)

