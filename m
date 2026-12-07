Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0054606A32D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 19:08:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sPE5ugh7
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjs873fR9z2yRC;
	Tue, 08 Dec 2026 06:08:39 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c10c::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796670519;
	cv=pass; b=gnB4kXudt22FDfo4y98nHFb6Ari+xwo2KvoTOwnUAQOeYIfieHC9BLnfTrJSTKxIaB/kAD44h5PoY0SSlZFnzFEMl7Lze6ppGcTCB8hZZxPOXZvL6bywWsocCWioH8kmWdCYEJoQwdQoedjF5U8cVh4mvVLx/xQ99H4NTdGHmHCkofsxDyVyGrXnJbL78glNj3sJk0uUXVlzO2QmnZaX/qiXnfpJF7kdB4YsIBDQmWuiS7hpmrvs/SgNjzJyXXGYIeRzRB8dTyYoSEgTvJCF0y8sG0glsJM4fHmUePe9KQRfz13quzlnoEuCs92Xf97WxmL7u8N7ehtufJH2AU0HqA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796670519; c=relaxed/relaxed;
	bh=vi8BjVS9Ns1r9Mr/4PfpG3irTOfin3wbplSVXxIYud4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=ivYuzTIKOzV4n+uDf0X+9eQb4zuFeTgYeBdmI/A0TCM1C9gjOAAHP9L7fLL95BJZDytXoopjfhtdS0xIj9xwh2MHt17rp5GYwOce+a9Hl/frlgocAMoqeDSVrpy/S7QbJJeF1UQbV9gY8wjL4SpQzd5qODTMPw16DOuYb6ciXe7wXB1kHo1DwPrvmGfjPkeTe8+rjFvy5y3bR2qOyWs18Paut15ECQct1j4tjsPfdKmisEXr/583fC2zy6JCuFtEiqmYepY9Pz50M6wfAHSdP2rOwq4IHHABgWalESKfY4bjMd83kSQG9e7QQ1l6gDz6U9LenpF0cu6P6cqLJO218Q==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sPE5ugh7; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c10c::1; helo=sa9pr02cu001.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sPE5ugh7;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c10c::1; helo=sa9pr02cu001.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org)
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazlp170130001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c10c::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjs86686tz2xSS
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 06:08:38 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ok0AQcMD4pxH/y97PPZs+mSHEjD4lMD9CrgrY4+NvI1sq3JXAbWm1P3rHo0ePKUTvrU069VctC5HaJagmm2NAmb0kl7OOaju9e71jiaYdjrdQWV3dmm6SDaPh3y21XMEtYpXKlL0c58XUis3iavmOYGDNUhjrwLA4EOLibLZOHu/VFYz8AboUlSWVBSSNYagujP4ky25rd7J78A0zF1FQzPyy5vmIHI+WGTwbzaEzcHhxfbOEIBfJgW8rFRvBJiako/nRx7m+0KDrMya6hbE8fMXgWCaUsY9blN1HXESxNG2/81rkqGUGwd//pKVLx/GVdZqFN7cR4VjH8Gcxt5qlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vi8BjVS9Ns1r9Mr/4PfpG3irTOfin3wbplSVXxIYud4=;
 b=GIAUQrBO2O4MLf2pIdeuajtzn+NsApdC4Yq8MyaP5UG6ikN6oD5ZzxZ6fYFF54L1ML0HQzFfmppQMFqhlha+em5DkCj/wKi6i43e3E3LnfeIwlEjfxc0u4PhLGtWS9iy6xYk/+R6eHd3f6C9bdBZmg/mjKsmkQIuHtT9Jr6vLq3qj6i+Canu8XxDd3xcxCKjU6W5qTaywSujUMgJiOYsNDJJol7825y4OmnTYg5LgkPfKfI6M6DQWoiOzB33Cy2UKr58Lzx2wygZr0GDZrX/wUK6hCF4qwqDkHW9o7RUyaHp3tmqWIlujCmPkusY2LHLin+X7BUgDGCN76aU2nSgAw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vi8BjVS9Ns1r9Mr/4PfpG3irTOfin3wbplSVXxIYud4=;
 b=sPE5ugh7K8H0m4aIcleOgup/MEY6lLLrhG+O3kD4DoYQjX1/qazgF6pErfTx+woztV+G+1wr/ZgysHlznOnsGpGoc7RmqRvuabRh65NwE0iEYetPZgGcveI6YtrA98T8h/Q+zeQmwj9esGHv4ljeDFi4IU7pblZGR1GGypq4cKk20va9wCA9vafLM9mqrpTQo1yuVtgdXuMbM8UvfVWzbcrZj1k8xSXkjwa93AiNZz9bzakiSIfME97KegUgdc/bLG3C8163ZQy3H8S3sdonqLBXC0qh2DIPnpxKHcus1kPdypAZXO+lLx0O4KJPPA31+VRs1+GbRFwFEyR2D3Dsmw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 (2603:10b6:510:38c::12) by DS5PPF5C5D42165.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::64f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Mon, 7 Dec
 2026 19:08:05 +0000
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f]) by PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:08:04 +0000
From: Lucas Karpinski <lkarpinski@nvidia.com>
To: linux-erofs@lists.ozlabs.org
Cc: jcalmels@nvidia.com,
	Lucas Karpinski <lkarpinski@nvidia.com>
Subject: [PATCH v2 2/2] erofs-utils: rebuild: copy compressed file data in full-data mode
Date: Mon,  7 Dec 2026 14:07:32 -0500
Message-ID: <20261207-compressed_inodes-v2-2-3436e8591f3c@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207-compressed_inodes-v2-0-3436e8591f3c@nvidia.com>
References: <20261207-compressed_inodes-v2-0-3436e8591f3c@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BYAPR05CA0039.namprd05.prod.outlook.com
 (2603:10b6:a03:c0::35) To PH0PR12MB999112.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR12MB999112:EE_|DS5PPF5C5D42165:EE_
X-MS-Office365-Filtering-Correlation-Id: af38061d-46a9-46fc-b054-08df54956bf1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|5023799004|18002099003|22082099003|3023799007|261022113327099003|261022115727099003|56012099006|261028144727099003|261021135927099003|261021133027099003|261022075727099003|261022105027099003|261021130227099003|10067099003|261026130827099003|261026135527099003|261026140227099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	zuRBHF6DELnoYIVtCBG6e+AygVug036z54Y0q6YLvlgbOGkHRllgcwVJE5uCL2Y1goIGbk0eOu3uXGbnpbN/2OfmgdHBedyp3Av9memf5U7MSeIyTFvDHUDtWSiAvuz0n5Mrbktuw1hzEgr5RZZrxdGCsRB0CnQsHrEhP4E/gVtUn16cDD7SIUMdf8NuyhCED9Oyph7qB2HQCMship+H3vGvowMjwbKqoJUlpBN5NaF6bHSM0WJhiBMjgFqYcCv6VEuFQQduJfBheA6YPtCgQy5OBgwjMV57vs5+c/yw2GA/N8SGtrgDBZkcy4Nmkj6WjnYIYO4Mh8cgW/qi0xJYQYPd9Rs/Yjs4FmPc0QpFDv7/VDyRoaCGfFanIBqpblHk3gFfFlMaryBXqcNA0Mr5Iruutg7XsiEIOlKJCH3ihQ8DlnCdTX1xK1K50WakrLIB/rngOKvu3kSU4dfYiPk8+IKC/SnCwhToelgIsQf+l8VXIIbmj0PRUwyuLHsCfQ2OZHZiSwHvbdH81OOa1ias6nQVAIp9lpb07abFv6RzLFQZF0p4ybJ9cIMGME6xXJLSmsK0GRu8HHL2DE2LtmGpcLcvrcGO8Xl1pue2KYOzM+tZtP3RyYJgMnXj4SZNoakw4soYeAKZmpF0kOUiqOu/Z9C21fW86U1qtoT9Ii6ncjo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR12MB999112.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(5023799004)(18002099003)(22082099003)(3023799007)(261022113327099003)(261022115727099003)(56012099006)(261028144727099003)(261021135927099003)(261021133027099003)(261022075727099003)(261022105027099003)(261021130227099003)(10067099003)(261026130827099003)(261026135527099003)(261026140227099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZW9rTk9vNUNWZUxmNlNLc1Erd3VOZkU3L2J2MDRLRXBuNWlpalN5UDUxaFZh?=
 =?utf-8?B?eDlJam93N3lUOXkxODBZMjdwcVpxZWRJcFozTFFiTHE2S0FwSEdxaTE0cUVW?=
 =?utf-8?B?RTJOY0JRNHpuS1paNVlaNGErU0xESWNNMUV5QTRvK0VuYXdVYU5rYmtvTGFp?=
 =?utf-8?B?dVlTdm8wUUZJNG05UEdDWE5WYjFBaDI3NUtvc0p1VWJSa1dQRmtMaCtDdC9S?=
 =?utf-8?B?RjQ3Wk0rMjg1NllKUnNHYjRLbGh2V05FeTMrOEFBcUFWZWJRK3VhTjZnTjNF?=
 =?utf-8?B?VnAvZXV4cHFMQjZzNnNrZHZYRFBFMzRwNm5oNTE0ejhlTmx3RllHcC9HZTFz?=
 =?utf-8?B?N0p0U3EvSEtWSmJzUklSbzNLVHhqeVVGbUQ5V1c0Z2FIY0NJUnc0WFY1K01y?=
 =?utf-8?B?U09xT0pXcVZTY2lndExCcTQvc0E0V0prY1FjSE8yL1JaRVhrY2VrVVI1YTFQ?=
 =?utf-8?B?YWdLQlMyWEIraGQwYjJQZDlmbEUyOEU2RVVaeTY4VkFnWDNKN2hOOHNRRnh5?=
 =?utf-8?B?dE9ySFU2OFpLaVVjTFJzTXJJMG9JRFAvNE9jSURVZjFhRU9kNW8rV01sWHJD?=
 =?utf-8?B?b3NZaEZEY2luREFyeGRxbXpYLzZ2RW02dVVXekowcGdsSXZxdTdVemZZQW1H?=
 =?utf-8?B?L0R3Q3lZQ1VRRkc2TURtNkJZWGZEZURqNDVUWkM5aGsvZ2NaekVsSWRncjd6?=
 =?utf-8?B?UHBQM2cyOVoxZlF2VnNNenQrc1VLblIyQXV0cllZek94aE9JNUZpdTNKeEZB?=
 =?utf-8?B?YnNzVU4zb2prb2ZveExTRWFNc05taG1yNzRYWVprRkhReDNlNDhFL2tPQWdR?=
 =?utf-8?B?dlBjVERwMXhkN1o2OUkxVkFCQ0d2MStVVVZ4SGxxclp4Mkc2YTI1NUlObS8y?=
 =?utf-8?B?VjFGUFNzR2g4aWtPYXl2QjBIRVpVS2FjN0ptYjNhemdBQ0ZwTnZvdi9zN3pQ?=
 =?utf-8?B?bEtmSGRtQnJmbUlmZlVDNzRZclROUS8xVmxJTE96dDNHbzJlV000UWRuU1dX?=
 =?utf-8?B?TnFQTWUrK2ZSZU4xNUcwVWF2aUxZK0hlVTZhRmVCZ2hoOHhPaGRFVHBSZVIr?=
 =?utf-8?B?U0U0bnd2QTMxb3lxUTltM21LTzRsVi81bk9IdVc5eXpXOGVXMnBmQ01oaXpL?=
 =?utf-8?B?VVpESnJZbTQwU3NxWnN2Zm5UcHZVWHZaNUZrY2xZdzlXb0E0bW45bWJ4SExS?=
 =?utf-8?B?VGVLZDQ4TFJKY3BkVG9xL2lpbzBDbWM5LzVmTnB4bUdRMnJsV2tFUmlQSUVQ?=
 =?utf-8?B?TTJ2b2h4QTR0NWVIeFFmUkc3MVB3MDArdDBhQkdJVmkxeXJRMkw2TExGOUZm?=
 =?utf-8?B?YzdLd1lUVUEvREhXR0c5SGJKVFNGOEt3NlVQYU9JKy9OZFdjVUZVZlVUK0Jz?=
 =?utf-8?B?Z28rd2RJMVhtSEsxZlplVHY5TW96aG5zUTIxcmt3aUdrSm5BQ1k5Y2htbDYx?=
 =?utf-8?B?YUxBTEpiNTEzUkZtSmdaS0lEaURmWVB1bC84YmpZQ0J4WXFtaWdtRnhlTVpl?=
 =?utf-8?B?N0xwMWwxdytkMlRtMXVGUVBWWW5wbGZkMmlvMVVXNTdKS0w0N0NYT3lKNlVu?=
 =?utf-8?B?QVFJMVZrV0pONXRkekJTRENSc29xaWdCNlJ6b3Q5NDhlOVh5ZVV4eUx2aTNT?=
 =?utf-8?B?Q0dHZWpESFpMdWRJMk52YWsyVVhiUmIwM0QyRy94M3A5QUNwUHVoU1BhWHN2?=
 =?utf-8?B?QUNkd1YvSXg2andlN1lVOWFuaXowTVZiazlhamNjU3pONzlVeGVhWmhraUZ5?=
 =?utf-8?B?ZHlPSVBOUWRDaFBUWmJFb2g4RWkrVUFVMDdSYUx1ZDRLempTOXF3S1VuVCtL?=
 =?utf-8?B?b3RTUEwwQjluYXlEaTRzK0ptaGZ3Q0c0b1NvUUZPb1k5b1g2VjRDWEZuelN0?=
 =?utf-8?B?aE82bzN1MmcxdW1tRjBsbHZzTTJpU0ZkS2NSVENBaGVOSHFiWk1NdVArVE83?=
 =?utf-8?B?U3R6MHl1NTBrRGxpNE1PaXJHdGtiVFNBYzZZL1hNSnVZQ29XU1phOUd3SlNV?=
 =?utf-8?B?dHJXYi9FRnE1aUhTZHlDaFJWL0ZDd1VxbnltaS9pN0NqWWtsQndObkFTbWNh?=
 =?utf-8?B?Z1QrdmJENCtpQ3hEdnp6R2JkN0NKL2FmWWhhbUNkamxUaFVuZ0hrVW90d1d5?=
 =?utf-8?B?bG9lQStwajNDcmMxYmtkZStHY2VoRUhQc3dlR21aWU5xTzlwaUcyNGRBTzdZ?=
 =?utf-8?B?V1FRR1hsZnlVRUkzL1VBNlRXWncraHkzUlFjdUdHcFQwV0I1WnMxZC9MQlNt?=
 =?utf-8?B?U0dTQUFvZnVnTlBnLzN5eWsyZCs4blpRMGVEUGJ2VEFWM3RxalI3dHZvOGlN?=
 =?utf-8?B?Um0xWmxMS04rU1ZWTDdpcTNGOWdGc0I3VE9FQ1RlMnZjb2pBdit5Zz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: af38061d-46a9-46fc-b054-08df54956bf1
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB999112.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:08:04.9118
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lV3wBIwQTSRcBXJJA5ehsGymBsqx9eLtVKc7FTRZ85ZQ/feJ0wRmXsITDK9P6YFIDXa7jLloEZ3WM0bOTJ3sEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF5C5D42165
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a dedicated full-data entry point that reuses compressed extent
loading, copies encoded data into destination blocks, and prepares
metadata using the relocated addresses.

Requires compatible destination compression settings and fragment-backed
files remain unsupported.

Assisted-by: ChatGPT:gpt-6.1-sol
Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>
---
 lib/compress.c         | 105 +++++++++++++++++++++++++++++++++++++++++++++++++
 lib/liberofs_rebuild.h |   5 +++
 lib/rebuild.c          |  14 +++----
 man/mkfs.erofs.1       |   4 ++
 4 files changed, 119 insertions(+), 9 deletions(-)

diff --git a/lib/compress.c b/lib/compress.c
index 00362db..3a5f1dc 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -27,6 +27,7 @@
 #include "liberofs_rebuild.h"
 #include "liberofs_fragments.h"
 #include "liberofs_metabox.h"
+#include "liberofs_rebuild.h"
 #include "erofs/decompress.h"
 
 #define Z_EROFS_DESTBUF_SZ	(Z_EROFS_PCLUSTER_MAX_SIZE + EROFS_MAX_BLOCK_SIZE * 2)
@@ -2502,6 +2503,58 @@ int z_erofs_compress_exit(struct erofs_sb_info *sbi)
 	return 0;
 }
 
+static int z_erofs_rebuild_copy_data(struct erofs_sb_info *dst,
+		struct erofs_inode *inode, struct list_head *extents)
+{
+	struct erofs_sb_info *src = inode->sbi;
+	struct erofs_buffer_head *bh = NULL;
+	struct z_erofs_extent_item *ei;
+	erofs_off_t total = 0, pos = 0;
+	unsigned int bs = erofs_blksiz(dst);
+	int err = 0;
+
+	list_for_each_entry(ei, extents, list)
+		if (!ei->e.inlined)
+			total += round_up(ei->e.plen, bs);
+	if (total) {
+		bh = erofs_balloc(dst->bmgr, DATA, total, 0);
+		if (IS_ERR(bh))
+			return PTR_ERR(bh);
+		erofs_mapbh(NULL, bh->block);
+		pos = erofs_btell(bh, false);
+	}
+
+	list_for_each_entry(ei, extents, list) {
+		erofs_off_t off;
+
+		if (!ei->e.inlined) {
+			for (off = 0; off < ei->e.plen; off += bs) {
+				char buf[EROFS_MAX_BLOCK_SIZE] = {};
+				unsigned int len = min_t(u64, bs, ei->e.plen - off);
+
+				err = erofs_dev_read(src, ei->e.device_id, buf,
+						     ei->e.pstart + off, len);
+				if (err)
+					goto out;
+				err = erofs_dev_write(dst, 0, buf, pos + off, bs);
+				if (err)
+					goto out;
+			}
+		}
+		ei->e.pstart = pos;
+		ei->e.device_id = 0;
+		if (!ei->e.inlined)
+			pos += round_up(ei->e.plen, bs);
+	}
+	inode->u.i_blocks = erofs_blknr(dst, total);
+	erofs_dbg("copied compressed data for %s (%llu bytes)",
+		  inode->i_srcpath, total | 0ULL);
+out:
+	if (bh)
+		erofs_bdrop(bh, !!err);
+	return err;
+}
+
 static int z_erofs_rebuild_load_extents(struct erofs_sb_info *dst_sbi,
 		struct erofs_inode *inode, struct list_head *extents,
 		bool force_omit_fsmeta)
@@ -2664,3 +2717,55 @@ out:
 	}
 	return err;
 }
+
+int z_erofs_rebuild_write_full_data(struct erofs_sb_info *dst_sbi,
+				   struct erofs_inode *inode)
+{
+	struct erofs_sb_info *src_sbi = inode->sbi;
+	struct z_erofs_extent_item *ei;
+	unsigned int algs = 0;
+	bool partial = false;
+	LIST_HEAD(extents);
+	int err;
+
+	err = z_erofs_rebuild_load_extents(dst_sbi, inode, &extents, false);
+	if (err)
+		goto out;
+	list_for_each_entry(ei, &extents, list) {
+		if (!ei->e.raw)
+			algs |= BIT(ei->e.algofmt);
+		partial |= ei->e.partial;
+	}
+	/* The lcluster-index layout can describe at most two algorithms. */
+	inode->z_algorithmtype[0] = algs ? ffs_long(algs) : 0;
+	algs &= algs - 1;
+	inode->z_algorithmtype[1] = algs ? ffs_long(algs) : 0;
+	algs &= algs - 1;
+	if (algs) {
+		err = -EOPNOTSUPP;
+		goto out;
+	}
+	err = z_erofs_rebuild_copy_data(dst_sbi, inode, &extents);
+	if (err)
+		goto out;
+	inode->z_advise &= Z_EROFS_ADVISE_INTERLACED_PCLUSTER;
+	inode->fragment_size = 0;
+	inode->fragmentoff = 0;
+	if (partial)
+		erofs_sb_set_dedupe(dst_sbi);
+	if (inode->idata_size) {
+		inode->z_advise |= Z_EROFS_ADVISE_INLINE_PCLUSTER;
+		erofs_sb_set_ztailpacking(dst_sbi);
+	}
+	inode->sbi = dst_sbi;
+	inode->z_lclusterbits = dst_sbi->blkszbits;
+	err = z_erofs_prepare_layout(inode, &extents, !partial, false);
+	inode->sbi = src_sbi;
+out:
+	if (err) {
+		free(inode->idata);
+		inode->idata = NULL;
+		z_erofs_rebuild_free_extents(&extents);
+	}
+	return err;
+}
diff --git a/lib/liberofs_rebuild.h b/lib/liberofs_rebuild.h
index 38b0b82..389eacd 100644
--- a/lib/liberofs_rebuild.h
+++ b/lib/liberofs_rebuild.h
@@ -17,6 +17,11 @@ struct erofs_rebuild_params {
 	bool force_omit_fsmeta;	/* reject data references to the primary device */
 };
 
+int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
+				 struct erofs_inode *inode);
+int z_erofs_rebuild_write_full_data(struct erofs_sb_info *dst,
+				   struct erofs_inode *inode);
+
 struct erofs_dentry *erofs_rebuild_get_dentry(struct erofs_inode *pwd,
 		char *path, bool aufs, bool *whout, bool *opq, bool to_head);
 
diff --git a/lib/rebuild.c b/lib/rebuild.c
index 36699d5..3793df0 100644
--- a/lib/rebuild.c
+++ b/lib/rebuild.c
@@ -347,15 +347,13 @@ err:
 static int erofs_rebuild_write_blob_index(struct erofs_rebuild_params *params,
 					  struct erofs_inode *inode)
 {
-	int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
-					  struct erofs_inode *inode);
-
 	if (is_inode_layout_compression(inode))
 		return z_erofs_rebuild_load_metadata(params, inode);
 	return erofs_rebuild_load_chunk_index(params, inode);
 }
 
-static int erofs_rebuild_write_full_data(struct erofs_inode *inode)
+static int erofs_rebuild_write_full_data(struct erofs_sb_info *dst_sbi,
+					struct erofs_inode *inode)
 {
 	struct erofs_sb_info *src_sbi = inode->sbi;
 	int err = 0;
@@ -413,9 +411,7 @@ static int erofs_rebuild_write_full_data(struct erofs_inode *inode)
 			  inode->i_srcpath);
 		err = -EOPNOTSUPP;
 	} else if (is_inode_layout_compression(inode)) {
-		erofs_err("compressed files not yet supported: %s",
-			  inode->i_srcpath);
-		err = -EOPNOTSUPP;
+		err = z_erofs_rebuild_write_full_data(dst_sbi, inode);
 	}
 	return err;
 }
@@ -466,7 +462,7 @@ static int erofs_rebuild_update_inode(struct erofs_rebuild_params *params,
 		else if (datamode == EROFS_REBUILD_DATA_RESVSP)
 			inode->datasource = EROFS_INODE_DATA_SOURCE_RESVSP;
 		else if (datamode == EROFS_REBUILD_DATA_FULL)
-			err = erofs_rebuild_write_full_data(inode);
+		err = erofs_rebuild_write_full_data(params->mergeroot->sbi, inode);
 		else
 			err = -EOPNOTSUPP;
 		break;
@@ -664,7 +660,7 @@ int erofs_rebuild_load_tree(struct erofs_rebuild_params *params)
 		return ret;
 	}
 
-	if (params->datamode == EROFS_REBUILD_DATA_BLOB_INDEX) {
+	if (params->datamode != EROFS_REBUILD_DATA_RESVSP) {
 		if (erofs_sb_has_ztailpacking(sbi))
 			erofs_sb_set_ztailpacking(dst_sbi);
 		if (erofs_sb_has_dedupe(sbi))
diff --git a/man/mkfs.erofs.1 b/man/mkfs.erofs.1
index a66025c..e970a4b 100644
--- a/man/mkfs.erofs.1
+++ b/man/mkfs.erofs.1
@@ -530,6 +530,10 @@ image layers.
 \fB\-\-clean=data\fR: Import complete file data from all source images into
 the destination image, producing a fully self-contained EROFS image that does
 not depend on external blob devices.
+Compressed file data is copied without decompression or recompression.
+As with blob-index rebuilds, specify destination compression settings
+compatible with the source images, such as the same \fB\-z\fR and \fB\-C\fR
+options used to create them. Fragment-backed files are not supported.
 .TP
 .I rvsp mode
 \fB\-\-clean=rvsp\fR or \fB\-\-incremental=rvsp\fR: Reserve space for file

-- 
Git-157)

