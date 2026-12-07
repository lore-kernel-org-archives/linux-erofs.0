Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C63D606A31D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 19:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CtLGNODy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjs834sx7z2xlh;
	Tue, 08 Dec 2026 06:08:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c10c::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796670515;
	cv=pass; b=JBK21Sh86v+/OFJH4xQ4BgOP9Tg3+fryilqUJBqSBRShBgZYvjtkOUdHRpVNAOrTbiDo/3U3JnjU97odQJCgnNPdqeN+2cXKyyK8VK6+LJ1261O8vlksM+quQ2PPRBGC28DoIhus6Fhnk8RC1K7LT45vKsHKjSM+4It38uKGQJ3MjS34fG012hEa1sFE0438oet39v/40m8PNNBgIQVJ8fTgUHWZb6NwppNJl0vzQHCyD+BbmnSOAL/TS/gx8wrkHMihwY53ycMYptPcvRHOwy033rchcV6hSrV2Ub3Vj/W5PysFkwKY3KZ2PH5oVD0dDMP2K37X3sbcoL9a8f+Xpg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796670515; c=relaxed/relaxed;
	bh=2tt4JPj03h3Xbyp9MDv299e/ksElwhOxkV4Nmh3gS+M=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:MIME-Version; b=cd8tKLA/jQQkq6/x5xeNdKkEKJ1rfPpOqE+qET9lUvJ69y0JB0cB7EASgEfYiijP0U1AY0TudclnBKIV9WlVXwknpk3a5oR9TNmuZbMWI9/pv2n9oMMkWn8HroGpxsg1m0N3BPZRhu/HeSPDfhHE73akt58/ftmi2fVEDdknpuCRgk/wan9sLN/5gY4BH/twHyP1qtGRwozT1CoUFm2xCoSFF/u416f5wvUVxfQJ/5OZtDipRHqxf+Vqynmv1IgbaBqHV6aJealQrEodN+L/HXFEiwW59ffrmQhA6oGqZxrQG9guh91DNcozPYWhXT4VZe7sh/jK06h1Reu0ADeZQw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CtLGNODy; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c10c::1; helo=sa9pr02cu001.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=CtLGNODy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c10c::1; helo=sa9pr02cu001.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org)
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazlp170130001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c10c::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjs820dRxz2xSS
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 06:08:33 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E1gdTxkZqAznVO8sea7Cm7IsvPDiTOJBAr9s9ApZIa/F1SGngr+OomwZ9BZAam8sGWRmYiH9a+uwxvRQGo6ZGd3772Ykpcc0dAOpKH3Avc3tyoygSbbWiKX/vkGAo62MYLl9Ni3br6RoozABkvFTMrBteVnEbIJgf8E+XrsEHXhAPaRjEO71D+FZ3FLA2r0rfqmmBqX/ipoq1tJx12zKFRhtdXhi/iV11stokxbuP23VuJfveSwhlicDpz5Ns+YQtrSdKMbu79PXHNKOtju5XXd9trXsIEZyr9E+/1ZcVYcbV8u6N9aUhuO5bR8WJf879NJ+0nnFmF9KoISI/CPV+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2tt4JPj03h3Xbyp9MDv299e/ksElwhOxkV4Nmh3gS+M=;
 b=MImJrDlRXOosck6g3b9gBPS0If5HasqmlZdeSRTosxW22QMeJdm7HIw0gy+7ap1XfLJhX+ylsarD726419RzotyGG0LbaWxmsVqko3cggPuAgnQkB6pn2Y929kMxAgG2ivb2Qia4N5CIxcmKreDoN9qqCESAL/9QxyYTUkN7U8AqAjOAmrGcaBo5wjIYnOEXx6fe96d2aRfJ19SWlYF226ArUhq4ci8TruLTBcnnPrKUMGRVH2jXc6RfWiEi7I9mqWeB5Vm0W9s1gkCv5fQwXljGvtaBSsCFw+j9cxaDEaVUdR8VW2wSirBhCiWAmPCdwxFQzKserGYeLe6WQn35Vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2tt4JPj03h3Xbyp9MDv299e/ksElwhOxkV4Nmh3gS+M=;
 b=CtLGNODyhj+YCegKUdyMx0ibNdTREPOThcUQIq9LpbA8WnceR/rFvreLgn/xHO3eE9sjuXSAJfFcoWSyiywv4CsOikCYNvW3RKSdbW9gWzZ2o3snKNKtcoDrVA3fl/rlo4hEbg7z3JWjfJPND7lHOPRiIANLcqu2P4oGVgT7fwdfZxGrBamq/IKmG9E8/3tn5YBO23OO1UDW3Ub0EFPfVWK2o3wg+Aos2TpzrXvmTrJeMw13XiW38m0JXYN3U3RmG32/Q/SJRggAQo5QoUpbxv/nwzSe3VOBYxVhNux7LkDOIJvdxOwfT4FX8Xng/pi2wVOyUkbWJkZYOiqQ+6UcDQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 (2603:10b6:510:38c::12) by DS5PPF5C5D42165.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::64f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Mon, 7 Dec
 2026 19:08:04 +0000
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f]) by PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:08:04 +0000
From: Lucas Karpinski <lkarpinski@nvidia.com>
To: linux-erofs@lists.ozlabs.org
Cc: jcalmels@nvidia.com,
	Lucas Karpinski <lkarpinski@nvidia.com>
Subject: [PATCH v2 1/2] erofs-utils: rebuild: extract compressed extent loading
Date: Mon,  7 Dec 2026 14:07:31 -0500
Message-ID: <20261207-compressed_inodes-v2-1-3436e8591f3c@nvidia.com>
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
X-MS-Office365-Filtering-Correlation-Id: b8b5fa8d-f2d9-4aea-bd10-08df54956b6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|5023799004|18002099003|22082099003|261022113327099003|261022115727099003|56012099006|261028144727099003|261021135927099003|261021133027099003|261022075727099003|261022105027099003|261021130227099003|10067099003|261026130827099003|261026135527099003|261026140227099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	6Bpct9zGbFQHOd6YDwPIRwCR5s13mKM9xQyFi1is/lB+zc6dJfzFykdkR6Z2NEGVI9s92UtrFHqLoh0mgKhd7VXgL8zCcDgh/6qsN5IcFEIOa9BEdn/lxR50hGX/L05H+N//lDeLtsPcw+Ud9ZpxaguOUsAgRpSuACfr2/ms1fPld5fJBWjrvxb6TeC0NWqeAwGVlfJSz2qsjOynMFmU+FFZBQX1t8ol+adK84SLZxfDquDbdfzx98KvIhjbYdndkYsKlFS+raW66oKwG9DvWWl9tzPa9yOqcr4ME32gzu6OvkHczGpHCKbDMM1seAuZS5nNK3+rhg6i1nJDqWpFVbj3GYSIXtSrHuWgKCJzHgVNYM4S6u1CZapuzXc2koNmLcGvplvx9IujEYTwU4OXB6oAQaYqOHqH4L6bCYu6EHI/kkg/lwGUxpl8INrE+6K2xZHO9xC2EWQaPe9ud2qhSTrhF+x/Q7cg9zJRR0/jNQBCQu03dpkgW/w7EwmoT0xm9ccSvi6IviE7NGUgZFm6gVnDGVDcf5DiOZKuHaoiz7jtcd1deMMwV95SlgmwRT+1ATdXrmHDfRZ54sYXL8tQfd+bM0JzCpkRfkYxZRSC1esm/FHSCB4sUenDsNsnbtFNzN1PvMslA3peeCvuak11mzwcM4zwSjf5zFalLjUCLoE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR12MB999112.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(5023799004)(18002099003)(22082099003)(261022113327099003)(261022115727099003)(56012099006)(261028144727099003)(261021135927099003)(261021133027099003)(261022075727099003)(261022105027099003)(261021130227099003)(10067099003)(261026130827099003)(261026135527099003)(261026140227099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dkpQd1ByQ0tZcFJDOTkwZWZBdGpZMTdwQ01nSkRSQmJEYmtQRnNibXRJeXFG?=
 =?utf-8?B?V2QxY210S3hOY2tWUjJON1RpZVJKTjNOMHpkeTJoWElQMWxaK3IrcHVlTVVH?=
 =?utf-8?B?cFZuNkp1TkVSQWtvRzdBdStvcUVOY0E5MDdXOVhYcUdlMGlQblI3UFpJTXc2?=
 =?utf-8?B?dG92dy9lYTZZenp5d0dLbGVsRWJtaWZ6NkI3NHBleVBWTHhXTUJVWWlZYUdO?=
 =?utf-8?B?ZTd6ZU1kR3I2MjdkTjR0MC9XU2VHZWtPS2FCc1RDWTd6M0VicEpDNnpMTzlD?=
 =?utf-8?B?Q0lPQkV5RWdScXZmTDVBWk5QS3lLZldGSXZYSnpQcjY0NGMxRlhreThGdDg3?=
 =?utf-8?B?NlY1ZzZFNEV1Ly9wNk9EOTE1SkZqMFRiZWZ3bXN4eENPa1BLMUwrSDBKVmVo?=
 =?utf-8?B?TmZPcVAxajBzdlorcjkwbExzbU5RTVllNlE2aEVkYUV6WXFOSXhuUW1vU2Uw?=
 =?utf-8?B?Y0M4b1dsN0hpUDA2K1VoMXAxYzBJRHgrQk5yQ01LdTVjcHlCNERMK3lmRFJl?=
 =?utf-8?B?QzVVSFJNdEJsZDZxTW1pNFVSMU1kNi8weWU5MXo4Y2NuQ0EvOVBvZzM1TlBu?=
 =?utf-8?B?VkkvNSt0VU4yWG9FeUdjenlBM3hzOWJIRGx4eWp4R1FJUHFvekNvc0o3aHRx?=
 =?utf-8?B?UG9qaDl1TGxWbWZEMDBKcWhjaFIzRFFBQWJ4SkFaaDUxcmcvZkJzaGV4azZv?=
 =?utf-8?B?bXlOdmRXdXlTNk4xc0ZLZC92bGNDM2VuT1F2aVFXN05aUitZMVNmZFRyYnJK?=
 =?utf-8?B?RU5wb1cxSFFYbDJIVjZrWnp0dHlyVit5NXhFaW9qN1NaNGxRZGpjUG4yM251?=
 =?utf-8?B?d1UxMjBhUko3bE5nRE53bHFBY1lya2JKRGIreWdUdGRFeGl1MWMwWHFOWFhD?=
 =?utf-8?B?UmFTcEtBSlo1cnZKSmxMclY1VFRLK3ppNkVaeEZ1RkVyaS9tQVV6SzRUOU5a?=
 =?utf-8?B?L1hlTlpDbHBpY0xkV0FGV0J1TFhsczc0Q0dwdzlLSW1UNWlrbE4yczU2eXZS?=
 =?utf-8?B?TEZuaEYwdVRnOTQ1SCtlaHJSQmhMakVpUHdISVRDOGxDbTQvangvRVFaMHp6?=
 =?utf-8?B?amRxVGhrVTg4TFhTeVd1VFoycFZZaVNxRGRkMnFMYW5TOFRxdkRtb0NuUnRS?=
 =?utf-8?B?MnRjczdsMk1URWJjMmp3RDBUMFRxc1BIMHFidEZXWExtQ2hGR1cvUUNrTHlH?=
 =?utf-8?B?N3J6U1pGazIvanduTjZHWUM5MnRvTzlBQVgxdmtKR28veWdJN3orUFRtWmF4?=
 =?utf-8?B?R2tKU3V4Rmt3K29IdEljUTRsTW5uS2ZsZ3kvQ013a0ZDdVpmSXdLelNsQysy?=
 =?utf-8?B?eGh6OUJrNG1MUHZKTHV5M1ZOMDRHNG1nWUg4SlZqTlZWbEJONUJrUmN2N1lW?=
 =?utf-8?B?eUQ1QXZrVzI1ZVpSVTR1NWNQZndlSXI1UzVmRnU2V0tzT0lxUjB6Nk9yQnNK?=
 =?utf-8?B?d2RneUY1YzB3SlFEQ0IyU0FIZU9CdkwvTDA4VWZBQnFLeFJWM1hzd0w2YURj?=
 =?utf-8?B?TzF4NDFTOE5nUTBQbzZPSHZPcG5RL1ZkdG4vTGhGanRKRTI3WURGdHVicWxW?=
 =?utf-8?B?T0RVNlFLZlYrR2hvREIvVjY5bEx1cVlQMGQ0Uzh4aXoyU1A1cmczMTNrNWYw?=
 =?utf-8?B?V0Q3TEUxMDZITmdwQlpGSHhKdlM0YjZIWTZqOWpaL2NtQlQvMGJENGhURkNB?=
 =?utf-8?B?UVRmK2tlR25TSFQ5NXJQQkZ4NDk3WXJML2JCdnNkd2RueHFkRTB6K3hDWmk1?=
 =?utf-8?B?Z1F4eEhZMWxKYjB4M0R0TE1PWjl0bk01WjBISnBhMWJHZXY3TE9DcjBMMmdm?=
 =?utf-8?B?Z0JTdzZCdFlGU3ppNTRoaXRDNU1jRW9BUkpZMkNtMlRaN3NqQjRUSE5TSGRZ?=
 =?utf-8?B?akVxMVQyQUdYV3FZbW8xVFB0NEpZVktFWXRtM0hjMU5CejJla3k3Tzd3M0FM?=
 =?utf-8?B?cThRc0VxU3ZnQ2psUi94SUsrWXFSWVFsMXRGZE51dWw0TURYSDZkZDBQdDNN?=
 =?utf-8?B?LytFSHhvUG5RajhvcmNLdEFOdmRZTW1zUFNnZ0lxMkZsYnRqbG5OUHRyeksz?=
 =?utf-8?B?aHJ6OEpaRzJtaFVwL0t5QUwramg5UXVnSlNsL3pNWFJINkh4S3ZlK2hFN3k2?=
 =?utf-8?B?Z0pVcnVnTXQrN29kQ1FjeVRNTXNiZ0phMk93Y1U2emtpTncxMXc4eGxya1VQ?=
 =?utf-8?B?ZWw1UkVOOElObDd6NEFGRVZ4dFY2Wit3YU1Fc2Q0ZTR3UWNucjF4dkNpK045?=
 =?utf-8?B?cXNoUU5XSFZjM1VHZHMwalNnam5hYloycUdCZkFWbC9Bci9seUpseWpkZDBH?=
 =?utf-8?B?L09lUWo3NTRrK2FORUNBelRlb05tanM5SFhFVmpjYmVPT1lxYThhUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8b5fa8d-f2d9-4aea-bd10-08df54956b6f
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB999112.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:08:04.1341
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xuY1A3ts0+jsSvB784JKAYH5Ex44fBI4FwUQRsM9pj5M7cghNW2C6lllwaGvy4zqsNVWDdIwGL6YV9gr0qKYxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF5C5D42165
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Separate source extent discovery from external-device mapping and
metadata layout. As well as make extent-list ownership explicit for
callers.

Assisted-by: ChatGPT:gpt-6.1-sol
Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>
---
 lib/compress.c | 103 +++++++++++++++++++++++++++++++++++++--------------------
 1 file changed, 68 insertions(+), 35 deletions(-)

diff --git a/lib/compress.c b/lib/compress.c
index 49dd191..00362db 100644
--- a/lib/compress.c
+++ b/lib/compress.c
@@ -2502,20 +2502,17 @@ int z_erofs_compress_exit(struct erofs_sb_info *sbi)
 	return 0;
 }
 
-int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
-				  struct erofs_inode *inode)
+static int z_erofs_rebuild_load_extents(struct erofs_sb_info *dst_sbi,
+		struct erofs_inode *inode, struct list_head *extents,
+		bool force_omit_fsmeta)
 {
-	struct erofs_sb_info *dst_sbi = params->mergeroot->sbi;
 	struct erofs_sb_info *sbi = inode->sbi;
 	struct erofs_map_blocks map = {
 		.buf = __EROFS_BUF_INITIALIZER,
 		.m_la = 0,
 	};
-	struct z_erofs_extent_item *ei, *n;
-	erofs_off_t pend = EROFS_NULL_ADDR;
-	bool consecutive = true;
-	LIST_HEAD(extents);
-	int err, device_id = -1;
+	struct z_erofs_extent_item *ei;
+	int err;
 
 	if (sbi->blkszbits != dst_sbi->blkszbits) {
 		erofs_err("filesystem block size mismatch: %d for image %d, target %d",
@@ -2529,7 +2526,7 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 
 		err = erofs_map_blocks(inode, &map, EROFS_GET_BLOCKS_FIEMAP);
 		if (err)
-			goto err_out;
+			goto out;
 
 		mdev = (struct erofs_map_dev) {
 			.m_deviceid = map.m_deviceid,
@@ -2537,15 +2534,15 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 		};
 		err = erofs_map_dev(sbi, &mdev);
 		if (err)
-			goto err_out;
+			goto out;
 
-		if (params->force_omit_fsmeta && (map.m_flags & EROFS_MAP_MAPPED) &&
+		if (force_omit_fsmeta && (map.m_flags & EROFS_MAP_MAPPED) &&
 		    !(map.m_flags & (EROFS_MAP_META | __EROFS_MAP_FRAGMENT)) &&
 		    !mdev.m_deviceid) {
 			erofs_err("%s: file data refers to the source primary device",
 				  inode->i_srcpath);
 			err = -EINVAL;
-			goto err_out;
+			goto out;
 		}
 
 		raw = (map.m_algorithmformat >= Z_EROFS_COMPRESSION_MAX);
@@ -2553,16 +2550,14 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 		ei = malloc(sizeof(*ei));
 		if (!ei) {
 			err = -ENOMEM;
-			goto err_out;
+			goto out;
 		}
 
 		if (map.m_flags & __EROFS_MAP_FRAGMENT) {
-			DBG_BUGON(!(inode->z_advise &
-					Z_EROFS_ADVISE_FRAGMENT_PCLUSTER));
+			erofs_err("fragment-backed files are not supported in rebuilds: %s",
+				  inode->i_srcpath);
 			err = -EOPNOTSUPP;
 			goto err_free_ei;
-//			inode->fragment_size = map.m_llen;
-//			DBG_BUGON(inode->fragmentoff != map.m_pa);
 		} else if (map.m_flags & EROFS_MAP_META) {
 			DBG_BUGON(inode->idata_size != map.m_plen);
 			inode->idata = malloc(inode->idata_size);
@@ -2577,8 +2572,8 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
 			ei->e = (struct z_erofs_inmem_extent) {
 				.length = map.m_llen,
 				.plen = erofs_blksiz(sbi),
-				.pstart = (pend != EROFS_NULL_ADDR ? pend : 0),
-				.device_id = device_id < 0 ? 0 : device_id,
+				.pstart = 0,
+				.device_id = 0,
 				.raw = raw,
 				.inlined = true,
 			};
@@ -2591,16 +2586,11 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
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
-			pend = ei->e.pstart + ei->e.plen;
-			device_id = ei->e.device_id;
 		}
 
 		if (!raw) {
@@ -2611,23 +2601,66 @@ int z_erofs_rebuild_load_metadata(struct erofs_rebuild_params *params,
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
+	struct erofs_sb_info *dst_sbi = params->mergeroot->sbi;
+	struct z_erofs_extent_item *ei;
+	erofs_off_t pend = EROFS_NULL_ADDR;
+	bool consecutive = true;
+	LIST_HEAD(extents);
+	int err, device_id = -1;
+
+	err = z_erofs_rebuild_load_extents(dst_sbi, inode, &extents,
+					  params->force_omit_fsmeta);
+	if (err)
+		goto out;
+
+	/* Translate source mappings into references to the external image. */
+	list_for_each_entry(ei, &extents, list) {
+		if (ei->e.inlined) {
+			ei->e.pstart = pend != EROFS_NULL_ADDR ? pend : 0;
+			ei->e.device_id = device_id < 0 ? 0 : device_id;
+		} else {
+			ei->e.device_id += inode->sbi->dev -
+					  params->force_omit_fsmeta;
+			if (pend != EROFS_NULL_ADDR &&
+			    (pend != ei->e.pstart || device_id != ei->e.device_id))
+				consecutive = false;
+			pend = ei->e.pstart + ei->e.plen;
+			device_id = ei->e.device_id;
+		}
+	}
+	inode->z_lclusterbits = inode->sbi->blkszbits;
+	err = z_erofs_prepare_layout(inode, &extents, consecutive, false);
+out:
+	if (err) {
+		free(inode->idata);
+		inode->idata = NULL;
+		z_erofs_rebuild_free_extents(&extents);
+	}
 	return err;
 }

-- 
Git-157)

