Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0375606A32D
	for <linux-erofs@archiver.kernel.org>; Mon,  7 Dec 2026 19:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e1tysNGn
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jjs861m0Gz2yQJ;
	Tue, 08 Dec 2026 06:08:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a01:111:f403:c10c::1" arc.chain=microsoft.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796670518;
	cv=pass; b=evJ02B6cBsq0UMgQ3j/XIEflKq66MF8Ts418059QR9nNMDe+X5+5XwjYpUytFhaneNSyUiUIeqE1HbXE6fbhVTBhviccEJ0yq2DGPTRGQZ8AWgiEREcN8sPi4tlQlCRiDfL4f55f46M9csCDq47vPq1glFm5OAsOmiYiBoSgyNOJ8NDTFsNTytbk4NGYV2OSFMsAPM8HzlHgDLTAcazPBcDE0NJ78TzQn2lHv/E3uAvpZZBx8ho/eFUlKk/1eOutDs8BdVcWrBvd4KvFpF6Auj5tcX3cBkRHpaTg3u0YHbF9z3Xm2h9g2Il9KWuOxVkJbPtdOd/+MU6YNH9P/4NcQg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796670518; c=relaxed/relaxed;
	bh=7o3jSvOKdLXMG83K7Uu/mbxT3QWFlaa/uSfJop2dZVc=;
	h=From:To:Cc:Subject:Date:Message-ID:Content-Type:MIME-Version; b=CmYE94ArxgdYHmO3irsP4oZJP+o6n0gwvL83GeK0GMJ6xgCNbKksGvNLRYZoY74+GrJpY0hloIyEW4H4X8VfbX+0DZ4NXbPLC/YahEKp6NeasltfLATLqIWyzI40FZcyBHJYJNJ1qbEHubZmlCnryGC/tuWVlyebdlzOCiqzujvtVarXJyUp0t0TywRhGdIH7u9EczKOmKwojhckDbAj3FreiwWjteyqhduqweS8kHRVMaWlPIfrAr6zEaGEqfUI/G+Dv44xnm0RnszZwfFGWYNgOzo7UmMc5R85O/4Di/KC99lNxR05kTV+pivXYdCtGW1TRIWJI5i4ezy25SAvLw==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com; dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e1tysNGn; dkim-atps=neutral; spf=pass (client-ip=2a01:111:f403:c10c::1; helo=sa9pr02cu001.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org) smtp.mailfrom=nvidia.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=e1tysNGn;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=nvidia.com (client-ip=2a01:111:f403:c10c::1; helo=sa9pr02cu001.outbound.protection.outlook.com; envelope-from=lkarpinski@nvidia.com; receiver=lists.ozlabs.org)
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazlp170130001.outbound.protection.outlook.com [IPv6:2a01:111:f403:c10c::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jjs854YHCz2xSS
	for <linux-erofs@lists.ozlabs.org>; Tue, 08 Dec 2026 06:08:37 +1100 (AEDT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=snmnswANX5mPUySHzxIOzBXxXWiS2fn5mdx4wv2LE9t8iIuWdfrIpMYcg4RU2EPAxaH+N4+LAn+M6U7eiIPjrxIhcjjz86G1cWOY7FKrcmV6gqzz357CCtLd5CQjwX7SKiqbOKDd7vPnUiNZ29FTnboTw51y5hGJh8/w7OyJWhbMaCR5uv5BzDPRa5o2QngjROYPZmg8Vju78wL0NT0z3R8UoNAvhyxlUt+laJ6NsZI0g8XwSEnCtXSkCmxG/ejupaLcEQaXUWhYyOPHvM5aOXHzlKLzU6M08W+D0kYUY3vhWdCoBiaHvM1JJLqDV7f3PcyzhNi9oO14v2yYjX4VnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7o3jSvOKdLXMG83K7Uu/mbxT3QWFlaa/uSfJop2dZVc=;
 b=lyyuz9d/euhNiqOjq5ZO1CIaVu9xvsMV8+tvNRMqSXPkoyhoVFhR1uBIyMpQDfToZ9HRsvBoSTAdbfOVANkUrSkrW2734OApbsDSST8KR51FBzsVfakY+28JwataeKpQa0YkV5UIMOM8BKTnZNmQyO47r2CYCM1/h9AbR/3+0lP5yvq1tAVN96rxkhBDxlZ0aoSeE/spQQxO9lETsiBX1Xh8thmkbKgRdhuuH3nQFAooKhe41LbKDguDxlXySUes9IocXgzsoIl5eFyABS834Ab5rZsaHsExBkx4mVDTAZo5tD4P6ZwDW1iVAazhkU8iWcayTaIkHoLDDfj1gPjICQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7o3jSvOKdLXMG83K7Uu/mbxT3QWFlaa/uSfJop2dZVc=;
 b=e1tysNGn6Vgb/NYVtKOmMvv8gDqx/oz9yQQdHA9ouOicxaEkrnVmnbxd4fYzDQaEZgdlIWmtTUV9Qtp/diQ/jjKJ96FNBoEeemlWh5avMJ11HhQHGUgbzU7w9MMDhtXJNA9OXQTDIyMRlAWZmacd4iwvR5+6us63Du8+EWg6IKQw+i4lqNYi5EoWg6ypHPhap7gizOQKDdhdqKKI83mTHzuIIUFeQrSpGt0g1B5ORP3W/B0Umqe0KJrInPJjMVe/85ul3QAVwfQw3Gvp13Z2A3eKFviI8Fh7eHUONQfIyfpjeb+lH0vG9Oi37Ge0XtOJznWEoJLD7qmHaOmPJkZF6w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 (2603:10b6:510:38c::12) by DS5PPF5C5D42165.namprd12.prod.outlook.com
 (2603:10b6:f:fc00::64f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Mon, 7 Dec
 2026 19:08:03 +0000
Received: from PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f]) by PH0PR12MB999112.namprd12.prod.outlook.com
 ([fe80::3c97:f642:2ba7:1a5f%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 19:08:03 +0000
From: Lucas Karpinski <lkarpinski@nvidia.com>
To: linux-erofs@lists.ozlabs.org
Cc: jcalmels@nvidia.com,
	Lucas Karpinski <lkarpinski@nvidia.com>
Subject: [PATCH v2 0/2] erofs-utils: mkfs: support FULLDATA rebuilds for compressed inodes
Date: Mon,  7 Dec 2026 14:07:30 -0500
Message-ID: <20261207-compressed_inodes-v2-0-3436e8591f3c@nvidia.com>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261207-compressed_inodes-4d9809e90ce2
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
X-MS-Office365-Filtering-Correlation-Id: b4f3ffe1-252e-4036-48f6-08df54956af2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|5023799004|18002099003|261022115727099003|56012099006|261022075727099003|10067099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	YfLggJ36g5tXiFG848rI3PDZEkiXBAuLA4EopsMrSL7F0+rS498eHrHTVXEaX1xRjrMA3rPH5PPYgnwUn7PRNLz/AGzX2AB86lo0b1JcougyNbAG0mS2VHsMgsC8o8LVrUr1vLXNp7yXyaqxPZ3y5kjb5ZC6MyrkS74+AX0a+/xChVXTaWTP8S51JL9REerDPqsryiVvhr1+q2P+bDiNIwUKj96IFtvczjoSY7ka+U6pkLrTWcntuUZDVBOSjjKWSvtrc/8QWZKQ9iMOnBZz8aGe+eGUytayuwh0bSwNXMW/fylChnXUoiOEjJ1K9Mg9POS4Q+nYcxu1uNbs16MKJqt1miOpB47inDQqqSKUBUoyxojEHLcjzs4KejoY6gzNYQ036PbJVspEAT/9ur0XjFZIvzLCrs2jyPU/tGwpgPtnqANrivXh5rfxeBEVew3A8nFYZs2Xww4O3Ci6lCMZDjVh0wlCjvot/2kFvPhRQMFvsMufL2CDbmIz5UeJzFx7FdNLTYNPYyFvCal19JcMiH5kCpiQQKc4MJsIUvNOz/esUNfT2X7ooMDtyWlfBg4xYE/f9RsnMWgFWoNjpRNUORdIyyrfBxqxqLNCaMJXpAB3SPdNQAuwZe8SL831nVJIgvIYzYxPO1YawBxGePIENnbWWncmTEk7/U97aOxKlAE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR12MB999112.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(5023799004)(18002099003)(261022115727099003)(56012099006)(261022075727099003)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RG4weFJFMW5CRG96T3FMcHVtY3BrTmI1SCtrZnhQYWQ4K1E1Q2pwU2Rvcmhh?=
 =?utf-8?B?NENsUFpzaHp2Ri9JNk9GUkxaT25LRW1RVWRBcWptMXdpYVlvNTUrYzFKN0pC?=
 =?utf-8?B?aU5XczIxbk92YkkyWnVDTWl4NTA4b0xGMXR5MGxPbUd0dzhnMFVxYi9zNUVj?=
 =?utf-8?B?T21qelQ3SDR6U3R4SGlMM2N1OVppQ1NUMUZ1S1NhUTVRdmJvK216bDM2R2sy?=
 =?utf-8?B?dUpSdjdsWFpJbFVSRmFtbzE4Y1NLbzM3clZKdFZtQmdQZEwwOHVGeUttQVNj?=
 =?utf-8?B?S3VHSUl2dml5VU5Md0xqWlpLWUJPNGRCQy9DblJyWWEvdXBLNkVrOUkvUWJF?=
 =?utf-8?B?VW53eDVVYlNsajB3M3hsMmNRRjNtWlJneEk2Z2p3ZVJNTmhRUkNWQzQ1Kzk4?=
 =?utf-8?B?OGQ4MzVadzl3WlQ3SHY4Y1MyZmJzQnVqMDZBeHBPYzAzKzNHOHdETkpnSm9T?=
 =?utf-8?B?QTlUeXRRNCtIdWFuSVVQZTI5UUplUTB5cTZBcGVtSmxxcWhpYjB2T2xtcDd4?=
 =?utf-8?B?MG5NaUFYd0oyTUdKMG5sc3BSWUhSdmVXcXJtQ0VJY1BaUWZNL2xjYUp1aHRn?=
 =?utf-8?B?cVJWNVk1RTFNaWQ5MUxCSDg5ZkRycE5lamhxdkQxVUwxRnpXU0laeC9OcEV6?=
 =?utf-8?B?TitreVBSamE4TEJSY2ZZQ2twaUZmbjJ1cEdrVHdZVk8wMVNPb3dMUHAxTUo2?=
 =?utf-8?B?T1JlRm9tWWp5VkYwM3NUd1lrdHc1dHcrbWlNYmVWcWI3NVdQVm8wTU9lK3Bn?=
 =?utf-8?B?eDF6cmtscmVWZ3J0VWVRN1ZIYk9xc0lTZHpKS2RoSTZoVmVhNUxEcDQ1ZnpK?=
 =?utf-8?B?MUl5S29LTEJGQmdITS94YUNnUldHa2NqWTJmNndoNVlLM3prbDFiNEh6ZWJ1?=
 =?utf-8?B?L1N4amkvam5mMmdyZDV0RkNuKzFUbE1zL3I5QUlaUnQxNDN0N1RRZHVGbkdN?=
 =?utf-8?B?VHZmOVVZMTR4djNmcGo5SFJoNEtENHpQYUlTV0pCbEFmQk1NZ01vQXdmZ2NC?=
 =?utf-8?B?eWRoQVU1SlBFU2FUTjdudzNIVXp5b3hNTVFmR3lwVGlFdjNEUnN1eWoycWtH?=
 =?utf-8?B?cmRHMmFJN1ZQUFpyVk1xSXpucjBFZStMbzZ0Nll5Q2t2cTdsTXJmbmxkQ1hu?=
 =?utf-8?B?VVZUSlFOTHRWKzdnUkEvTVJmZkV2Uk85ckxUWTRPcUl1Z3BJS2JSOEZwT05L?=
 =?utf-8?B?RXRYb1E4dVdnRDl5dnJaZnFUU1FqZndoTTRjajRpbWFvWW5kcm81d3ZPY0tQ?=
 =?utf-8?B?ZHo1WncxN1VUTkxVbkFCZ1g0Yng2d25oN293U3V2SFBjOGcxTE5PYUxsdUVM?=
 =?utf-8?B?QmF3QjM4Tm84RlNOT3VHWGgwQzJkUENCSzNaeUZvZVdMU2s3K0VYK0hMd2Ri?=
 =?utf-8?B?TnVnd3lTWkRvZSs5a1ljWllpVkY4ZE9hd2JwUThOYkkyR3grQjRydUF2THVG?=
 =?utf-8?B?WXh0Z1dzbno1c0hIZERJRHhLVm5LKzBWa3dhV05sYndVcmovT1BWTHU1U2hw?=
 =?utf-8?B?REdGaExFSjRUSTlyY3lkTHV0NHJNeDBpVW1qTFBFZHRFclhjMlZYVHh2UW5W?=
 =?utf-8?B?MjRBcUxSQzNmTjlFVThJSEo4eERVa1cvYXBWMngzNi9XTUtnY1d6clhjYndY?=
 =?utf-8?B?aG1PM004dW5MZkc4ZFpyVFhyOExzaTJ4WWFvY3JDbysxQzRocWxZRnR3KzBs?=
 =?utf-8?B?VWVrTkprVjVhMmFQQUVyTHVrMCtYdVdFUnRLZzlVaW9iWm9EZkJyK3huUzZj?=
 =?utf-8?B?TnRzV3JEaDA5TFJwVStuTXhJUmw0RkdQalIydlNYeHRFdE9LRTRDSlR6QnBW?=
 =?utf-8?B?QmhYK2lYNTJ0eVBnbHRDSytuR0lxVHZiWmxRZDFlQWRKcTBvYUJDRE14c29L?=
 =?utf-8?B?UHVORFJKRUVLOUdDa3NDNTgxQTBoZTZ2Z0Z6cGQyRDU5Z3owR1E5NWxacnlK?=
 =?utf-8?B?NkdVajFocENpZGlSeDZQcnFkR0dtSUIzS1I1YjlxSWVVVUlobGtMSTZHSXo0?=
 =?utf-8?B?YmpsUHpDZ1MyT2drMHlzekVRbGJtOE5nU3MwVWFid0hzRDVvRzZyclZqUWoz?=
 =?utf-8?B?UGdkS2RqRHBkbFVyamFkWFNWNlUvK0ZCdG9DajFVUlMxdGl4eW1zKy8rK0lD?=
 =?utf-8?B?TzlidSthMy9OaVR1TDRHeVBmV2VOOW1kSWE5UjZ0TlNOVTFabldOZ1pnOVRh?=
 =?utf-8?B?bHhUdG1VNDcyb0JwUlc3WjJncEl5WjdDM29FWGd3Y2JrcmRYcDhPL24xTnZ4?=
 =?utf-8?B?NTFBRzZtMitlckhrYmlZRExxS3JmN21YMnhHalRxVDVTTnNzK3VWaWQrSzk3?=
 =?utf-8?B?bElRWFBVQm5leCswaVU3b3VkeEpWR2haejR4VDY5RWh2WlVhQWJidz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b4f3ffe1-252e-4036-48f6-08df54956af2
X-MS-Exchange-CrossTenant-AuthSource: PH0PR12MB999112.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:08:03.2953
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q0OnjI6hdsK10wL3DuDBNIx5egAa6zrjMY0BX1OI45CMD5pkuf9RiJJQkbYFgBo3UQlqms2Nz+Bbhn1wSTTKAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPF5C5D42165
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build on the existing compressed inode changes added here:
https://lore.kernel.org/all/20260916074101.66357-4-xiang@kernel.org/

Extract a shared extent loader and use it in FULLDATA mode to copy
compressed data directly into the destination image. Rebuild extent
mappings with the new block addresses.

Changes in v2:
- Rebased onto dev and addressed device mapping changes.

Signed-off-by: Lucas Karpinski <lkarpinski@nvidia.com>
---
Lucas Karpinski (2):
      erofs-utils: rebuild: extract compressed extent loading
      erofs-utils: rebuild: copy compressed file data in full-data mode

 lib/compress.c         | 208 ++++++++++++++++++++++++++++++++++++++++---------
 lib/liberofs_rebuild.h |   5 ++
 lib/rebuild.c          |  14 ++--
 man/mkfs.erofs.1       |   4 +
 4 files changed, 187 insertions(+), 44 deletions(-)
---
base-commit: 4bb0b90767f36fbc826a786214ba018bc14d35ae
change-id: 20261207-compressed_inodes-4d9809e90ce2

Best regards,
-- 
Lucas Karpinski <lkarpinski@nvidia.com>

