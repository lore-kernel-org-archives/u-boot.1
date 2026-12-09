Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA13606A32F
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 10:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=q+XCSRCj;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=ExiQ9Sg5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9524A81098;
	Wed,  9 Dec 2026 10:14:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yk8tXVUmzBbM; Wed,  9 Dec 2026 10:14:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D77648109A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796811264;
	b=V/Q1HbHqEmP0bGSe3Ddelz2JqpY/X+GbPXszoDXHokoyhMfoAk435fe2hCxUIzXq3vcF
	 IUJeLYzT00nc2vZCqSwIUFOI45S9Z7jrblcoObyUaD46D4qosQEvnRoWEbMVMaF0CSdCn
	 30gMbo2zQOBWLJdIbScnvXUOhaBjGk/b9SRtrldnHC9rfgXVU0h/MYutRzfrLQaPWZXN0
	 qcqiQqiLJ721JBPEGbAGGe59DRBWfpl1EAitnxaYlb+q2Hx/NLz6mzlCPs1b7PQeN0S/p
	 Buhb4P2OvdOQMsr+pX4iQA6C3rUfLow6TFnulHiuOLvMkZGha3B0GrvSxN5E1IS7vOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796811264;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=QmoV1Ax6ImjQgo6YTd4fq7Q+1wurWgRUsNZYsIboXrk=;
	b=po8QGxniP1upGHKX/YvPmavQnk1GbNNDD23/Ay4swnzCQ0c1LZul0TUW11x/Y82Rp/Sw
	 FtOQUw7nYeaaT8cRjxpAeOrUzd+oJvNztRrKubkhuaucr87m9957aRPbaDhWoYLqBy7og
	 s3T6QikZiuuopdiqQiQDoVoMQmxx3etKgcSnucOpT88ktuBs+1jEBN8cQteU4fyv81BmB
	 BGuo0n8lLnRD0YgG4RjUAdyZ88uLeZJEwfGX4Jk4fHrEzCRP/YhwdNqjRCxQgPyqF9VLk
	 wRjCJMPIVVNBIVcIAc6pFK4iD1/NB73XRzFK7t88a88uGMKltxhtn2EoFCU1Hk8rsHg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796811264;
	bh=QmoV1Ax6ImjQgo6YTd4fq7Q+1wurWgRUsNZYsIboXrk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=q+XCSRCjQcLMSLQz0WKZhtfoOz1267OfUZGbKfyKjRY27666Sd2p29nvby6KcI28x
	 +kxUmd1Pz25cDHPtNWJr0dcQ9pQnfh6w8QtsxrSL57MLGWvbeIZ11ihF2knLC365wb
	 7ZGqJmePeiBuxWOetrsk7Nw4APQ45Dks+TIFB+QjfmVr12tcU5yUlgN3p6j2mxBOIw
	 KRJCNH8EnU+7PcLBK7DHdQjKeP0myF+Aam/h7DSfaSzf57vf1AG504hPIkJ+tTyvCY
	 zWbiCUjNtDR/M0GNDCvXB8q6nxMri/cCLkuP7WJVlj2jWvZaNR/8ex6EzJ8seE4B8U
	 eEoBmcE/C8fbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D77648109A;
	Wed,  9 Dec 2026 10:14:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 96C079E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:14:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 88247400EA
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:14:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yx5QVMuM63fr for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 10:14:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org F3A6C40076
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=ExiQ9Sg5
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F3A6C40076
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QmoV1Ax6ImjQgo6YTd4fq7Q+1wurWgRUsNZYsIboXrk=;
 b=ExiQ9Sg5xcwfzIRd/Z9qRYy6EUChtE20i5M5bX86d6ZyVlSlW9SswmSYM6WOeXk+mWGzx11mc2KbZVoYLh98j2ddiS7xlLcW8Muun8y3GFUs7V9poICj1duCroQBqSDiiYPDLdZV7I7SYmVtJSYet0Qk4v/38sVDVfVJKLWmPd0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by ZR6PR04MB604709.eurprd04.prod.outlook.com with HTTP via P2P;
 Wed, 9 Dec 2026 10:14:12 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 10:14:12 +0000
Message-ID: <9d266010-e0d9-4a75-a9c6-c15c19c7abee@cherry.de>
Date: Wed, 9 Dec 2026 11:14:10 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 06/10] binman: test: migrate FIT signature check to use
 _CheckSign
To: David Lechner <dlechner@baylibre.com>,
 Quentin Schulz <foss+uboot@0leil.net>, u-boot@lists.u-boot-project.org,
 Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>
Cc: Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>,
 =?UTF-8?Q?J=C3=A9r=C3=A9mie_Dautheribes_=28Schneider_Electric=29?=
 <jeremie.dautheribes@bootlin.com>, Aristo Chen <aristo.chen@canonical.com>
References: <20261203-binman-test-misc-v1-0-eb7dcb980c12@cherry.de>
 <20261203-binman-test-misc-v1-6-eb7dcb980c12@cherry.de>
 <f69c703d-051d-4869-b196-95be05413df4@baylibre.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <f69c703d-051d-4869-b196-95be05413df4@baylibre.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR04CA0091.eurprd04.prod.outlook.com
 (2603:10a6:803:64::26) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|ZR6PR04MB604709:EE_
X-MS-PublicTrafficType: Email
client-request-id: 06ce46b2-6c8e-49ab-9090-1a8028c5c07d
request-id: c680700f-44d6-498a-6fbf-08df55dd2b7a
X-MS-Office365-Filtering-Correlation-Id: c680700f-44d6-498a-6fbf-08df55dd2b7a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|10070799003|1800799024|22082099003|261022115727099003|261102123227099003|10067099003|261009223027099003|261009221227099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|18002099003|56012099006|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: 6ob++IoZiDDOwfVjxz0GP0iG//Mll5TvJ1VTMYxdZ4ZsAEzD/yyO7czJf43qSVoc/uBsP5QTZK5hYh3JP3VbWBXc5c+gYPsNH3c80GD8fAPF3WTihrGXaLiU/u2EIBXF/GtEqr2FVoaRZx35ntvA3Lga5BNvG81xGhSbs129UaHpRWVW7FHuXFs+PZPcggKpnuigLOsyNnHkqgQ8Gj+jPHgCSu/C4/RdmXT5YrLNOg+Vfk/fWkPEi0PYkAJpcTbnxjD0KePBhQiqk7XtNMUXU0jOzkuB7V/1of7nigiJ04Mi3P1E4YSMaSoIENKlarqyLd72nS8BYrXjBeg+YBfAlY+jI4Gc5AZ1JAI3eRLCqQzUyOqCcxo0ODRY+DWFo6Ew3PXkV0GRcI8jtYiX4Gjzk5zy8Lc+eZf51VQCrkHCbtZsTeJBqNzsi6ddKrL4PzfVL0FquKfT7HzEDNEVkRPAM0a3ddoZXfP08kqkIr8DfwHpuQ5KsifYUdAGtDHUVMqdO501aVFrsK3DqBs/OfyQxqBkgHsm1/7lteIrVj/dvGmdZsG2Oy8viSdzeHfA19hCttP/8ukguv8mFK69nNlY3aOTKodHmwuMNJrpMAGkxn4ZZ8C11qc8/0RhvU5vdxO3rrrGCf7dSv2Ile9VnHp0xqYuqvg8YfRbsVwcH8DBUu0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(10070799003)(1800799024)(22082099003)(261022115727099003)(261102123227099003)(10067099003)(261009223027099003)(261009221227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(18002099003)(56012099006)(4143699003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K1lyWkhHbkdtamszNTBSbk1IR1lJMUZiREdJL0tVckYzNHlIVm1UWmJMU2li?=
 =?utf-8?B?MDJoc3NwTC85SlMvbVJ1TmFLaEx6UmE2Nm5xbE5wcXhjTWRTdDc0UmZZM0g5?=
 =?utf-8?B?M2lrdE1XZStoYlhhYlMxajlkcjNsbTNNQnZHYmUxeTFMV29BY2FuZy9iWG5n?=
 =?utf-8?B?MTdSc29ONXoyeXVRS3J5MkNIQjZvK0syNzlIM1NkSlFRWFM4OGRLNlIrTVN6?=
 =?utf-8?B?K1duc2YrcE5RaCtEbEtadXB3NDNkQTBhVWZQdjhub1dhK0pONkMyVFpKK1Nr?=
 =?utf-8?B?QUhNcXg0RkRtWmpPdzFidGJsZkVWTzRzMWd6QmVhTk5DY2dkTmlQd0QveTFu?=
 =?utf-8?B?Z3dzVmVDcUtudUtVdkJMTWhpdHp4S3J1Rzc3TERya2RLMHFBYWZOSGZOUnZ6?=
 =?utf-8?B?YzJkMUJCUXBnaW1zNnl2aUdCMTlVV2h3UGV1cVp4dVpyZDFHRVhobXQ2WE1x?=
 =?utf-8?B?UWZ2VTluVndrTXIvWERIaGdLSGE2T3ZKRWVOVVNnQkdXWU5pNUtxbWVQZExH?=
 =?utf-8?B?NVYyeDRpTXBPcWFSOXlneEozLzdLZ3E5TzdGV3JISXlhU3E4VG5UaGJpbE9C?=
 =?utf-8?B?dDh3cnU1UHliVG1jN2NwRkFoVys2cWRBczVQQkVrSzNkS05INDYrN3ZIK3Bi?=
 =?utf-8?B?VWVYSzdyekMyak45cUhzeTluT0cwOHMwK1ZTdzN1U1VNbU9NejZFYjBkMlZH?=
 =?utf-8?B?Y2pYNkh0M2plZXdyNEhva3E1WFk3ZUdmMnE1Sks1eEQ1T2NocG8xdGV1Vkls?=
 =?utf-8?B?MWowbzB2V0x2T2dJZlBGeGt3bHcyMlJCQ205am5BUDRzQWhWQzdPQVFrLzVn?=
 =?utf-8?B?cW94b2hqUk15VWhHWlpnUXJkRzdrdmQ3emtyK3lDTFo2aUJwcG1SeFBVRXI5?=
 =?utf-8?B?VmFxYnVBK3RwdTVvRVgwaWxvRW1OSXBFcldDV1AweWZ3OUg2V29MMnhIYlZk?=
 =?utf-8?B?c1VWclFzME05czNTNm5DWElIQTMybFZVb0dvaHhKRk5JTjhTbXp2ZzhWODJt?=
 =?utf-8?B?NEFuUkJjYnJYQ2w5RUVySEkrdTVvdXF5blJFaUtNU3ZOVFlKM2VEeWlrNFR4?=
 =?utf-8?B?akFKTDNDL0Z1NHBMd0xmc2FCNXhKMG1oOEdWK2tnS2ovckZ4azJKYklydlQ3?=
 =?utf-8?B?Z0o4ek8zWXc0OGlPREVjWVdmK0lUS3pOdnhKRTUvNjkyT0JVS1dGSVdDZEZn?=
 =?utf-8?B?QkJaWFZndEoydmpRN1dUWlFlaVF2TEQ5YTg2Zmk2TzU1K3NrQmZQUVhWbGR1?=
 =?utf-8?B?M01iejFiMGZEejlDUUZaWUIxN3J3eWJFS0h3UVkweEFZN1ZXMlhHeXF6VDFv?=
 =?utf-8?B?OG5qTUtMUkNkdDMwejd3YXRaUVR3M2paaFNBcUlGSldyazl1SlcwVU1wTHhM?=
 =?utf-8?B?NFNIK0R0bHBLLzN5OG9OcjlIbVByMTNlUEpRUlNEUU5NcGNiM3M5RU1nekhE?=
 =?utf-8?B?SlpoVWdXcU1NbEFsVVBua3hJeGMzY200dFp4cVE4ZklyVmo1V053UFlnNzl0?=
 =?utf-8?B?elVyZkVZSEdWWjBxRnYrYlp1QmVhQkN1eElzWGN0cDQwTTFFeExIblU0LzYy?=
 =?utf-8?B?VDBOeW9CZXVuazJ3RGxzd3J0a3NrV0c4a3hBRnpxOWl2clBGSEFxMVVlMUcw?=
 =?utf-8?B?RkJjb25Nc2toanl4MmFhcC9PM0x4RjVZTUpGc000Y2dUUmdYMU1jb0RLNy9w?=
 =?utf-8?B?RjJ2dnFoTXo0YXpVa3hMNUVVNDBrZVNhbkprZEhudlFXYnc2QXFPbkxqQndr?=
 =?utf-8?B?NzRwb1BRSE04T2pIY2tVYVVnWUhtRGZPQUpnNGVjTHBkbWE3NVVWZGp5TURp?=
 =?utf-8?B?RTREU2J5ZDhsS1VJNkNvOURQa0ZSR29pTzYvT0l1ZjhaMHpLa1dzcU1FRVRM?=
 =?utf-8?B?QXhRMm55NVV3RFEzQmJqaCthRmxVT096RmttNnBzSVJabkg5eXY2N2VIeUxJ?=
 =?utf-8?B?Qmtndi94VkJOLzFHZy9UZk9pOEFqK21uZUhTNUp3Zml6SGNPcDR5aXNveDl4?=
 =?utf-8?B?enVJYlFnRjFIM3JKdzExQTRINFZoZVlrTW5MeGVNWFBSSnc3VHRpV1U2YnUz?=
 =?utf-8?B?MmVUNXRKc0FZbVl6d2sybEpvWVdITVhRUTNpWjdHV0ZEWDJwaEZ5dm90VUlR?=
 =?utf-8?B?OWpTRnFVOGQ4TWhXdmlWeUM3N0tsQVJOQjFPQldYcnJvWmJRYWdtaEtLeWhz?=
 =?utf-8?B?VEpubXQvNU9wNmpKK2o5MFJKbmpuSTBGVGRyVmcvcVU3WUFwQTkrNmdrcC8y?=
 =?utf-8?B?MWszUEhWcEZiNTdVRzVaTWFtUEgrM0dGSDlXeTZPbjM0U3E3NlFSOTJkckNT?=
 =?utf-8?B?dDlBVE96Zys5UTRCQVNYVXJicEo3WUI0VU10ZVlnN2dWUVFvT2F5ZFJDWFVJ?=
 =?utf-8?Q?8I6yOcP6CsHirUdlMKR6I5gki0A1x7V+IxLEvo42Fgp6p?=
X-MS-Exchange-AntiSpam-MessageData-1: 42brIjSj+K+LQg==
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: c680700f-44d6-498a-6fbf-08df55dd2b7a
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 10:14:11.8156 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +JldY4LcsrzB2EUby+s7QniLHJ/pUlu9uvTSqdCww0L6VamrFogZYaW+FBwDluNEl/oKl2Vn+563C3zbXJ2fLuaSKYInLoqcbYGWtnmioqU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR6PR04MB604709
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 10:22 PM, David Lechner wrote:
> On 12/3/26 8:03 AM, Quentin Schulz wrote:
>> From: Quentin Schulz <quentin.schulz@cherry.de>
>>
>> Be consistent across FIT signature check tests and reuse the same
>> logic to validate the FIT is properly signed by calling self._CheckSign.
>>
>> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>
>> ---
>>   tools/binman/ftest.py | 12 ++++++------
>>   1 file changed, 6 insertions(+), 6 deletions(-)
>>
>> diff --git a/tools/binman/ftest.py b/tools/binman/ftest.py
>> index 8c6c190a22e1..db3334de1619 100644
>> --- a/tools/binman/ftest.py
>> +++ b/tools/binman/ftest.py
>> @@ -8558,11 +8558,11 @@ fdt         fdtmap                Extract the devicetree blob from the fdtmap
>>               self.assertIsNotNone(signature)
>>               self.assertIsNotNone(signature.props.get('value'))
>>   
>> +        fit = tools.get_output_filename('fit.fit')
> 
> nit: why assigning fit far away from where it is used?
> 

Because I don't like mixed assignment/initialization and logic in 
general. Also in a few commits, we introduce a for-loop to check conf 
and image signatures, and it doesn't make sense to have it in the 
for-loop as it's kept unchanged between iterations. It also allows to 
have some relatively common pattern throughout the code.

I can move it closer to the user, although I would still want it outside 
of the for-loop.

Cheers,
Quentin
