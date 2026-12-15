Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D9E606A31D
	for <linux-erofs@archiver.kernel.org>; Tue, 15 Dec 2026 20:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sMvDBWMt
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpphX5kZ6z3c2h;
	Wed, 16 Dec 2026 07:35:24 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c101::7" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797366924;
	cv=pass; b=Ae19YpM+y3Wx2TP8PXlmU+jOzLR7XjRnmiVfVejXUoCrCElK264b/OL/xCAzPEXViHrIbgLwB7HOYCo+1UAT7plbWxjVfMMjBIjgePf5c6fwn+ke5Q/COU+86Jo49tONlpB6edp3p2G3UQX6C3UE5yK4dH/c7LwXvTFIK+hd86YbUwfwBQcwZsXfK+i+OkUn1Qg/oOq0a/MJOQ9XDrfRpCQujer6ebkial2pjcfuWAyi2f7IKjQHhGyqrauEHk99GnKxWD3yS+152Mcz/h+uUNmS1Ka8+7ndAh9/iuSb4ktFu9s0Ph+A3Qj4eTzwgr/+j7mqRiGcb6xlsdGbprSYsA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797366924; c=relaxed/relaxed;
	bh=3S8EOGCI3j8f1bQNHRW1MIqgBblmDzjT8HkhN5sle7A=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=GVI0DFxrtp/zZZnv5k05KSjNApsOSYNoCmYgxltGCxFwtlhj/ny98rrQ/NeGvhPVvhGwRWRKfXrZ7L77W1kKGvjWbbwQZLx5ENZVvmgg8EizbrQYWnitfISfG5WBRAn2qoF/WvltPr7kUKIgbW1LQwe2KtmJ++pbu8p27aCoeXEOHfRZSkkvoCSJoAHemvBkswTH20rUkl7gSnrhFVUYnI9/CUDHvJZYgPBvbX0KbLvgPWdtqdeNsODRvl4h7cn2ouDLiylFz7ewLVIGaeXbLsRobMgzEs6yWOPXYfjZYk+QRZ7s7SToqFiwJ107f7CIQJ1RT16IJtlaNoZp/z9nRA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sMvDBWMt; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c101::7; helo=bl0pr03cu003.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sMvDBWMt;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c101::7; helo=bl0pr03cu003.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org)
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazlp170120007.outbound.protection.outlook.com [IPv6:2a01:111:f403:c101::7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpphV75Rxz3c01
	for <linux-erofs@lists.ozlabs.org>; Wed, 16 Dec 2026 07:35:22 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=inR5lxDgNwMGafOWAVwZs21lWZRC7C5fIE4fauyP499wVw8OxV3B8WP6MYk3vtdeaoqUhwTZ4tG483s0B2YmcmjAjnjjcGp1CxOq63PBM+hQaaoMt+9tifYeYHSd6DboWHKVA9jovbOEm0U/fs8LEFwECYN9SlRB7mZAXs5yTPJYyeOgQG40bQFnKmTnHProQ0VR9NIZh5+Ze3cp7FIKj4T7Nn0eDODeQ/3753u7XnpZAT0Kn2VHUx+F78uopBsPSpSiiEUo6WDOFL4gwidESWbmLpsDcSdbOF4/9SLlwUcv0APBy3OsLIgiAR+fuPEM1J5wKld4MSZXNtI2J+R79g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3S8EOGCI3j8f1bQNHRW1MIqgBblmDzjT8HkhN5sle7A=;
 b=fm5EsDuf9Ibf+L28cSVzTQibc0fKezNoHzRO82Uh9oRT2wJZdYeL6RF5d83Cn0ASWx3Er4UgSyTj1Cqvm0Nf28QdRPtiBOAIuMIBnpJMh+rMwm4M4Umn12vTKycqvzESZP6NsHSN0aEr++7cHbIjN8vg07m+QNJfvJq3x7A1H02qbgbTGWT3gXkoDknx2Ii1y9Os3+G6g0i7lbqZ86j9pmvdyqmf7WzJkQ52v8BRY+xukxnabc9xYxGSK33xidzu6zRpwhNnLxh6wUYe5/Zc1bXSWOgrCcyp8WPFOTEsU8FyLA0Q7IG/Cn6Qme20dHpkh7c10PA6VKvyFust3hgLHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3S8EOGCI3j8f1bQNHRW1MIqgBblmDzjT8HkhN5sle7A=;
 b=sMvDBWMti41xHM1RwINW78fbdKu/rBw3lSl37SD27kwc+RJZQG/DBuPUHN2SDV5EpafR9G2HfsOiT7+7TmEqwBOVD5lj+MDLEqfvpHZpJz5adhyS3noiIwMMNiqE01K7qZJheEvbTu/kVpP6SirXOBTv/7MPV6MqCz/dMKSI9iyvJR9YBNoFv3tBMnmH5F7FvFB8G+1FNB33LMEXDe+lOJzyH4LfzHv6q2Y4QsCRtiDIoliKXe3YWz+IAWEQrrXRn3TOp6lBov7NKK/56g7TmzJAbd059o7voNzg+kMWl0rfQKzRntyNmgYUPz+E9LTnzUPEp3KgTMjZaEcQrKMhBQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 (2603:10b6:510:38c::12) by CH2PR12MB4167.namprd12.prod.outlook.com
 (2603:10b6:610:7a::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Tue, 15 Dec
 2026 20:35:00 +0000
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f]) by PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f%5]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 20:35:00 +0000
From: Lucas Karpinski <lkarpinski@nvidia.com>
To: linux-erofs@lists.ozlabs.org
Cc: jcalmels@nvidia.com,
	Lucas Karpinski <lkarpinski@nvidia.com>
Subject: [PATCH v3 1/3] erofs-utils: rebuild: check LZMA and Zstandard decoder limits
Date: Tue, 15 Dec 2026 15:34:28 -0500
Message-ID: <20261215-compressed_inodes-v3-1-5c161302ad6f@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: ad86dabc-eb64-4fbf-ef95-08df5aeae3d8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|10067099003|3023799007|6133799003|261022075727099003|261102123227099003|261021123027099003|261022105027099003|261028144727099003|261022115727099003|261021121427099003|261026140227099003|261009223027099003|261026121527099003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	2LtaUNmMfUNK14tVMWNf7j5O6066gRV8I1z9TzUhAd9CpKBtxoXhb+3RT0Y4BrcLuAn1rsqfOCNzC52dMYMEeToSl0MvUF7bSRwSfMzc5iKp98UtpfswsWUJm659wxiM0byJB3xfbo0fayzzHWichn3V9KRBr13t21SulnjC9geDEWOvKCTkbwpLucjMEjgLe0xi89Q8BHrA+8YrbpmWfHZqRYCt2+CI/+yKtnV18gxe6JOJyJFngUGC5hcM8NGCwyYzQej2J8n0g2fJY2evnqxwhLqCD40FrT+kFX7VxELacIEHzBIJOhXgFKQpuX0HRQ29cftltEro1BAedJg3XD0k3H30zizccZfHB6A6B8dpIc7brfuwcMFzvQ0Qh7cQfUscItc5IMbWeTu/iHxDxmJuNthFQPWlZNLPR2RlTd51v/gRHPLGLjfpNS7HmvbO4RI6X3Hfzicx739U5gzKdK0yPkBJSN62M286eCwWVH/axIdf/YYZ6HZ48J/ZLK0lirGPFvq5/rMak0i2P9csxM9SB1TUdVMyqNi++9tByFKcL8g6cmmxDq6KQ4HlCl+RGrtUtXK4H03bm5ZC2q+WmpE/Sa2yy+/cN/y2vyh3HnUPN4sXp3jM+s/CRNqyqXSSszkQFVbI/+Inae6cU+0EG8Yl/eidY5lOIzAyMJ4WMgw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR12MB999112.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(3023799007)(6133799003)(261022075727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261022115727099003)(261021121427099003)(261026140227099003)(261009223027099003)(261026121527099003)(11063799006)(56012099006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?K3JlQUNqd0NFci8xa3ZGWmFETU96RU9ENHNHVHhtRWhnanIvSDN3aXNnQS9E?=
 =?utf-8?B?bTN1RVQyNUdZandpc0xTVk5yZmhEajFWcEZwaTM3aXRzK2hPTjl0WUJEMndT?=
 =?utf-8?B?VzRNOVFRczIwZGJCei8rMFMzSXhMQk5zNnVId2VmcXFUZHJOUWh5bVZaK3V2?=
 =?utf-8?B?cTEra2hHeEFqVndIZzdoNzlqS3psa25NM2U0VUpXdVZTWlBvMFpsdHM2L1JV?=
 =?utf-8?B?eVhYRVBnMStGb3U1UW40aFpXc2FVUVFVeUl5UEQ1S3VuWHkwSDZLZk0ycGVl?=
 =?utf-8?B?SHZ1UUtuMlR1b2t1VlEzaEczS3FzQWdGYVJRL2JydVk5NXpLcUNXcnVEOEZj?=
 =?utf-8?B?SkhHWlpDczBMZUJBY3ZKbFcrUncya1RYbC9WZld5WTB3SHp6NGlNUXFxYzlO?=
 =?utf-8?B?TnZ2S0xhdk03ZHhsV1BUQ2hvOEN5dGFVekdrNE9MRG5hRE1YY2c4eDFTQWNJ?=
 =?utf-8?B?a2xnSnZKK0JUL0s1TU1rVk9zSmtFMHo2RmpycmtTTnV6YkhkRFB0anVjNk5T?=
 =?utf-8?B?YUx3L1BIYUJOWWpRWFlmUmpNMWdWNXZCSG8vN2ZIbVBCUFBKbWJSQ1p5VGdQ?=
 =?utf-8?B?MS9kdzRmRTJ5QmJHbEk2M3hQZ21IMnZZOWJRVmZ4S2dEc0lIck5KNVRnV1Qv?=
 =?utf-8?B?TDIrTzAyVGdOTzJ5eEl6WC9QNkkzTzVjZGF3SzdlTnlKbDJnWVlpWXlOZ0Z5?=
 =?utf-8?B?Zzk4UkY1Y1RDTGxUalNjNFFLUUZaRDIvYml0dTVobVBvME43ZXdWcUkveDBF?=
 =?utf-8?B?WExGVHNxMXlQNmtzdmhpYTA0SG1ENFliMEdpWEtVUE12bFdzVk85SmtMcGN5?=
 =?utf-8?B?RzdKeHgzQjEvT3dNVXpkZEgvenl4TnVxaGFvZXQ4b2J2aXBVRHJFOCt1bXZP?=
 =?utf-8?B?MnZacFNyT2lvMXRtQ2dKdFNWTVhnbm9xY1lZUXNuLzM2dCswbCt0eXNNTE5B?=
 =?utf-8?B?WkZqZ0krKzdGaWFRZk0zQUJYOXdoYTlEVDlhejNXclMxQUw5TzErZUhFZm8x?=
 =?utf-8?B?Nk1Cd29uNmVKbUhvMkpKV0c5YTlBTU1ZZFZmRTI5RGNCZ3lEbHRBTW85b0k2?=
 =?utf-8?B?TGxQbmlMdW9saEQycWVxdWNTb3hiZlgvUE5iOEUrVjM0bUV6eVZ0TmpqdkMw?=
 =?utf-8?B?UlNvUDZ3YWtuZTJLcm9vbGljanZRQjFiUThxanZkdWlObytHOWs3d0w5UnBq?=
 =?utf-8?B?YSt6RjVUOU1rYzg2SGIrNWROSDcxa09tMHdpYW5FZGNJaC83QVduSXNwUnNY?=
 =?utf-8?B?NUhiS0MrTDhyeVZxT0o3Q0RGOWRtRkFZMlUzYUd2NkpaQk5lNWIweEw4R0Vt?=
 =?utf-8?B?NllsQTd1TGhHUWo2ci9BMXYyUVRzUytHZDRsaWp1b2hFalRSanR1emdSQ0tG?=
 =?utf-8?B?cEl4dGE3S29VeDZFVmZ3SnFwdVhMSXQzWG5IS3h6YXNpZ3Q2SUZiekJpc2d4?=
 =?utf-8?B?NkRRci8vVTA4SFlQMk9oWjJ5cU9xWE9qcFB5SHkyOWJiV3hKaVZnU2ZhK0pK?=
 =?utf-8?B?bVo2WVo0U0dQb2dvTjZZQlhlR3NtMytTQnNaY0pZVnVhMlpQZlAzbFJpcmFz?=
 =?utf-8?B?U0NzS2VTcUNyc2dZOHl3RnZhaGpKcVNTM2Vqdmk3Ynd3dHZ3VEM4N1pkR0I4?=
 =?utf-8?B?RU1scERmTUFyNElFUURObW8vaSs3dkdzUWZiNndSTzJxazZ6VWJFQ2xqR1hO?=
 =?utf-8?B?SjBvQ0VwOVViT3doUGNmMXM5OEE5aHh5QXhmMDF5cXY0NzVPMWZidUhXSE01?=
 =?utf-8?B?SFNBS2tTK3RUQ3RsZVVvNExnNnFGV0JhSTczSW9CSEoxUEZoUElQOXVzR3V3?=
 =?utf-8?B?WEhpeUlBV3pVdW1UakVXclFqcjd1WEhWc2RtSmlEanc5UDJ1bnVmOEUvckxQ?=
 =?utf-8?B?ZDFSS3UyUnBxS081MDRxdWNxSjlkdC82akNlYkFSdXBpSkg1OGxON0dJMm1M?=
 =?utf-8?B?NWpFVEI5UXZqa3hhVjZZSW9nK3B0TEtzaUk1VTR2c1lBZDVUR0lmT3RaaDNH?=
 =?utf-8?B?R3RUMlJadXdXaW1KaXF0M3Z1M09CWHAzWHZsTWhGMmIxVjZZcEVuTnppZnZ2?=
 =?utf-8?B?TG9RcTRrU1pXbGRSUWRTbEdlWm94RithUVdlQWFXUmRXbWxMZWlSSysvNnkz?=
 =?utf-8?B?MGo4MThUQWtCay9iUmhjYzdvYnhGS2p6UkRlR0R4ZFZLNExmZm5OQ2tFcW8z?=
 =?utf-8?B?RlV3ZnVKc29tcFczcTRNd0UwSG5saElWRy9iVkZua1plWm5aU2dPRCtERCtS?=
 =?utf-8?B?blh5M0pUYTZJS1FrWjV0aDdEb0F2bUhINEF2S09xSWYwTlFYZ3pYQnZvZHho?=
 =?utf-8?B?eDVpdWpoOFIwMEZmaUpvUFNja1IyM2hHVFNXaUhqRWRBWHNFUjlVUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ad86dabc-eb64-4fbf-ef95-08df5aeae3d8
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB999112.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:35:00.2254
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YhMElEXEqBvN2lEjpN3wXD9N0rNgCEYBivb5L6EJiLqmFDubHW2OgElWfDw0A3dpfx32E2S4ho3X2IgaOsTGiQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4167
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Keep each image's advertised LZMA dictionary size and Zstandard window
size in its compression configuration. Reject blob-index references
when the destination advertises a smaller limit than the source.

On incremental builds, retain the existing limits and reject encoder
settings that would exceed them.

Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>
---
 include/erofs/internal.h | 10 ++++++++++
 lib/compress.c           | 34 +++++++++++++++++++++++++++++-----
 lib/decompress.c         | 30 ++++++++++++++++++++++++++++++
 man/mkfs.erofs.1         |  5 ++++-
 4 files changed, 73 insertions(+), 6 deletions(-)

diff --git a/include/erofs/internal.h b/include/erofs/internal.h
index 87c7b9a..8085328 100644
--- a/include/erofs/internal.h
+++ b/include/erofs/internal.h
@@ -81,6 +81,14 @@ struct erofs_sb_lz4_info {
 	u16 max_pclusterblks;
 };
 
+struct erofs_sb_lzma_info {
+	u32 dict_size;
+};
+
+struct erofs_sb_zstd_info {
+	u32 window_size;
+};
+
 struct erofs_xattr_prefix_item {
 	struct erofs_xattr_long_prefix *prefix;
 	u8 infix_len;
@@ -95,6 +103,8 @@ struct erofs_chunkmgr;
 
 struct erofs_sb_info {
 	struct erofs_sb_lz4_info lz4;
+	struct erofs_sb_lzma_info lzma;
+	struct erofs_sb_zstd_info zstd;
 	struct erofs_device_info *devs, dif0;
 
 	u64 total_blocks;
diff --git a/lib/compress.c b/lib/compress.c
index 49dd191..bb99588 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -2294,9 +2294,7 @@ static int z_erofs_build_compr_cfgs(struct erofs_importer *im,
 		} __packed lzmaalg = {
 			.size = cpu_to_le16(sizeof(struct z_erofs_lzma_cfgs)),
 			.lzma = {
-				.dict_size = cpu_to_le32(
-					max_dict_size
-						[Z_EROFS_COMPRESSION_LZMA]),
+				.dict_size = cpu_to_le32(sbi->lzma.dict_size),
 			}
 		};
 
@@ -2342,8 +2340,7 @@ static int z_erofs_build_compr_cfgs(struct erofs_importer *im,
 		} __packed zalg = {
 			.size = cpu_to_le16(sizeof(struct z_erofs_zstd_cfgs)),
 			.z = {
-				.windowlog =
-					ilog2(max_dict_size[Z_EROFS_COMPRESSION_ZSTD]) - 10,
+				.windowlog = ilog2(sbi->zstd.window_size) - 10,
 			}
 		};
 
@@ -2427,8 +2424,18 @@ int z_erofs_compress_init(struct erofs_importer *im)
 				  params->pclusterblks_max);
 			return -EOPNOTSUPP;
 		}
+		if (max_dict_size[Z_EROFS_COMPRESSION_LZMA] > sbi->lzma.dict_size) {
+			erofs_err("LZMA dictionary size cannot increase on incremental builds");
+			return -EOPNOTSUPP;
+		}
+		if (max_dict_size[Z_EROFS_COMPRESSION_ZSTD] > sbi->zstd.window_size) {
+			erofs_err("Zstandard window size cannot increase on incremental builds");
+			return -EOPNOTSUPP;
+		}
 	} else {
 		sbi->available_compr_algs = available_compr_algs;
+		sbi->lzma.dict_size = max_dict_size[Z_EROFS_COMPRESSION_LZMA];
+		sbi->zstd.window_size = max_dict_size[Z_EROFS_COMPRESSION_ZSTD];
 
 		erofs_sb_set_lz4_0padding(sbi);
 		if (available_compr_algs & ~(1 << Z_EROFS_COMPRESSION_LZ4))
@@ -2609,6 +2616,23 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 				err = -EOPNOTSUPP;
 				goto err_free_ei;
 			}
+			/* The encoded data retains the source decoder requirements. */
+			if (ei->e.algofmt == Z_EROFS_COMPRESSION_LZMA &&
+			    sbi->lzma.dict_size > dst_sbi->lzma.dict_size) {
+				erofs_err("%s: source LZMA dictionary size %u exceeds destination limit of %u bytes",
+					  inode->i_srcpath, sbi->lzma.dict_size,
+					  dst_sbi->lzma.dict_size);
+				err = -EOPNOTSUPP;
+				goto err_free_ei;
+			}
+			if (ei->e.algofmt == Z_EROFS_COMPRESSION_ZSTD &&
+			    sbi->zstd.window_size > dst_sbi->zstd.window_size) {
+				erofs_err("%s: source Zstandard window size %u exceeds destination limit of %u bytes",
+					  inode->i_srcpath, sbi->zstd.window_size,
+					  dst_sbi->zstd.window_size);
+				err = -EOPNOTSUPP;
+				goto err_free_ei;
+			}
 		}
 		init_list_head(&ei->list);
 		list_add_tail(&ei->list, &extents);
diff --git a/lib/decompress.c b/lib/decompress.c
index feb8f9c..17acbcc 100644
--- a/lib/decompress.c
+++ b/lib/decompress.c
@@ -616,6 +616,32 @@ static int z_erofs_load_lz4_config(struct erofs_sb_info *sbi,
 	return 0;
 }
 
+static int z_erofs_load_lzma_config(struct erofs_sb_info *sbi,
+				   const struct z_erofs_lzma_cfgs *lzma,
+				   int size)
+{
+	u32 dict_size;
+
+	if (size < sizeof(*lzma) || lzma->format)
+		return -EINVAL;
+	dict_size = le32_to_cpu(lzma->dict_size);
+	if (dict_size < 4096 || dict_size > Z_EROFS_LZMA_MAX_DICT_SIZE)
+		return -EINVAL;
+	sbi->lzma.dict_size = dict_size;
+	return 0;
+}
+
+static int z_erofs_load_zstd_config(struct erofs_sb_info *sbi,
+				   const struct z_erofs_zstd_cfgs *zstd,
+				   int size)
+{
+	if (size < sizeof(*zstd) || zstd->format ||
+	    zstd->windowlog > ilog2(Z_EROFS_ZSTD_MAX_DICT_SIZE) - 10)
+		return -EINVAL;
+	sbi->zstd.window_size = 1U << (zstd->windowlog + 10);
+	return 0;
+}
+
 int z_erofs_parse_cfgs(struct erofs_sb_info *sbi, struct erofs_super_block *dsb)
 {
 	unsigned int algs, alg;
@@ -649,6 +675,10 @@ int z_erofs_parse_cfgs(struct erofs_sb_info *sbi, struct erofs_super_block *dsb)
 		ret = 0;
 		if (alg == Z_EROFS_COMPRESSION_LZ4)
 			ret = z_erofs_load_lz4_config(sbi, dsb, data, size);
+		else if (alg == Z_EROFS_COMPRESSION_LZMA)
+			ret = z_erofs_load_lzma_config(sbi, data, size);
+		else if (alg == Z_EROFS_COMPRESSION_ZSTD)
+			ret = z_erofs_load_zstd_config(sbi, data, size);
 		else if (alg == Z_EROFS_COMPRESSION_DEFLATE)
 			ret = z_erofs_load_deflate_config(sbi, dsb, data, size);
 		free(data);
diff --git a/man/mkfs.erofs.1 b/man/mkfs.erofs.1
index a66025c..a764bc4 100644
--- a/man/mkfs.erofs.1
+++ b/man/mkfs.erofs.1
@@ -516,7 +516,10 @@ automatically enters rebuild mode. The behavior is controlled by the
 .B \-\-clean
 or
 .B \-\-incremental
-options, which determine how file data is handled:
+options, which determine how file data is handled.
+When reusing compressed data, the destination must advertise an LZMA
+dictionary or Zstandard window at least as large as the source image's
+setting for the reused algorithm.
 .RS 1.2i
 .TP
 .I Default mode (blob index)

-- 
Git-157)

