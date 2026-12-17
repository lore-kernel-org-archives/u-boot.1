Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8215C606B7F8
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 16:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pHqOWbL8;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=VkcVELuV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 546838223C;
	Thu, 17 Dec 2026 16:05:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5mUzf03YJjs2; Thu, 17 Dec 2026 16:05:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 177E38223F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797523510;
	b=pVuHOX8qo0Z13m00+Pe8R/tPIBDehyjd8Nj+9ujllQ+Be2QBnQ0naz6+GMdzXGZgItwY
	 nN/VPeozVh9pSk1qYQGu90bd5diJWNIM4p2M2/8FdOL352PAgk8CQWCXH7s3rSQLkVoEZ
	 1NymkFjlmJMk4xMMlAYJjkygOCsEoIgcfs3cB9wqwp45zCV5LHv1RB6VdbPJ6Z7+7NaSn
	 LEXIxbT5LFphns1z8VSBUSReynP8zzj0s6AkKgIouLxrK8/sb3VkvBvjIkpHbgCrA1WEH
	 ZofpuEWLKeskVvBcv6pK/ru3JEP3YGauFPrOmEb6X8z737JnvQs/0bAvtw6T4tFeAgw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797523510;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WP11NpP2r+83xeWJ5F3BKWB84UCjr60C9ygTY6EGuuY=;
	b=oWGzYQa4SOvQL5oow5jedHTg1Y+gTAACiunZS5jril1ztmXDFrfPVeRKUx6BctNwyGBQ
	 rP3ilTtuZdfPbrsI0yW7wvzV9UE8XRvRksVk+DPHu84JD7E15ONIyiO4AkidXQNR9ulzN
	 pYcHSi32r/1/giwDD0IOJi51rklZfL0fM+oaLkDqfuwbVvmiM05AWt7hm0WbRhiecQzKJ
	 EAcdkRjSE1dF+py7M3kL7XjGz/edw59OvDZKOIxoIHZu5iCPiUL+ZdeWf2CUAMVCx/ZMR
	 d/3XHojtrRn7fK0DMB9inlru8mdKFcxKbqni49XfkiVdCUweFGeON4ySztMqpCeyKYA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797523510;
	bh=WP11NpP2r+83xeWJ5F3BKWB84UCjr60C9ygTY6EGuuY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pHqOWbL8o2qnI7wbOMW8Ac8oeQCconWUbPro0FWcjIO+6HkeOh+aXTKzgECoOQph7
	 y02I0ViXg4cc1Zg9ODAp7HZ/DEN35rgQMGDezx2525UNVVrtAdqQoTEKk8rtEOhg/e
	 nXw+n1MAT/TO+7h8bS853Nm4QM1t9p4moukEr2996M750edfzxYyUmedDIS/wxjh5X
	 ZCITEFL+4Qclwg6I9gJBqhAJvGKudvJ1X+UDCdiRzGsJeXChYDt3VvgDN2qyiYD33q
	 xt8+ZfIQZ1b4ucuhjJ3IFIiO2SWGWJzeW2giIgvCBE2HVCL4izPM6196O/c5Wtppsz
	 vbpCEOpVuhkUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 177E38223F;
	Thu, 17 Dec 2026 16:05:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 029AED3
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:05:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6E30B40EE9
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:05:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3SA4MsSplmUf for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 16:05:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0A1A440D9E
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=VkcVELuV
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0A1A440D9E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WP11NpP2r+83xeWJ5F3BKWB84UCjr60C9ygTY6EGuuY=;
 b=VkcVELuVXeCiP8uaIglFkKH2N22Vb0RRsl5Y9G7RoZBdXuCQqDf4oEi3P+JbsuLzoWC/2JTzKe1xsDEWDCEN5P09FHWtLt6RaNwlwNbxhg/nQrP1doegIeGBzwwUg2JEUFv4gpbVD6z5kAjz5Q0kAkiigFMXiHOXA/wa0aY5/Kg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by GV2PR04MB11797.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 16:04:55 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%4]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 16:04:55 +0000
Message-ID: <69354807-3739-4abb-847b-c9c6c83dc980@cherry.de>
Date: Thu, 17 Dec 2026 17:04:54 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] CI: skip fewer tests
To: Quentin Schulz <foss+uboot@0leil.net>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Yao Zi <me@ziyao.cc>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>
References: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-ClientProxiedBy: VIVP296CA0105.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:355::19) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|GV2PR04MB11797:EE_
X-MS-PublicTrafficType: Email
client-request-id: 590bece2-6318-42e2-bb80-5a5ca9fa726b
request-id: 5136a13b-0d52-4dd2-d916-08df5c577dbe
X-MS-Office365-Filtering-Correlation-Id: 5136a13b-0d52-4dd2-d916-08df5c577dbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|261009223027099003|6133799003|3023799007|4133799003|18002099003|22082099003|261026130827099003|261026121527099003|261021121427099003|261021123027099003|261026135527099003|261026140227099003|261021133027099003|261102123227099003|261028144727099003|261021130227099003|261021135927099003|261022075727099003|261022113327099003|261022105027099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info: BtGS4Ua014veZLKCLwnzSHBDA5bkcOEIgx8aFO81ZTuzpp5XuRVyE4IpDa72FrQnIB2hM8kaWyfAe0q5zRCoUtPfXS3hACL3aCnSlW2UElU6mAF/OYVq5BbJp2bmdIww9ZLyett37cSu3Gk7Rx9xQ2pVV8Vin4PRikfwvNfg3ZX3pULP0N0D8UfdOhYSUS/j/LUXEvUTtTUs/NrkW9YI7sH4+LgMigZaM5NvzrlvlZ/iv07wbD3CXbNoz3BoQcKnm5sbIqptdO/4c9u55HGkG4LQO/Z0GeHH2Ag5l5noXguBbFYaur60FQ10sGggJZXO1yLPxMjjzGE+G8ElOpQhyFvDa8sK4Gl8zBRLKSeJm6bd1G+SSKEmJ0v0+z46yGDfyBMB9K5NZpentmVPX+/4KOeo3Ie4vadbz4wUzIFn5JKm0L9vhI+rcWBK+LMyEAbn9/5XJCsP+yLwBCldN1V197IShSyjy3N33r2EBRNtSWnuzbm+0O/hEtfLt6uKtXgyEbEV+NibEodrr6FdMlPvGLZxAo0xeiB4EKm6a72BndIeRVUlsQoRW5P1FTedhQ/CIZ8kIyAKTPtFvit3PH4ubZ+60gceGc/OFSCayTdWb5PKRe06pNfGIs/lMjcYBhUC
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(3023799007)(4133799003)(18002099003)(22082099003)(261026130827099003)(261026121527099003)(261021121427099003)(261021123027099003)(261026135527099003)(261026140227099003)(261021133027099003)(261102123227099003)(261028144727099003)(261021130227099003)(261021135927099003)(261022075727099003)(261022113327099003)(261022105027099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDZmZ2ZXVmFpYWxqWnJocHFHRVFNK0VmczQ5ZDNUeTFXZUIvU1ZJMkduY0lG?=
 =?utf-8?B?RGlKc0tFMjh3c3IvMGQ5SElibGhTcVRaNmdxOURRWVJReUFKVER6Nk41WlBr?=
 =?utf-8?B?NEhENk1iakk4S0R6N29lZTd4UzZQL1BuajBsYWNFeUh6S0I2U3ltdmtVeFN3?=
 =?utf-8?B?RkoxTU95OG1PVG8xTlZ3WEM5c2FEaHl2bHhGYXl5RFp5ZGJqQUFXK2lmb2V5?=
 =?utf-8?B?cUt5OWl5RmhWVmNZLzZEbEdPV05JZnFETnIxYmlJanRqVmNqTDd5ZFBOQkF5?=
 =?utf-8?B?TVVRYmZQVXhUM3BsWEozSUhlNUR3T0VrODBMK09lQm1NbnBvbFlsUmFTRmFG?=
 =?utf-8?B?UUprK2JqZE43YUJkMEFhWmtSN3k4NG1GTVVXQ0pZVkJldjllNXo1ZjVHK0pR?=
 =?utf-8?B?d3VLTDJoYkNSL2doUHVMTCtZbzN2Z29VSGlhWDMxek5RSFA1alJ6ZzEzNmhI?=
 =?utf-8?B?WFVCVEJIK29uVGFoTk9kYXR1VlBQS2dDSldjSDdTZWtFa0kvQkhFKzduRDBN?=
 =?utf-8?B?YVZ3aHNMclo3eUlvQ1ZGYjYrYnZxQkNpUExHVXUyUjVVNVNnd0wraHRJZjBN?=
 =?utf-8?B?RDRKNGl1d0sxc0N2WmVGZ25tZ2tmQlJPWlVCbDhiS1VtTVQ2U2FWNDhsZFJ4?=
 =?utf-8?B?SFFCUDh1RWFiRERaQVJEYmhGblVLTCtKUHROcGVCQUprVktHM0ErWWRKVTUx?=
 =?utf-8?B?aHNMRUQ1YmRONDF1bmwxMkUxT0h4aStkNk05T2ZoL0FDclhGWnJmblB0NE9k?=
 =?utf-8?B?Z0kzQzR2WkRHVUF2a3VHSE8vQ2pwZWU5S29ucnMvSEZNa3NoUUJyVzNYUjNq?=
 =?utf-8?B?bHZmamxJdXpHKzdkOTAyNG5abkI4L0JLTlMzMHdRd3VFVGU2eGRneXRsbWNV?=
 =?utf-8?B?UDVNQWtWdlpsRlczY25hRmZpWmc1eS9pRDdjeDhSTDd6YXBIWXh6RTd2Q3By?=
 =?utf-8?B?WUNYd3c3Si9nSVJmcmpCUjlnN0Zxc3d4d2ZGNDlkMldmdjkrRkRpQU03R2FS?=
 =?utf-8?B?Qkc5WEc2cVJrVlpNcGV3QkpvK0pkaXpCWmZqZHF0bUFnWWpGMjBOaHhySjhm?=
 =?utf-8?B?cWROOXc0NzFUWVNUVEUwUXE5YnpWOXFXRGVpY21UbzkzS2JMS3poYzRjYTMx?=
 =?utf-8?B?dDBweWdzZ1pXbUU4SkcyWnRUejY2dGRCUTMzdndVOWdxT3g2VzFFWUd0MXZQ?=
 =?utf-8?B?a3dWQS9KczFpalIxOHA0N3FJenZLTTVwS01CT0l6eW5jbHRrS1ZjSGU3cHdi?=
 =?utf-8?B?akcraFFWV0FadTRGSlJRS2pMVTJ3KzRPVmNNQkEzZlFkZDk1bEpJVnhuNWoy?=
 =?utf-8?B?TmIxaE81emhmbXNqdERxTFVNdW56REFNN3AxVDd4eVVTcVY1REg0M0pFMXVu?=
 =?utf-8?B?VUpTMiswQjV2SXM4TGRlb3FRdmZmRjVobVFTd0lJT1dqU1NmeTZZZGJ4dEN5?=
 =?utf-8?B?d3g0VVdHTld4Qkg5OTcxUFQ5N2gxak82eWpqRlNkT2ZFRC9zOEJMZnN1OGJ5?=
 =?utf-8?B?RXVnOEtHSlREdVdYYXFYYjdtcHlhUFAydWZuNHIvV0lmY01nM1J5dW9TRWJW?=
 =?utf-8?B?b2NpNVBOcEVhdG12TUhJaHNDK3RnWUUyMC9ucE1NK3FSd050aW9mcGdIbDF6?=
 =?utf-8?B?MkZFY2FBcVVhd0U0SzU1dmxtR1M2K1pkY2xleVlrU0I2UzQybWJsKy9rWVpw?=
 =?utf-8?B?a245MFVxNHYvTk10b09Na0d0dlhyS1B6Yk5kQkFNS3JIY3BRdUpEWXBWaHpk?=
 =?utf-8?B?VlJiblVYQVpTdmREQXhGTUI4UmI2aHpaUFN2Y0NwQytabXNNaTVNTWhpMGQ2?=
 =?utf-8?B?bnZ4MkdoVGpyNDdxZVlULzFyZTdYd0xiNUdpV0F1WEZLUzZVVy94enI0czlS?=
 =?utf-8?B?Z05NWlNaMjdnY2ZxUkdoN3V4NDZNMkk2a0lHVHBPemJmL0t6MG9GMVRqZ3A3?=
 =?utf-8?B?MjY2Q3NVcFpFWGFlbTZzaldBVzdZN1pxdWQzWWU3a1lVK1c1RmNzZlh5cUhF?=
 =?utf-8?B?eUU1bGVKTFdPQjZtckMzdHNLamJ1NUZFNmQ5Um9xaUNlVFV3akNBMUhHSTBI?=
 =?utf-8?B?ZzByVk1lbzZsN2NRaW9mSFBVTkhFOW9YdzdSeDJIbTB2d0JxdDI4UkdEbk5k?=
 =?utf-8?B?VFRPL1ZQMkxOVjA0Z1RubjNGU1RjYUU0TXA4bG5MS2xHVXArclZPR3h4Kzla?=
 =?utf-8?B?UXFobWdNajlVb25tL0ZVdkxmYlF6VDM3QU8yZitPT1RQQzFzZk9uTXJONllO?=
 =?utf-8?B?MG5VSmpCMzA3T0xtWXVGYUNNVko0SnY1cm9kQXRKVzJEaldoZ1lpYlBjVG5V?=
 =?utf-8?B?bGVtUkF6elcxRGdZNTFEMG5DRHYrV3NiN3l1WjZpMG5qZGY2Zkc3UT09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: 5136a13b-0d52-4dd2-d916-08df5c577dbe
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:04:55.3369 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: C4oFAnPEExaQ0rRXHcUl3XWnFpRj12tsX7j6VaCBEn98PLOJg5oAGaLkhBVAHV9W0QImdn0+0kmN8bSZil9n2RTz/CIAPid6px1qiQHofE8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB11797
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-22.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 8:12 PM, Quentin Schulz wrote:
> Our CI skips a lot of tests, this adds some back that are easy.
> 
> It's mostly due to missing packages in the container image. Of course,
> the changes made in this series only apply once we have a new container
> image published to DockerHub and we update .gitlab-ci.yml to make use of
> it.
> 
> There are other tests that are skipped and I have not investigated.
> 
> test/py/tests/test_upl.py::test_upl_handoff is skipped, because it is
> specific to sandbox_vpl board, but the job has an allow-list which
> doesn't contain it. Unfortunately, adding it doesn't work, as I get:
>   _______________________________ test_upl_handoff _______________________________
>   test/py/tests/test_upl.py:29: in test_upl_handoff
>       ubman.restart_uboot_with_flags(flags, use_dtb=False)
>   test/py/console_sandbox.py:80: in restart_uboot_with_flags
>       return self.restart_uboot(expect_reset)
>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   test/py/console_base.py:558: in restart_uboot
>       self.ensure_spawned(expect_reset)
>   test/py/console_base.py:522: in ensure_spawned
>       self.wait_for_boot_prompt(loop_num = loop_num)
>   test/py/console_base.py:222: in wait_for_boot_prompt
>       raise BootFail('Bad pattern found on SPL console: ' +
>   E   spawn.BootFail: Bad pattern found on SPL console: error_please_reset
>   ----------------------------- Captured stdout call -----------------------------
>   /tpl/u-boot-tpl
>   Failed to read RAM buffer '/tmp/sandbox_vpl/ram.bin': -1
>   U-Boot TPL 2027.01-rc3-g53296b816e64 (Dec 04 2026 - 18:02:42 +0000)
>   TPL: Unsupported Boot Device!
>   Trying to boot from upl
>   Error: -524
>   TPL: Unsupported Boot Device!
>   TPL: failed to boot from all boot devices
>   ### ERROR ### Please RESET the board ###
>   ------------ generated xml file: /tmp/test-sandbox_vpl/results.xml -------------
> 
> test_sqfs_load in test/py/tests/test_fs/test_squashfs/test_sqfs_load.py
> and test_sqfs_ls in test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py
> depend on mksquashfs, which should be rather easy to mitigate by adding
> squashfs-tools to the container image. However, the test_sqfs_ls.py is
> extremely flaky, failing more often than not. When it does, this is what
> I get:
> _________________________________ test_sqfs_ls _________________________________
> test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:140: in test_sqfs_ls
>      sqfs_run_all_ls_tests(ubman)
> test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:100: in sqfs_run_all_ls_tests
>      sqfs_ls_at_symlink(ubman)
> test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:70: in sqfs_ls_at_symlink
>      assert output == output_subdir
> E   AssertionError: assert '** Cannot find directory. **' == '      100   ...(s), 0 dir(s)'
> E
> E     + ** Cannot find directory. **
> E     -       100   subdir-file
> E     -
> E     -
> E     -
> E     - 1 file(s), 0 dir(s)
> During handling of the above exception, another exception occurred:
> test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:144: in test_sqfs_ls
>      raise AssertionError
> E   AssertionError
> ----------------------------- Captured stdout call -----------------------------
> /u-boot
> pinctrl_select_state_full() sandbox_serial serial: pinctrl_select_state_full: uclass_get_device_by_phandle_id: err=-19
> U-Boot 2027.01-rc3-g53296b816e64 (Dec 04 2026 - 17:53:54 +0000)
> Reset Status: WARM Reset Status: COLD
> Model: sandbox
> DRAM:  256 MiB
> Core:  319 devices, 110 uclasses, devicetree: board, universal payload active
> WDT:   Not starting wdt-gpio-toggle
> WDT:   Not starting wdt-gpio-level
> WDT:   Not starting wdt@0
> NAND:  4104 MiB
> MMC:   Can't map file 'mmc1.img': Invalid argument
>     sandbox_mmc_probe() mmc1: Unable to map file 'mmc1.img'
> Can't map file 'mmc1.img': Invalid argument
>     sandbox_mmc_probe() mmc1: Unable to map file 'mmc1.img'
>             mmc_probe() mmc1 - probe failed: -1
> mmc2: 2 (SD)Can't map file 'mmc1.img': Invalid argument
>     sandbox_mmc_probe() mmc1: Unable to map file 'mmc1.img'
> , mmc0: 0 (SD)
> Loading Environment from nowhere... OK
> In:    serial,cros-ec-keyb,usbkbd
> Out:   serial,vidconsole
> Err:   serial,vidconsole
> Model: sandbox
> Net:   eth0: eth@10002000, eth5: eth@10003000, eth3: sbe5, eth6: eth@10004000, eth8: phy-test-eth, eth4: dsa-test-eth, eth2: lan0, eth7: lan1
> Hit any key to stop autoboot: 0
> => =>  host bind 0 /tmp/sandbox/default
> => => sqfsls host 0
>              empty-dir/
>       1000   f1000
>       4096   f4096
>       5096   f5096
>              subdir/
>      <SYM>   sym
> Inode not found.
> 4 file(s), 2 dir(s)
> => => sqfsls host 0 /
>              empty-dir/
>       1000   f1000
>       4096   f4096
>       5096   f5096
>              subdir/
>      <SYM>   sym
> Inode not found.
> 4 file(s), 2 dir(s)
> => => sqfsls host 0
>              empty-dir/
>       1000   f1000
>       4096   f4096
>       5096   f5096
>              subdir/
>      <SYM>   sym
> Inode not found.
> 4 file(s), 2 dir(s)
> => => sqfsls host 0 empty-dir
> Empty directory.
> => => sqfsls host 0 subdir
>        100   subdir-file
> 1 file(s), 0 dir(s)
> => => sqfsls host 0 sym
> ** Cannot find directory. **
> => => sqfsls host 0 subdir
>        100   subdir-file
> 1 file(s), 0 dir(s)
> =>
> -------------- generated xml file: /tmp/test-sandbox/results.xml ---------------
> 
> Then we have a bunch of tests skipped because we don't have a board with
> the necessary Kconfig symbol enabled:
> 
> == missing non-sandbox config with CMD_AVB and CMD_MMC
> test/py/tests/test_android/test_avb.py::test_avb_mmc_read SKIPPED
> test/py/tests/test_android/test_avb.py::test_avb_mmc_uuid SKIPPED
> 
> == missing defconfig with CONFIG_QFW_SMBIOS
> test/py/tests/test_smbios.py::test_cmd_smbios_qemu SKIPPED
> 
> == missing defconfig with CMD_USB_MASS_STORAGE
> test/py/tests/test_ums.py::test_ums[NOTSET-NOTSET] SKIPPED
> 

I think this is rather because we don't have a build with a board 
configured with env__usb_dev_port specified. The message I get now for 
boards in sage lab is:

SKIPPED [1] test/py/tests/test_ums.py:76: got empty parameter set for 
(env__usb_dev_port)

> == missing defconfig with CONFIG_CMD_ZYNQMP
> test/py/tests/test_zynqmp_rpu.py::test_zynqmp_rpu_app_load_lockstep SKIPPED
> test/py/tests/test_zynqmp_rpu.py::test_zynqmp_rpu_app_load_negative SKIPPED
> test/py/tests/test_zynqmp_rpu.py::test_zynqmp_rpu_app_load_split SKIPPED
> test/py/tests/test_zynqmp_secure.py::test_zynqmp_secure_boot_image SKIPPED
> test/py/tests/test_zynqmp_secure.py::test_zynqmp_secure_boot_img_kup SKIPPED
> 
> == missing defconfig with CMD_LOG enabled
> test/py/tests/test_log.py::test_log_format SKIPPED
> 

This is tested by "BeagleBone Black" job. I get a pass once I run this job.

> Then some others likely due to no board having a proper config set (this
> is something related to the test environment for boards, haven't looked
> into it yet, this likely involves u-boot-test-hooks or something):
> 
> == missing env__bootstage_cmd_file
> test/py/tests/test_bootstage.py::test_bootstage_stash_and_unstash SKIPPED
> 

I think the RPi 4 have a config in u-boot-test-hooks with 
env__bootstage_cmd_file, but the test is still skipped because it 
doesn't enable CONFIG_BOOTSTAGE_STASH. I guess we could add that to the 
board and see where this leads us.

> == empty env__usb_dev_port parameter (and likely missing dfu-util)
> test/py/tests/test_dfu.py::test_dfu[NOTSET-NOTSET] SKIPPED
> 

There are some boards from swarren with env__usb_dev_ports (note the 
trailing s) but I don't think they are used anyway?

> == board "None" not... => I'm suspecting we're missing a role in the config for qemu-x86_64
> test/py/tests/test_distro.py::test_distro SKIPPED
> 
> == suspecting missing env__efi_helloworld_net_http_test_skip
> test/py/tests/test_efi_loader.py::test_efi_helloworld_net_http SKIPPED
> 

I think rpi_arm64 should run this test, but somehow I don't see it in 
the list in the output (it's also not listed as skipped!!!!). c.f. 
https://git.u-boot-project.org/u-boot/custodians/u-boot-rockchip/-/jobs/179351

> test/py/tests/test_event_dump.py::test_event_dump SKIPPED
> 

Only accessible on sandbox, explicitly disabled in .gitlab-ci.yml since 
commit 9420160a0d14 ("CI: Move to Ubuntu 24.04 'Noble' as the base").

> == missing env__fpga_under_test
> test/py/tests/test_fpga.py::test_fpga_info_fail SKIPPED
> test/py/tests/test_fpga.py::test_fpga_info_list SKIPPED
> test/py/tests/test_fpga.py::test_fpga_info SKIPPED
> test/py/tests/test_fpga.py::test_fpga_info_variable SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadbp SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadb SKIPPED
> test/py/tests/test_fpga.py::test_fpga_load_fail SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadfs_fail SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadfs SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadmk_fail SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadmk_fit_external SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadmk_fit SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadmk_fit_variable_fpgadata SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadmk_fit_variable_fpga SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadmk_fit_variable SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_gz SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadmk_legacy SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_variable_fpgadata SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_variable_fpga SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_variable SKIPPED
> test/py/tests/test_fpga.py::test_fpga_loadp SKIPPED
> test/py/tests/test_fpga.py::test_fpga_load SKIPPED
> 
> == missing env__net_dhcp_server
> test/py/tests/test_fpga.py::test_fpga_secure_bit_auth SKIPPED
> test/py/tests/test_fpga.py::test_fpga_secure_bit_img_auth_kup SKIPPED

We have a lot of boards with env__net_dhcp_server set, but I'm guessing 
none of a defconfig with cmd_fpga enabled (and even if we did, I assume 
we would need an actual fpga for those boards?).

> 
> == missing env__gpio_dev_config
> test/py/tests/test_gpio.py::test_gpio_clear_generic SKIPPED
> test/py/tests/test_gpio.py::test_gpio_input_generic SKIPPED
> test/py/tests/test_gpio.py::test_gpio_pins_generic SKIPPED
> test/py/tests/test_gpio.py::test_gpio_pins_input_output_generic SKIPPED
> test/py/tests/test_gpio.py::test_gpio_set_generic SKIPPED
> test/py/tests/test_gpio.py::test_gpio_status_all_generic SKIPPED
> test/py/tests/test_gpio.py::test_gpio_toggle_generic SKIPPED
> 

No board with env__gpio_dev_config in u-boot-test-hooks. There's a 
global env__gpio_dev_config variable in test/py/tests/test_gpio.py but 
I'm guessing it's not used.

> == missing env__i2c_device_test
> test/py/tests/test_i2c.py::test_i2c_bus SKIPPED
> test/py/tests/test_i2c.py::test_i2c_dev SKIPPED
> test/py/tests/test_i2c.py::test_i2c_probe_all_buses SKIPPED
> test/py/tests/test_i2c.py::test_i2c_probe SKIPPED
> 

Ditto.

> == missing env__i2c_eeprom_device_test
> test/py/tests/test_i2c.py::test_i2c_eeprom SKIPPED
> 

Ditto.

> == Setup failed for filesystem: fat12
> test/py/tests/test_fs/test_fs_fat.py::TestFsFat::test_fs_fat1[fat12] SKIPPED
> == missing env__mdio_util_test
> test/py/tests/test_mdio.py::test_mdio_list SKIPPED
> test/py/tests/test_mdio.py::test_mdio_read SKIPPED
> test/py/tests/test_mdio.py::test_mdio_write SKIPPED
> 

Ditto.

> == missing env__memtest
> test/py/tests/test_memtest.py::test_memtest_ddr SKIPPED
> test/py/tests/test_memtest.py::test_memtest_negative SKIPPED
> 

Ditto.

> == missing env__mii_device_test
> test/py/tests/test_mii.py::test_mii_dump SKIPPED
> test/py/tests/test_mii.py::test_mii_list SKIPPED
> test/py/tests/test_mii.py::test_mii_read SKIPPED
> test/py/tests/test_mii.py::test_mii_set_device SKIPPED
> 

Ditto.

> == missing env__mmc_device_test_skip
> test/py/tests/test_mmc.py::test_mmc_list SKIPPED
> test/py/tests/test_mmc.py::test_mmc_dev SKIPPED
> test/py/tests/test_mmc.py::test_mmc_ext2load SKIPPED
> test/py/tests/test_mmc.py::test_mmc_ext2ls SKIPPED
> test/py/tests/test_mmc.py::test_mmc_ext4load_ext4write SKIPPED
> test/py/tests/test_mmc.py::test_mmc_ext4ls SKIPPED
> test/py/tests/test_mmc.py::test_mmc_fatload_fatwrite SKIPPED
> test/py/tests/test_mmc.py::test_mmc_fatls_fatinfo SKIPPED
> test/py/tests/test_mmc.py::test_mmc_fat_read_write_files SKIPPED
> test/py/tests/test_mmc.py::test_mmc_info SKIPPED
> test/py/tests/test_mmc.py::test_mmcinfo SKIPPED
> test/py/tests/test_mmc.py::test_mmc_load SKIPPED
> test/py/tests/test_mmc.py::test_mmc_ls SKIPPED
> test/py/tests/test_mmc.py::test_mmc_part SKIPPED
> test/py/tests/test_mmc.py::test_mmc_rescan SKIPPED
> test/py/tests/test_mmc.py::test_mmc_save SKIPPED
> 

Ditto.

> == missing env__mmc_dev_config/env__mmc_rd_config/ keys (is_emmc/devid)
> test/py/tests/test_mmc_rd.py::test_mmc_dev[NOTSET] SKIPPED
> test/py/tests/test_mmc_rd.py::test_mmc_info[NOTSET] SKIPPED
> test/py/tests/test_mmc_rd.py::test_mmc_rd[NOTSET] SKIPPED
> test/py/tests/test_mmc_rd.py::test_mmc_rescan[NOTSET] SKIPPED
> 

Ditto (though env__mmc_dev_configs/env__mmc_rd_configs with an s).

> == missing env__mmc_wr_config keys (is_emmc/devid)
> test/py/tests/test_mmc_wr.py::test_mmc_wr[NOTSET] SKIPPED
> 

Ditto (though env__mmc_wr_configs with an s).

> == missing env__nand_device_test
> test/py/tests/test_nand.py::test_nand_erase_all SKIPPED
> test/py/tests/test_nand.py::test_nand_erase_block SKIPPED
> test/py/tests/test_nand.py::test_nand_read_twice SKIPPED
> test/py/tests/test_nand.py::test_nand_write_twice SKIPPED
> 

Ditto.

> == missing env__pxe_boot_test_skip
> test/py/tests/test_net_boot.py::test_net_pxe_boot_config_invalid SKIPPED
> test/py/tests/test_net_boot.py::test_net_pxe_boot_config SKIPPED
> test/py/tests/test_net_boot.py::test_net_pxe_boot SKIPPED
> 

Covered at least by SolidRun Hummingboard 2 (lwIP).

> == missing env__tftp_boot_test_skip
> test/py/tests/test_net_boot.py::test_net_tftpboot_boot SKIPPED
> 

Covered at least by Pine64+.

> == missing env__net_dhcp6_server
> test/py/tests/test_net.py::test_net_dhcp6 SKIPPED
> 

No board with env__net_dhcp6_server set (there's a default variable 
provided, doesn't seem to be used? In any case, no tested defconfig 
enables CMD_DHCP6, so the test would be skipped anyway.

> == missing env__net_dhcp_server
> test/py/tests/test_net.py::test_net_dhcp_abort SKIPPED
> 

If we had env__dhcp_abort_test_skip set to False for some boards (e.g. 
RPi) in u-boot-test-hooks, then it'd be tested.

> == missing env__router_on_net
> test/py/tests/test_net.py::test_net_network_discovery SKIPPED
> 

Only sandbox defconfig has IPV6_ROUTER_DISCOVERY enabled, and we would 
need env__router_on_net to be configrued in u-boot-test-hooks for this 
to work.

> == missing env__net_static_env_vars
> test/py/tests/test_net.py::test_net_nfs SKIPPED
> test/py/tests/test_net.py::test_net_pxe_get SKIPPED
> test/py/tests/test_net.py::test_net_setup_static SKIPPED

The above are only runnable if env__net_static_env_vars and 
env__net_nfs_readable_file are configured, they are for 
py/OLI01/u_boot_boardenv_mx6qsabrelite_na.py but not sure we are testing 
that.

> test/py/tests/test_net.py::test_net_tftpput SKIPPED

In addition to the above, also needs CMD_TFTPBOOT CMD_CRC32 CMD_TFTPPUT 
enabled, which isn't done for any of the boards (except sandbox) we test 
as far as I could tell.

> test/py/tests/test_net.py::test_net_tftpsrv SKIPPED
> 

Ditto, but with CMD_TFTPSRV.

> == missing env__reset_test
> test/py/tests/test_reset.py::test_reset SKIPPED
> test/py/tests/test_reset.py::test_reset_w SKIPPED
> 
> == missing sandbox defconfig with CONFIG_SANDBOX_CRASH_RESET
> test/py/tests/test_sandbox_exit.py::test_exception_reset SKIPPED
> 
> == missing env__saveenv_test
> test/py/tests/test_saveenv.py::test_saveenv SKIPPED
> 
> == missing env__scsi_device_test
> test/py/tests/test_scsi.py::test_scsi_dev SKIPPED
> test/py/tests/test_scsi.py::test_scsi_info SKIPPED
> test/py/tests/test_scsi.py::test_scsi_part SKIPPED
> test/py/tests/test_scsi.py::test_scsi_scan SKIPPED
> 
> == got empty paramater (env__sf_config?)
> test/py/tests/test_sf.py::test_sf_erase[NOTSET] SKIPPED
> test/py/tests/test_sf.py::test_sf_read[NOTSET] SKIPPED
> test/py/tests/test_sf.py::test_sf_read_twice[NOTSET] SKIPPED
> test/py/tests/test_sf.py::test_sf_update[NOTSET] SKIPPED
> 
> == missing env__spi_device_test
> test/py/tests/test_spi.py::test_spi_erase_all SKIPPED
> test/py/tests/test_spi.py::test_spi_erase_block SKIPPED
> test/py/tests/test_spi.py::test_spi_lock_unlock SKIPPED
> test/py/tests/test_spi.py::test_spi_negative SKIPPED
> test/py/tests/test_spi.py::test_spi_read_twice SKIPPED
> test/py/tests/test_spi.py::test_spi_write_continues SKIPPED
> test/py/tests/test_spi.py::test_spi_write_twice SKIPPED


> test/py/tests/test_spl.py::test_spl[NOTSET] SKIPPED
> 

This one is likely due to missing ut_spl_subtest argument, my eyes got 
tricked by i/l looking similar.

> == missing env__usb_device_test_skip
> test/py/tests/test_usb.py::test_usb_dev SKIPPED
> test/py/tests/test_usb.py::test_usb_ext2load SKIPPED
> test/py/tests/test_usb.py::test_usb_ext2ls SKIPPED
> test/py/tests/test_usb.py::test_usb_ext4load_ext4write SKIPPED
> test/py/tests/test_usb.py::test_usb_ext4ls SKIPPED
> test/py/tests/test_usb.py::test_usb_fatload_fatwrite SKIPPED
> test/py/tests/test_usb.py::test_usb_fatls_fatinfo SKIPPED
> test/py/tests/test_usb.py::test_usb_info SKIPPED
> test/py/tests/test_usb.py::test_usb_load SKIPPED
> test/py/tests/test_usb.py::test_usb_ls SKIPPED
> test/py/tests/test_usb.py::test_usb_part SKIPPED
> test/py/tests/test_usb.py::test_usb_reset SKIPPED
> test/py/tests/test_usb.py::test_usb_save SKIPPED
> test/py/tests/test_usb.py::test_usb_start SKIPPED
> test/py/tests/test_usb.py::test_usb_stop SKIPPED
> test/py/tests/test_usb.py::test_usb_storage SKIPPED
> test/py/tests/test_usb.py::test_usb_tree SKIPPED
> > == got empty parameter
> test/py/tests/test_vpl.py::test_vpl[NOTSET] SKIPPED
> 
> == missing env__zynq_aes_readable_file
> test/py/tests/test_zynq_secure.py::test_zynq_aes_bitstream SKIPPED
> test/py/tests/test_zynq_secure.py::test_zynq_aes_image SKIPPED
> test/py/tests/test_zynq_secure.py::test_zynq_aes_partial_bitstream SKIPPED
> test/py/tests/test_zynq_secure.py::test_zynq_rsa_image_invalid SKIPPED
> test/py/tests/test_zynq_secure.py::test_zynq_rsa_image SKIPPED
> 
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
> ---
> Quentin Schulz (4):
>        CI: Dockerfile: add opensc for pkcs11-tool binary
>        CI: Dockerfile: add zstd
>        CI: Dockerfile: add cryptsetup-bin for veritysetup binary
>        Gitlab CI: add test_kconfig_spl to the test allow-list for sandbox_spl
> 
>   .gitlab-ci.yml          | 2 +-
>   tools/docker/Dockerfile | 5 ++++-
>   2 files changed, 5 insertions(+), 2 deletions(-)
> ---
> base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
> base-tree: https://git.u-boot-project.org/u-boot/u-boot.git main
> change-id: 20261204-ci-skip-fewer-tests-cbc87b34a56b
> 
> Best regards,
> --
> Quentin Schulz <quentin.schulz@cherry.de>

