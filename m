Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9BC606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 16:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QfmERJC+;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=Lg6WkDhQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 011E78227A;
	Thu, 17 Dec 2026 16:10:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5ljQ9ikf9MR1; Thu, 17 Dec 2026 16:10:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 43FEC821A9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797523831;
	b=DvNxRolXIWwWuZbkchB/NyQ4aenR/HCG6mXSRGTeE5eV5cgTxJ0hrisuUif4ZvqQroHr
	 P0m0dric1Y6H7fLx9svTm+SGd+98SY4eWyxYnU427mJFnUw2Pdj2Nxudqd5rno/fp2b0a
	 oqveCN43Bs9VRmn+2W4J864PEAtBb3bN7NmC4ApWG0wtpFP6OV+3HneKadbBfRfFIIgzA
	 hedEZqag2SdKcUDrd/pYTrhs5iUTHMeEUspM77fOVP3PD6t4oMjKvzVPm4sSOVtmBv46s
	 2MNQ906La1rYpx7+qnodCcOYILjC0ArAgjFFMiMwjurP+0fSTDOuiOOdxFMfN/LWLog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797523831;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 From:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=ggJrNnF9Vs8faYPkvojtw8Blh+mrnZDkE8bJdpXdy9I=;
	b=pDhao8rC/n0OhdOKynp1ZrBaiarhdYxGHKcRjM1OBMmxGKkdE7w3c1kvGrbJXnh9e0HJ
	 8SLH8OR2g4gJUTdC7DF+J8ywx+A/4HZkWim9Jg8Qu2o8YRAcjXYFw4ePSlt91Kni6FJqO
	 aRXEJW4yeR4SziAegOs5WgzRWSLfxXaS3sCiai3YORB+/QZa+/RJkdSwb/QUjjyZacMj8
	 a4G9R9LNzEwaUIJ3z9SU8iJ+64T3rn2fBo/JLXOASxh7Pt4LC0IhfRpOnLqETo1gD1tqL
	 urIWmvkhyjCrVjn/gMEMwKv3fbrFJDnzLFmB72e9Lhc7kZa0/tLhazHiEjyUIOwjRGw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797523831;
	bh=ggJrNnF9Vs8faYPkvojtw8Blh+mrnZDkE8bJdpXdy9I=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QfmERJC+TEaJS4u/AJfHx1yfnIw/q3v1FyCM0aBGm38suedJ9hpevdswUkFQWfObp
	 hHMHShQnzaAOeZL5QbuUUT6wSnLOGxOxX9oiQzmCeQMY3yjqtn2h65rcYEj7yfiXU/
	 4wm/x15fP8Wi6+RxdB0WGc11td460vcnTRgShDcIAnDTvbnKhFGxTFLrzaz7Y1Plho
	 Hg8ZHB0yQxNfNUXR2E9CWwewoj8SIKLKK8k1/9vkCp2VIzn4XcAS+6QVUWY8993cUN
	 iFwYX2+QAKjmnRojqOMOBAqAPHua1Uhn/K4AQa+pp1OLv5Ua/QQ4d41QTPCOHBwoHz
	 Gj6LIGXXQheLA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 43FEC821A9;
	Thu, 17 Dec 2026 16:10:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 727DCD7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:10:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 63DF34020B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:10:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hxF9N-68IXke for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 16:10:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1ADEB40149
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c201::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c201::1;
 helo=am0pr83cu005.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=Lg6WkDhQ
Received: from AM0PR83CU005.outbound.protection.outlook.com
 (mail-westeuropeazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c201::1])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1ADEB40149
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 16:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ggJrNnF9Vs8faYPkvojtw8Blh+mrnZDkE8bJdpXdy9I=;
 b=Lg6WkDhQ9kLihCcLewo2sFoJ49I/aK8w3CJQvNQWdBdNUM9CD77x2uSZ4tqDSL0jF6MJEMcNwsuIp0GNigUC1HDHdJsYzHva/2jJ4+kMMpee5sUcX7eHwNs8Xk2xPkaN6z++Ck4fswnJZw6ykvHSdAXKWrkLyZq2+T0cxMWA0kI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by GV4PR04MB512879.eurprd04.prod.outlook.com with HTTP via P2P;
 Thu, 17 Dec 2026 16:10:21 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%4]) with mapi id 15.21.0731.009; Thu, 17 Dec 2026
 16:10:20 +0000
Message-ID: <109c2efd-b910-4611-b74e-d7df28b35e8a@cherry.de>
Date: Thu, 17 Dec 2026 17:10:19 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] CI: skip fewer tests
From: Quentin Schulz <quentin.schulz@cherry.de>
To: Quentin Schulz <foss+uboot@0leil.net>, u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Yao Zi <me@ziyao.cc>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>
References: <20261204-ci-skip-fewer-tests-v1-0-73888fc35b8d@cherry.de>
 <69354807-3739-4abb-847b-c9c6c83dc980@cherry.de>
Content-Language: en-US
In-Reply-To: <69354807-3739-4abb-847b-c9c6c83dc980@cherry.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIVP296CA0109.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:355::12) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|GV4PR04MB512879:EE_
X-MS-PublicTrafficType: Email
client-request-id: 72e9a8e8-3033-4e3b-8032-a6b0127f65c4
request-id: d3ad95f2-e1c3-42a0-804d-08df5c583fd0
X-MS-Office365-Filtering-Correlation-Id: d3ad95f2-e1c3-42a0-804d-08df5c583fd0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|56012099006|261009223027099003|6133799003|3023799007|4133799003|18002099003|22082099003|261022105027099003|261022075727099003|261102123227099003|261026121527099003|261026140227099003|261021130227099003|261022113327099003|261028144727099003|261021121427099003|261021133027099003|261021135927099003|261021123027099003|261026135527099003|261022115727099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info: UvirPRT1Pj2WnyiQIeZjKfxUdt74S2bJameyJKci2S3RN/SFJOq7HY8h3GC7Zbh9m00FRIOCDR4pFh/Bv1dli0cWCdhCVEBt0nYT9tRe/NrEcXwfAVpQq0TaLf9506IGOTYM9KZmR8U8LqB3n5TS+RyazB8o6hf8Aiz277FVrmXHqgOlYp94KcavVpgzYwdiAG/S7aiYzGPAXhA2Q7e1YJMfyRwJHKLK5+sFsbR5qd9l5hHWWQNvbK+5pobIa3eFtHK1U7AqDC/+laXkaSoMRemGScMow7kLSIdooIm4r3QwT41Wiwga3Gs9VDUCYUDmE3LXi892Wr+lf/TGN7Z5o7YEaUX+oanERyW9MB8JjQbxHlUaru+JqrtmmurcWR7UUJi1tWECcVQGJmWLIsJ0O2MD9v2pIcytSiffQeudOuQYy8ojsMh8Hf3qmQ1v3StGC5wjDs+ZsutIL7+xTqs35OW/p9a8gsjZuN+E3vz81cwXYWcBB/m06UmT94Q1dZWJ7xdBgfpVKy12CiyMXey+93a0G7TWDlCtMMnF77AvgZCdVbdrDU5Ewiunhs/Y9LF66R1ZEQGyfrm3Ng7nP1EQ5HGgG9hhTzsepDsB5imXiHE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(3023799007)(4133799003)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021130227099003)(261022113327099003)(261028144727099003)(261021121427099003)(261021133027099003)(261021135927099003)(261021123027099003)(261026135527099003)(261022115727099003)(261026130827099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V3ZqN1dpRzlMOUtYeFBWRlFNQ0VuSUpSa2tzY3NvZnlCM1FKakZHRkhHUU5S?=
 =?utf-8?B?cEQ4NHJHamw3Z2NwMDEvc1RSODNwK1dTMmVsaEhQVkVybGl0bU5KVXBSdVBl?=
 =?utf-8?B?N1lENkcyc21NU0pCa0FyM280b3JjQW9EYVVnRjN6OVZyenltSy9oOWV1c0dN?=
 =?utf-8?B?QnJUc3BGRFVHMGt0MDVGK0JVazRyOU9hdEJFNG53MjhOOWVQQkQ2NFN3WmJ5?=
 =?utf-8?B?TDAvWXFZTE9yZy93V29uRE1PaXl6RW00SHMySDZvYStmY1hJd2RGalEwSE5E?=
 =?utf-8?B?cXJjS1ZIWUlSVUVtNjc5cVN1RCtaWEExc0YxOUp4SE0xeE95dmZ5R2FEYi9I?=
 =?utf-8?B?aEs5b1V2RFZCQjhUeC9VSUZ0VDZrN3Q2Wnl1ZnhCK3RFcHkyK3d2MDFmR2Jw?=
 =?utf-8?B?N2M0UFlzREZoZUV2VjhwRHVqUUt1Y0d3RzQwMEdaaFNRS29Md2FhREZVUWdo?=
 =?utf-8?B?ekhtYm5YenhiZ2lqOHpHSnFxOG1rQmN0cERSVUdBNlZ0QU00dloydlZqMWhC?=
 =?utf-8?B?WlVYd1JYYWhtd2xqK2lMaUlnSEV6bzQ1cWVSTDRoZHZpWG02Y3d3Mk9Pdjky?=
 =?utf-8?B?aXJ1SFRCeUttUG12cnBoUWhGOWFZZGhkVEphdjZzQkxIeC9pRDdJdFJwb0FE?=
 =?utf-8?B?U0pZODZRUVhvMUFYRVFJc1Y2L2NEY3AyVCtOVGZINlZlUUNiNWVtUUVheUkv?=
 =?utf-8?B?SGowVlRFTDVYbFdnbWNxMTdrV0pKcks5RXRUeVhkRjhRVU41VjRnU3RETTJu?=
 =?utf-8?B?MVFtYUVtNWRRVHVScTRrVnk1TjU4dFhjU3pFREErNDQzWEFmSmphK2VIaktL?=
 =?utf-8?B?Ynp5WGJmZkZiWWpGL2dZR1JHRXk1NWFoOVo1eTRDWVlocW1GL2lhREJKb1E2?=
 =?utf-8?B?c2h3MlFEUGFjSk5EaVl2aEJyc0d4cnpIZWJHSmVYNGV5Zi8zQnRpd0tuUGJR?=
 =?utf-8?B?bTV3QUxzc2JzUzdPa2pxMEIvcVYrVHBqNWxrWCtoSzhBQmduWUhVbmI4Uklo?=
 =?utf-8?B?MHJocVNmcmNsbndRQmRhczIzSUt1SnB5ekh2SkxrSS9vdVdDMngrd1diWFBl?=
 =?utf-8?B?eThUdW5WM3JqVUExcXhsdFFseFFtOGNBeThyRDlsUk96aE4ySWFQYVFiRXRK?=
 =?utf-8?B?L2c3ZDg3UVJRdEVjUXJoclczSUJxRmM5SVhMTTNkcElydG5LQzBUbUNXelE1?=
 =?utf-8?B?ME05MVZsbVhNREppekFlMW8xV3RmTWVvS015K0RWbkFPeTNta0l3RHcyRlpV?=
 =?utf-8?B?eGdyV0E5Nk42V3NKb2Z0QmJRNWFETDNLc2dCbEVNbTJpQWNMY3M1VVQ0UEJa?=
 =?utf-8?B?cURkOGVvekVndm5qUm9WMFlQaVh0bmRHRWtDUElDVlBtaVR6NWFoYzEvYnkv?=
 =?utf-8?B?UU5nekZpaFB5YmJjNTNkaW5JdXR2VTVKc1Y1cVFsOElmNGFyVVBBRC9rN0Np?=
 =?utf-8?B?cXJPUlB2cFZnbmE0TjdSZ2kvT1NDNFFONXhWcGtlRnprMmFJTFM4M3ZHNFcv?=
 =?utf-8?B?cFZFeXQ2RGl4K2xtOXhVWnZpNDkxN3Jwd21ZdGdIZVR5Nzd2M3lxdVh2bnJF?=
 =?utf-8?B?cmtRYlppN0svTGZ5SlJtT2tDSEVWZDJ5MVJ3Ujl1MHJDb1RXTzAyUjJhVmFM?=
 =?utf-8?B?OWFFKyt5ODNRZ25QclMvNEttQmdCVUM1RG9CODB6R1h0TG13L1FlWmtkYTVr?=
 =?utf-8?B?Q29seUY1aElXbTJSbVV6ZExldkN2ampHQXNHZGF4ODNNMFVQQlZpUHJMeS9F?=
 =?utf-8?B?RDU5K2hRejFZeHZhNVloNVh0RCtEK1BsSVdsbHZZVEpEYnlaR21xelBnNXJw?=
 =?utf-8?B?VVZtVjFHMGpnaU5aVmpKbWpxTFp0ZzFBOGIyTGlTb0xEaE9pczdQdEt4N0pF?=
 =?utf-8?B?MkFiSVBESnV0Nm9QY3JOQ0E3UHhHT3l4MHBIQlNhMFhiL3d1TFlYZllyZ1dy?=
 =?utf-8?B?b1VwdTdGSHFnaURVQUlEYlcxVytqdUVGTUQ1S2x2ZU1TM2czUFZ5ZE5xU1Zi?=
 =?utf-8?B?SHhQSXI3VUhzQ1dYRWN6VlhCSDNXZFpOMFhudTB1NFMzNzE5ckFGMHNqamlX?=
 =?utf-8?B?a00zMVp3bGJIOUVOblovSFFLell5ak9iL3Y1NHNaNG5rUUN0dzIwUG12bXRs?=
 =?utf-8?B?c2JuK2NBUm5tVmVHa0tibWRaRC9tWk5aQmV1OG1jMnMva01GZmxzeDF5ZWZX?=
 =?utf-8?B?YWU0cWhlcUVMY0pkcEhtYjJZZVQxbzRCYUIyRUNDR2cwRzFDSXlrV0VxRkFt?=
 =?utf-8?B?U09FblJlc0g5d2RuYlJwUHo4QzQ5SWVGRjR2UC9VeHVQTFRScVoyVGRNMjhH?=
 =?utf-8?B?bUlaVGFpbFhsK21EazVLQW5idDZ3NkdxUmd3cjNuNGRJdXNIZ0c2UT09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: d3ad95f2-e1c3-42a0-804d-08df5c583fd0
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:10:20.8921 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s0dcAnW23jjyTeUUBIkVQbhGWi7d4z0RI5I+I7pcUWWNDx5Pue4BbAi8AdicjPx58mwai0JfZJsWsZUqUptqkPL229+yDwa+Rqm/P4gnEjI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB512879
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Forgot to mention the previous mail was based on CI run on sage from 
GitLab CI, I haven't checked what we build with Azure from GitHub.

Something like 
https://git.u-boot-project.org/u-boot/custodians/u-boot-rockchip/-/commit/a70a39d61cc5de555c0806a6ed03af7ef6cf830e 
applied to the azure pipeline should show all tests, including the ones 
that pass and provide slightly more info when some are skipped. I'm not 
planning to do that any time soon (or at all), so if anyone wants to do 
that feel free.

On 12/17/26 5:04 PM, Quentin Schulz wrote:
> 
> 
> On 12/4/26 8:12 PM, Quentin Schulz wrote:
>> Our CI skips a lot of tests, this adds some back that are easy.
>>
>> It's mostly due to missing packages in the container image. Of course,
>> the changes made in this series only apply once we have a new container
>> image published to DockerHub and we update .gitlab-ci.yml to make use of
>> it.
>>
>> There are other tests that are skipped and I have not investigated.
>>
>> test/py/tests/test_upl.py::test_upl_handoff is skipped, because it is
>> specific to sandbox_vpl board, but the job has an allow-list which
>> doesn't contain it. Unfortunately, adding it doesn't work, as I get:
>>   _______________________________ test_upl_handoff 
>> _______________________________
>>   test/py/tests/test_upl.py:29: in test_upl_handoff
>>       ubman.restart_uboot_with_flags(flags, use_dtb=False)
>>   test/py/console_sandbox.py:80: in restart_uboot_with_flags
>>       return self.restart_uboot(expect_reset)
>>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>>   test/py/console_base.py:558: in restart_uboot
>>       self.ensure_spawned(expect_reset)
>>   test/py/console_base.py:522: in ensure_spawned
>>       self.wait_for_boot_prompt(loop_num = loop_num)
>>   test/py/console_base.py:222: in wait_for_boot_prompt
>>       raise BootFail('Bad pattern found on SPL console: ' +
>>   E   spawn.BootFail: Bad pattern found on SPL console: 
>> error_please_reset
>>   ----------------------------- Captured stdout call 
>> -----------------------------
>>   /tpl/u-boot-tpl
>>   Failed to read RAM buffer '/tmp/sandbox_vpl/ram.bin': -1
>>   U-Boot TPL 2027.01-rc3-g53296b816e64 (Dec 04 2026 - 18:02:42 +0000)
>>   TPL: Unsupported Boot Device!
>>   Trying to boot from upl
>>   Error: -524
>>   TPL: Unsupported Boot Device!
>>   TPL: failed to boot from all boot devices
>>   ### ERROR ### Please RESET the board ###
>>   ------------ generated xml file: /tmp/test-sandbox_vpl/results.xml 
>> -------------
>>
>> test_sqfs_load in test/py/tests/test_fs/test_squashfs/test_sqfs_load.py
>> and test_sqfs_ls in test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py
>> depend on mksquashfs, which should be rather easy to mitigate by adding
>> squashfs-tools to the container image. However, the test_sqfs_ls.py is
>> extremely flaky, failing more often than not. When it does, this is what
>> I get:
>> _________________________________ test_sqfs_ls 
>> _________________________________
>> test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:140: in test_sqfs_ls
>>      sqfs_run_all_ls_tests(ubman)
>> test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:100: in 
>> sqfs_run_all_ls_tests
>>      sqfs_ls_at_symlink(ubman)
>> test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:70: in 
>> sqfs_ls_at_symlink
>>      assert output == output_subdir
>> E   AssertionError: assert '** Cannot find directory. **' == '      
>> 100   ...(s), 0 dir(s)'
>> E
>> E     + ** Cannot find directory. **
>> E     -       100   subdir-file
>> E     -
>> E     -
>> E     -
>> E     - 1 file(s), 0 dir(s)
>> During handling of the above exception, another exception occurred:
>> test/py/tests/test_fs/test_squashfs/test_sqfs_ls.py:144: in test_sqfs_ls
>>      raise AssertionError
>> E   AssertionError
>> ----------------------------- Captured stdout call 
>> -----------------------------
>> /u-boot
>> pinctrl_select_state_full() sandbox_serial serial: 
>> pinctrl_select_state_full: uclass_get_device_by_phandle_id: err=-19
>> U-Boot 2027.01-rc3-g53296b816e64 (Dec 04 2026 - 17:53:54 +0000)
>> Reset Status: WARM Reset Status: COLD
>> Model: sandbox
>> DRAM:  256 MiB
>> Core:  319 devices, 110 uclasses, devicetree: board, universal payload 
>> active
>> WDT:   Not starting wdt-gpio-toggle
>> WDT:   Not starting wdt-gpio-level
>> WDT:   Not starting wdt@0
>> NAND:  4104 MiB
>> MMC:   Can't map file 'mmc1.img': Invalid argument
>>     sandbox_mmc_probe() mmc1: Unable to map file 'mmc1.img'
>> Can't map file 'mmc1.img': Invalid argument
>>     sandbox_mmc_probe() mmc1: Unable to map file 'mmc1.img'
>>             mmc_probe() mmc1 - probe failed: -1
>> mmc2: 2 (SD)Can't map file 'mmc1.img': Invalid argument
>>     sandbox_mmc_probe() mmc1: Unable to map file 'mmc1.img'
>> , mmc0: 0 (SD)
>> Loading Environment from nowhere... OK
>> In:    serial,cros-ec-keyb,usbkbd
>> Out:   serial,vidconsole
>> Err:   serial,vidconsole
>> Model: sandbox
>> Net:   eth0: eth@10002000, eth5: eth@10003000, eth3: sbe5, eth6: 
>> eth@10004000, eth8: phy-test-eth, eth4: dsa-test-eth, eth2: lan0, 
>> eth7: lan1
>> Hit any key to stop autoboot: 0
>> => =>  host bind 0 /tmp/sandbox/default
>> => => sqfsls host 0
>>              empty-dir/
>>       1000   f1000
>>       4096   f4096
>>       5096   f5096
>>              subdir/
>>      <SYM>   sym
>> Inode not found.
>> 4 file(s), 2 dir(s)
>> => => sqfsls host 0 /
>>              empty-dir/
>>       1000   f1000
>>       4096   f4096
>>       5096   f5096
>>              subdir/
>>      <SYM>   sym
>> Inode not found.
>> 4 file(s), 2 dir(s)
>> => => sqfsls host 0
>>              empty-dir/
>>       1000   f1000
>>       4096   f4096
>>       5096   f5096
>>              subdir/
>>      <SYM>   sym
>> Inode not found.
>> 4 file(s), 2 dir(s)
>> => => sqfsls host 0 empty-dir
>> Empty directory.
>> => => sqfsls host 0 subdir
>>        100   subdir-file
>> 1 file(s), 0 dir(s)
>> => => sqfsls host 0 sym
>> ** Cannot find directory. **
>> => => sqfsls host 0 subdir
>>        100   subdir-file
>> 1 file(s), 0 dir(s)
>> =>
>> -------------- generated xml file: /tmp/test-sandbox/results.xml 
>> ---------------
>>
>> Then we have a bunch of tests skipped because we don't have a board with
>> the necessary Kconfig symbol enabled:
>>
>> == missing non-sandbox config with CMD_AVB and CMD_MMC
>> test/py/tests/test_android/test_avb.py::test_avb_mmc_read SKIPPED
>> test/py/tests/test_android/test_avb.py::test_avb_mmc_uuid SKIPPED
>>
>> == missing defconfig with CONFIG_QFW_SMBIOS
>> test/py/tests/test_smbios.py::test_cmd_smbios_qemu SKIPPED
>>
>> == missing defconfig with CMD_USB_MASS_STORAGE
>> test/py/tests/test_ums.py::test_ums[NOTSET-NOTSET] SKIPPED
>>
> 
> I think this is rather because we don't have a build with a board 
> configured with env__usb_dev_port specified. The message I get now for 
> boards in sage lab is:
> 
> SKIPPED [1] test/py/tests/test_ums.py:76: got empty parameter set for 
> (env__usb_dev_port)
> 
>> == missing defconfig with CONFIG_CMD_ZYNQMP
>> test/py/tests/test_zynqmp_rpu.py::test_zynqmp_rpu_app_load_lockstep 
>> SKIPPED
>> test/py/tests/test_zynqmp_rpu.py::test_zynqmp_rpu_app_load_negative 
>> SKIPPED
>> test/py/tests/test_zynqmp_rpu.py::test_zynqmp_rpu_app_load_split SKIPPED
>> test/py/tests/test_zynqmp_secure.py::test_zynqmp_secure_boot_image 
>> SKIPPED
>> test/py/tests/test_zynqmp_secure.py::test_zynqmp_secure_boot_img_kup 
>> SKIPPED
>>
>> == missing defconfig with CMD_LOG enabled
>> test/py/tests/test_log.py::test_log_format SKIPPED
>>
> 
> This is tested by "BeagleBone Black" job. I get a pass once I run this job.
> 
>> Then some others likely due to no board having a proper config set (this
>> is something related to the test environment for boards, haven't looked
>> into it yet, this likely involves u-boot-test-hooks or something):
>>
>> == missing env__bootstage_cmd_file
>> test/py/tests/test_bootstage.py::test_bootstage_stash_and_unstash SKIPPED
>>
> 
> I think the RPi 4 have a config in u-boot-test-hooks with 
> env__bootstage_cmd_file, but the test is still skipped because it 
> doesn't enable CONFIG_BOOTSTAGE_STASH. I guess we could add that to the 
> board and see where this leads us.
> 
>> == empty env__usb_dev_port parameter (and likely missing dfu-util)
>> test/py/tests/test_dfu.py::test_dfu[NOTSET-NOTSET] SKIPPED
>>
> 
> There are some boards from swarren with env__usb_dev_ports (note the 
> trailing s) but I don't think they are used anyway?
> 
>> == board "None" not... => I'm suspecting we're missing a role in the 
>> config for qemu-x86_64
>> test/py/tests/test_distro.py::test_distro SKIPPED
>>
>> == suspecting missing env__efi_helloworld_net_http_test_skip
>> test/py/tests/test_efi_loader.py::test_efi_helloworld_net_http SKIPPED
>>
> 
> I think rpi_arm64 should run this test, but somehow I don't see it in 
> the list in the output (it's also not listed as skipped!!!!). c.f. 
> https://git.u-/ 
> boot-project.org%2Fu-boot%2Fcustodians%2Fu-boot-rockchip%2F- 
> %2Fjobs%2F179351&data=05%7C02%7Cquentin.schulz%40cherry.de%7Cdd3d9610e9974c2edfd308df5c578b74%7C5e0e1b5221b54e7b83bb514ec460677e%7C0%7C0%7C639331203247896657%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=9PU8ILEXMkCNOhNLMzYtZfDheYlk4P%2F3RygcBxFhy3Q%3D&reserved=0
> 
>> test/py/tests/test_event_dump.py::test_event_dump SKIPPED
>>
> 
> Only accessible on sandbox, explicitly disabled in .gitlab-ci.yml since 
> commit 9420160a0d14 ("CI: Move to Ubuntu 24.04 'Noble' as the base").
> 
>> == missing env__fpga_under_test
>> test/py/tests/test_fpga.py::test_fpga_info_fail SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_info_list SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_info SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_info_variable SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadbp SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadb SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_load_fail SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadfs_fail SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadfs SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadmk_fail SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadmk_fit_external SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadmk_fit SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadmk_fit_variable_fpgadata 
>> SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadmk_fit_variable_fpga SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadmk_fit_variable SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_gz SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadmk_legacy SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_variable_fpgadata 
>> SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_variable_fpga SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadmk_legacy_variable SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_loadp SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_load SKIPPED
>>
>> == missing env__net_dhcp_server
>> test/py/tests/test_fpga.py::test_fpga_secure_bit_auth SKIPPED
>> test/py/tests/test_fpga.py::test_fpga_secure_bit_img_auth_kup SKIPPED
> 
> We have a lot of boards with env__net_dhcp_server set, but I'm guessing 
> none of a defconfig with cmd_fpga enabled (and even if we did, I assume 
> we would need an actual fpga for those boards?).
> 
>>
>> == missing env__gpio_dev_config
>> test/py/tests/test_gpio.py::test_gpio_clear_generic SKIPPED
>> test/py/tests/test_gpio.py::test_gpio_input_generic SKIPPED
>> test/py/tests/test_gpio.py::test_gpio_pins_generic SKIPPED
>> test/py/tests/test_gpio.py::test_gpio_pins_input_output_generic SKIPPED
>> test/py/tests/test_gpio.py::test_gpio_set_generic SKIPPED
>> test/py/tests/test_gpio.py::test_gpio_status_all_generic SKIPPED
>> test/py/tests/test_gpio.py::test_gpio_toggle_generic SKIPPED
>>
> 
> No board with env__gpio_dev_config in u-boot-test-hooks. There's a 
> global env__gpio_dev_config variable in test/py/tests/test_gpio.py but 
> I'm guessing it's not used.
> 
>> == missing env__i2c_device_test
>> test/py/tests/test_i2c.py::test_i2c_bus SKIPPED
>> test/py/tests/test_i2c.py::test_i2c_dev SKIPPED
>> test/py/tests/test_i2c.py::test_i2c_probe_all_buses SKIPPED
>> test/py/tests/test_i2c.py::test_i2c_probe SKIPPED
>>
> 
> Ditto.
> 
>> == missing env__i2c_eeprom_device_test
>> test/py/tests/test_i2c.py::test_i2c_eeprom SKIPPED
>>
> 
> Ditto.
> 
>> == Setup failed for filesystem: fat12
>> test/py/tests/test_fs/test_fs_fat.py::TestFsFat::test_fs_fat1[fat12] 
>> SKIPPED
>> == missing env__mdio_util_test
>> test/py/tests/test_mdio.py::test_mdio_list SKIPPED
>> test/py/tests/test_mdio.py::test_mdio_read SKIPPED
>> test/py/tests/test_mdio.py::test_mdio_write SKIPPED
>>
> 
> Ditto.
> 
>> == missing env__memtest
>> test/py/tests/test_memtest.py::test_memtest_ddr SKIPPED
>> test/py/tests/test_memtest.py::test_memtest_negative SKIPPED
>>
> 
> Ditto.
> 
>> == missing env__mii_device_test
>> test/py/tests/test_mii.py::test_mii_dump SKIPPED
>> test/py/tests/test_mii.py::test_mii_list SKIPPED
>> test/py/tests/test_mii.py::test_mii_read SKIPPED
>> test/py/tests/test_mii.py::test_mii_set_device SKIPPED
>>
> 
> Ditto.
> 
>> == missing env__mmc_device_test_skip
>> test/py/tests/test_mmc.py::test_mmc_list SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_dev SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_ext2load SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_ext2ls SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_ext4load_ext4write SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_ext4ls SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_fatload_fatwrite SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_fatls_fatinfo SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_fat_read_write_files SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_info SKIPPED
>> test/py/tests/test_mmc.py::test_mmcinfo SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_load SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_ls SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_part SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_rescan SKIPPED
>> test/py/tests/test_mmc.py::test_mmc_save SKIPPED
>>
> 
> Ditto.
> 
>> == missing env__mmc_dev_config/env__mmc_rd_config/ keys (is_emmc/devid)
>> test/py/tests/test_mmc_rd.py::test_mmc_dev[NOTSET] SKIPPED
>> test/py/tests/test_mmc_rd.py::test_mmc_info[NOTSET] SKIPPED
>> test/py/tests/test_mmc_rd.py::test_mmc_rd[NOTSET] SKIPPED
>> test/py/tests/test_mmc_rd.py::test_mmc_rescan[NOTSET] SKIPPED
>>
> 
> Ditto (though env__mmc_dev_configs/env__mmc_rd_configs with an s).
> 
>> == missing env__mmc_wr_config keys (is_emmc/devid)
>> test/py/tests/test_mmc_wr.py::test_mmc_wr[NOTSET] SKIPPED
>>
> 
> Ditto (though env__mmc_wr_configs with an s).
> 
>> == missing env__nand_device_test
>> test/py/tests/test_nand.py::test_nand_erase_all SKIPPED
>> test/py/tests/test_nand.py::test_nand_erase_block SKIPPED
>> test/py/tests/test_nand.py::test_nand_read_twice SKIPPED
>> test/py/tests/test_nand.py::test_nand_write_twice SKIPPED
>>
> 
> Ditto.
> 
>> == missing env__pxe_boot_test_skip
>> test/py/tests/test_net_boot.py::test_net_pxe_boot_config_invalid SKIPPED
>> test/py/tests/test_net_boot.py::test_net_pxe_boot_config SKIPPED
>> test/py/tests/test_net_boot.py::test_net_pxe_boot SKIPPED
>>
> 
> Covered at least by SolidRun Hummingboard 2 (lwIP).
> 
>> == missing env__tftp_boot_test_skip
>> test/py/tests/test_net_boot.py::test_net_tftpboot_boot SKIPPED
>>
> 
> Covered at least by Pine64+.
> 
>> == missing env__net_dhcp6_server
>> test/py/tests/test_net.py::test_net_dhcp6 SKIPPED
>>
> 
> No board with env__net_dhcp6_server set (there's a default variable 
> provided, doesn't seem to be used? In any case, no tested defconfig 
> enables CMD_DHCP6, so the test would be skipped anyway.
> 
>> == missing env__net_dhcp_server
>> test/py/tests/test_net.py::test_net_dhcp_abort SKIPPED
>>
> 
> If we had env__dhcp_abort_test_skip set to False for some boards (e.g. 
> RPi) in u-boot-test-hooks, then it'd be tested.
> 
>> == missing env__router_on_net
>> test/py/tests/test_net.py::test_net_network_discovery SKIPPED
>>
> 
> Only sandbox defconfig has IPV6_ROUTER_DISCOVERY enabled, and we would 
> need env__router_on_net to be configrued in u-boot-test-hooks for this 
> to work.
> 
>> == missing env__net_static_env_vars
>> test/py/tests/test_net.py::test_net_nfs SKIPPED
>> test/py/tests/test_net.py::test_net_pxe_get SKIPPED
>> test/py/tests/test_net.py::test_net_setup_static SKIPPED
> 
> The above are only runnable if env__net_static_env_vars and 
> env__net_nfs_readable_file are configured, they are for py/OLI01/ 
> u_boot_boardenv_mx6qsabrelite_na.py but not sure we are testing that.
> 
>> test/py/tests/test_net.py::test_net_tftpput SKIPPED
> 
> In addition to the above, also needs CMD_TFTPBOOT CMD_CRC32 CMD_TFTPPUT 
> enabled, which isn't done for any of the boards (except sandbox) we test 
> as far as I could tell.
> 
>> test/py/tests/test_net.py::test_net_tftpsrv SKIPPED
>>
> 
> Ditto, but with CMD_TFTPSRV.
> 
>> == missing env__reset_test
>> test/py/tests/test_reset.py::test_reset SKIPPED
>> test/py/tests/test_reset.py::test_reset_w SKIPPED
>>
>> == missing sandbox defconfig with CONFIG_SANDBOX_CRASH_RESET
>> test/py/tests/test_sandbox_exit.py::test_exception_reset SKIPPED
>>
>> == missing env__saveenv_test
>> test/py/tests/test_saveenv.py::test_saveenv SKIPPED
>>
>> == missing env__scsi_device_test
>> test/py/tests/test_scsi.py::test_scsi_dev SKIPPED
>> test/py/tests/test_scsi.py::test_scsi_info SKIPPED
>> test/py/tests/test_scsi.py::test_scsi_part SKIPPED
>> test/py/tests/test_scsi.py::test_scsi_scan SKIPPED
>>
>> == got empty paramater (env__sf_config?)
>> test/py/tests/test_sf.py::test_sf_erase[NOTSET] SKIPPED
>> test/py/tests/test_sf.py::test_sf_read[NOTSET] SKIPPED
>> test/py/tests/test_sf.py::test_sf_read_twice[NOTSET] SKIPPED
>> test/py/tests/test_sf.py::test_sf_update[NOTSET] SKIPPED
>>
>> == missing env__spi_device_test
>> test/py/tests/test_spi.py::test_spi_erase_all SKIPPED
>> test/py/tests/test_spi.py::test_spi_erase_block SKIPPED
>> test/py/tests/test_spi.py::test_spi_lock_unlock SKIPPED
>> test/py/tests/test_spi.py::test_spi_negative SKIPPED
>> test/py/tests/test_spi.py::test_spi_read_twice SKIPPED
>> test/py/tests/test_spi.py::test_spi_write_continues SKIPPED
>> test/py/tests/test_spi.py::test_spi_write_twice SKIPPED
> 
> 
>> test/py/tests/test_spl.py::test_spl[NOTSET] SKIPPED
>>
> 
> This one is likely due to missing ut_spl_subtest argument, my eyes got 
> tricked by i/l looking similar.
> 
>> == missing env__usb_device_test_skip
>> test/py/tests/test_usb.py::test_usb_dev SKIPPED
>> test/py/tests/test_usb.py::test_usb_ext2load SKIPPED
>> test/py/tests/test_usb.py::test_usb_ext2ls SKIPPED
>> test/py/tests/test_usb.py::test_usb_ext4load_ext4write SKIPPED
>> test/py/tests/test_usb.py::test_usb_ext4ls SKIPPED
>> test/py/tests/test_usb.py::test_usb_fatload_fatwrite SKIPPED
>> test/py/tests/test_usb.py::test_usb_fatls_fatinfo SKIPPED
>> test/py/tests/test_usb.py::test_usb_info SKIPPED
>> test/py/tests/test_usb.py::test_usb_load SKIPPED
>> test/py/tests/test_usb.py::test_usb_ls SKIPPED
>> test/py/tests/test_usb.py::test_usb_part SKIPPED
>> test/py/tests/test_usb.py::test_usb_reset SKIPPED
>> test/py/tests/test_usb.py::test_usb_save SKIPPED
>> test/py/tests/test_usb.py::test_usb_start SKIPPED
>> test/py/tests/test_usb.py::test_usb_stop SKIPPED
>> test/py/tests/test_usb.py::test_usb_storage SKIPPED
>> test/py/tests/test_usb.py::test_usb_tree SKIPPED
>> > == got empty parameter
>> test/py/tests/test_vpl.py::test_vpl[NOTSET] SKIPPED
>>
>> == missing env__zynq_aes_readable_file
>> test/py/tests/test_zynq_secure.py::test_zynq_aes_bitstream SKIPPED
>> test/py/tests/test_zynq_secure.py::test_zynq_aes_image SKIPPED
>> test/py/tests/test_zynq_secure.py::test_zynq_aes_partial_bitstream 
>> SKIPPED
>> test/py/tests/test_zynq_secure.py::test_zynq_rsa_image_invalid SKIPPED
>> test/py/tests/test_zynq_secure.py::test_zynq_rsa_image SKIPPED
>>
>> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
>> ---
>> Quentin Schulz (4):
>>        CI: Dockerfile: add opensc for pkcs11-tool binary
>>        CI: Dockerfile: add zstd
>>        CI: Dockerfile: add cryptsetup-bin for veritysetup binary
>>        Gitlab CI: add test_kconfig_spl to the test allow-list for 
>> sandbox_spl
>>
>>   .gitlab-ci.yml          | 2 +-
>>   tools/docker/Dockerfile | 5 ++++-
>>   2 files changed, 5 insertions(+), 2 deletions(-)
>> ---
>> base-commit: 3257d2b37be49c8570b31c0f56adfef15671f76b
>> base-tree: https://eur02.safelinks.protection.outlook.com/? 
>> url=https%3A%2F%2Fgit.u-boot-project.org%2Fu-boot%2Fu- 
>> boot.git&data=05%7C02%7Cquentin.schulz%40cherry.de%7Cdd3d9610e9974c2edfd308df5c578b74%7C5e0e1b5221b54e7b83bb514ec460677e%7C0%7C0%7C639331203247926930%7CUnknown%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiIsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=Gy1JMBqcIN3c2NZ5Jec3NEOiSJwf8jTI7%2BeKiGvSNeA%3D&reserved=0 main
>> change-id: 20261204-ci-skip-fewer-tests-cbc87b34a56b
>>
>> Best regards,
>> -- 
>> Quentin Schulz <quentin.schulz@cherry.de>
> 

