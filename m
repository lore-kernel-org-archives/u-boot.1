Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C3460A2604
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 15:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lYtY6McG;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qlaI6TQ2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7BBD181086;
	Wed,  9 Dec 2026 15:31:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l4dOxAEX3FK5; Wed,  9 Dec 2026 15:31:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB0E48107C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796830317;
	b=neJMtRXInojNlmeJYDZLX1w87ymKsVfyS5RD9wz6USHPjo3zf7UqAKE+YTcALK73r09x
	 AxTdl9Khr5f6jekuVp8YEOlPS+Qyo2XXcBruUw0y552Ww/gxwFViR90BBDJGVxQ1WzJNi
	 tcC3j3N0fuxapI5MvURGJ5vnbFGhgYSl/WjQKoqnAOwUm0AstyFbyLDGM0JyZxwsKL9H6
	 Cci3HynQuaGFK7quzwTndBLZvz6Ft8jDEkRdIgJ9r8o6Drt/mx1Z80l53ETQ2ukN7ZGvO
	 b2jWPAcDZvoydcmrICZ/GC+KTeNMWEfD2ILAx+vaf374wJpjFKs5RrbLXCc92Xj5ulw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796830317;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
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
	bh=/QDxzRCXdOAnYN/hVU/6AW1alN5QgzO8PsKLoh0txws=;
	b=LFB0+fqDCI1kNfa5dgtEfBck6m+UdPpwU5T5K393gDtouSnQHC9t73j6fhgR+F5qfiSQ
	 Exs00MZlJ93Ghj2WctN8AvEcWfnMuWRYLmb5NaWVHyWRhmqW88jrd1ZY/aI75+HeGp7x5
	 2Q8mH0UJ7e5wXejR3+Ew0Est+47S4w6f/a8axfilLLusJS0wMURMH22M9pbMew3LL8Xy+
	 7WQsN92iNlA8skWsiqZy+AxcJt0KyiwtoTg8xx1lYiugHqU3kDYoinulfPBwYrJyy/2Dz
	 C4nqo2I1JopYxoszUE/oAy5cNlBx5RyiXFsvVYbbuzgAN8qdDOjr35k/TkCNO0ggOwg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796830317;
	bh=/QDxzRCXdOAnYN/hVU/6AW1alN5QgzO8PsKLoh0txws=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lYtY6McGGBCCWBuxPTYpg1hhfLWWeXEeL+sRS4bxnH//5EWKMJ95oTm8f3qZ6p9AH
	 yjT12cCQ4Hlf+WUyuAKwuU1T06LpCB4cidtH9ns7k37bI5v9f3Gw5iymo68Nz6Us6S
	 Cw/bbVEmPYWC0X940KlNxctiKP0IcWSnBnayQVLgxBU02LSgN2g2RtdM9/h/Ecfifw
	 JrSvNNwgF1H75bSldhnEiY5I/EQn5D9n7obdKsJswpIWl1And4JrhmhiTU8kevpbY+
	 z67vngtjAq+nj9k/CnmpW8YMs/M2b9v4X1q+hZlhdYo1prjYhGk+IdwgD2eU8iE2Z2
	 ys3gyMWrklMOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB0E48107C;
	Wed,  9 Dec 2026 15:31:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A0E462BD
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:31:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 86E3B4013B
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:31:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0-skqBy71OXN for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 15:31:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BF55D4013E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c001::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c001::2;
 helo=sj2pr03cu001.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=qlaI6TQ2
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazlp170120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c001::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BF55D4013E
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 15:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/QDxzRCXdOAnYN/hVU/6AW1alN5QgzO8PsKLoh0txws=;
 b=qlaI6TQ2H0n3VD6kX7jS1IM3/fkRUUYPVE9jsiophBfiz4ZvFlZ8OEbaXvvWdWvIgcoCPqXcvORxxioPNzUpRmXF79UWIm03YEjkXzk9E9ZV/ZjNdR8cnEXLju7gZW4cCxEGtI53z0RCJ9IRDHUgP50No4sRyuufdm6+BnZvQ70=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by PH7PR12MB6465.namprd12.prod.outlook.com (2603:10b6:510:1f7::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 15:31:44 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:31:44 +0000
Message-ID: <8f0fa334-9bb7-47b9-b36e-92654ce903da@amd.com>
Date: Wed, 9 Dec 2026 16:31:40 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] spi: xilinx_spi: Fix TX bus width check
To: Padmarao Begari <padmarao.begari@amd.com>, u-boot@lists.u-boot-project.org
Cc: git@amd.com, Tom Rini <trini@konsulko.com>,
 T Karthik Reddy <t.karthik.reddy@xilinx.com>
References: <20261125094755.4156910-1-padmarao.begari@amd.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <20261125094755.4156910-1-padmarao.begari@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0075.namprd03.prod.outlook.com
 (2603:10b6:a03:331::20) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|PH7PR12MB6465:EE_
X-MS-Office365-Filtering-Correlation-Id: 77b0d2a2-3f92-4787-0642-08df560987d6
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|261009223027099003|18002099003|22082099003|56012099006|261102123227099003|261022105027099003|261021123027099003|261028144727099003|261021121427099003|261026140227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 1j82NFMpk2SCMwPFu0skKXiNg4foEQGIKHW4FmpWaMSWiW7YlrasOt1O5+jtGfCouMI6EJxVs+sR28BNNa7TzBI/kHUkI1O8PwRiCT4oPxV04MNNTv25d2MW5AlNwnWvO1cfDzvT+WoyR3VUFauCzA28M0C71KJ0vV4yhuaKGhOAkomVzShkBRRRLu9WedyQoXtlJN1h65k5th/uV76JJTejiDfzvBIIcyE5Y2ivq0jLeiQz12L3HZwNc45dLDqlBE72XXYZ4e9NFJ6miVmGEdqUz0yvJJCBtXq1gaKYxe04Kk6kEwkngkdQXoxkjyLuwtYctmnBtggc6GOzU8GboJzlXcwDoOm/RkLqOPpCevUAHH6f7Tg86aEEKaofktEyI0b1/x64Vu/yo99aPu2KuskOnIV2sipIDQ3SJk2qC+NT5yK++MW5HTgzLX2CUsltEtyf91oBmio1kupMPVu0Spc7gN5Mxs+wu8tnpvaf+brPib6PrSjwFeUCtWuqJsVkXG4cFXm8tnSAbn6iAPWnYXZAEu2s2lEwjYTpq6Jumo/dbq2/Ci+27TyTk0QFPOyZc7OdAYEM5WU+x1GxlJAbel5zxx+dg/EpEG9sahDhGHb5ccbzvrm9g1qgYpqxsAZy2HDSIIOj9wIa+Sxw47HuY1hXyX7kMpTKIBxnFFgzSpU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261022105027099003)(261021123027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dk5DREhGN1daMEEvMUNvNXNYZG9FM2RJdDYrcVlNdFZHWXJVQU4yR1ZsRFlP?=
 =?utf-8?B?VDhnRkJVYjZ0SGtramRma3hSZmliS3I4YmxkZk51S3JlUDI3MUVPbmpuTHFt?=
 =?utf-8?B?dEFtNmEwY2p1bHhwNzQxTzExbXloYmxkMlN1Qjdxc0p2THN5YTcxaXYrMERo?=
 =?utf-8?B?RlNCZlB2SmxIUm5tdE5EbVppUFdZM1VUNzllWTlGUWh1ck5oUDVZK3JNMFgy?=
 =?utf-8?B?N25qZVkyWldOTU1RZXBYaDk1cG5lZzhCU0ZrSGJmQjRvenlMQU9TMXV1K09r?=
 =?utf-8?B?QWE5dmIrakJRenE2clFUOCtMdStqY2Y3K3orYkJMcXE3d0dPZE56V2wyMmlm?=
 =?utf-8?B?STZ3U0JZREttTGNrcjVSMVQ0clEvWUt2dld5N1FjeFRJR2dQZXNacmNWZ1lx?=
 =?utf-8?B?SGhpWVBGL0FBSWw1Z0U0N2IxYTBkWmxsbFdKUnhkdDdYMWxtM0NEdk9ndlhE?=
 =?utf-8?B?RW95RVJJT3dHanBraG9SaDk2U200aHllaHlmVzNSUmRBNDFPam56amtpV2wy?=
 =?utf-8?B?M3FuS0VRWlVFVkFDdHFYdUs5ekFqc1Y3T245dmorcmQvQWdHOVZESHFLdkxF?=
 =?utf-8?B?Kzg0SXJKU1JmclBiU0pIbW9hTkNwRVlNaXdJYW5DU0RLSXc2NkUvc2ZBQ0xS?=
 =?utf-8?B?YUlNNGU4OGFHS05uejJZWmQwMkErdUd2RThMZlRNb0I0OXl4WGZ0N1N5ZWxa?=
 =?utf-8?B?OHY2azV3dkFuSG95L1RXcjFmaDVjZjV3V2RZeFRWNm0zUytPY0NOeEEzNnlV?=
 =?utf-8?B?R2d1c3pVSHZZTUZKcFZoOFFVbnlKck1rYmUwZzcrNEx2aG4yUU9MUEhiYmRj?=
 =?utf-8?B?c0hZeEVXTEZFUTUwZjdORFhBakNQUmxvZlE3SnF6R21oS1lhd1JJTkFBQzNU?=
 =?utf-8?B?ak5ER2t4QVQzL1hCUk5sOEVXbHBQKzZybnRDU3Y2OGc1cytwY0J1N0tURDg3?=
 =?utf-8?B?WGV6ZllPZlJUdE5nTEtqNWZsamVUbWpONVAxbHpIMW9PQkJJUmdiZVp4RDNG?=
 =?utf-8?B?bzZsUi8ybUM5M0pyQ3hIRlRPYjVTVUhvRWhYZTYrWlZkbTMyWFE0ZmFSK1kz?=
 =?utf-8?B?VGtYeWFYMkQzRm05SmozclhxMnV3RnpnVXkyTTM1L0Y5T3E5MWl3cU54VVJo?=
 =?utf-8?B?a2w2bWltRjFNQ3lZSTRkL0hnM2EwREk5S1dYMmVvb2xjb3VlQ2RpWEZlRzhk?=
 =?utf-8?B?VjNjekkyTzBBeDZJYjcvOGJIMzN3ejRRcnlhRkhZd3hnV0IrZy85S293T00y?=
 =?utf-8?B?ckw3dWlsNi8yUlpwMUlqZ1piNEJFQTIveFVoa2wzbDhydnFXTmVBUFhMNVBJ?=
 =?utf-8?B?eC9hdzNiS0xTeDhaNzVpQ1hhVjF1OTBDMkNLSlRGUUQ3ZUt6K1RqdzEyTmRM?=
 =?utf-8?B?ZGZ0bi9Lb2twSE45dXp0THpYakdnRElGd3dOQVYyY0hGNWppWmZGeENXSlZB?=
 =?utf-8?B?QWNNL3l2VWZGcExTQjdXZEg5TG5aNmp3M1JNN2pMcUhlZmp0THVmWGlnWlND?=
 =?utf-8?B?c1JhbnREWjQ0Q3Z0SVA5MkxmczBiZmdCdVM2c1NVSTVVc2RPanQwdU5oQisw?=
 =?utf-8?B?aHJLUjJkUURmMm1VSUhFYWNmUlFWMWFCZWVVNTVFUUtzeUwrZ3JsdXZvYVhR?=
 =?utf-8?B?VUV5SXNDeDdtbHR6TzdYUEVtQk9PRjdkYjNXNWdEUjl2dndaVzFZazlnSjg4?=
 =?utf-8?B?N1YyVUJyeHJyS3h6M0FtRUJnVVhHV295TGwvbmsybUV4TnRSM2hGaG9sWEdU?=
 =?utf-8?B?K2RVRmFtcmROMEFPN0wzVDNlODYrTVNmaWl2ZUtqQ242RGF1emg4T0hYUVBQ?=
 =?utf-8?B?WWVQc3FnVEJsWW5jRVhpUjB1anpkTWd2Q1ZMcHpFZ3pJWDVvRkxOZ2R1cFZ0?=
 =?utf-8?B?cnk0c2ZiSlpmNGhFRDkxdk5Ka3psOE1jdkNxK3g3U1YvVEM2NHluSU1rd202?=
 =?utf-8?B?NUI2c0VMNGZFcGhqVXdYUytreDMxcTE3VHBnYXN4MWxkQWRITUhMRG52b3p0?=
 =?utf-8?B?RE0wb0gyT1QvZWdVQ21UbDZtekV6dnd2Q0JkaVgxY2k3VDU1UE5QSm9jR05L?=
 =?utf-8?B?cC9hNWN2YnphQS9GZUJUM2tUQjFROUtyS0ltV2NORXIvRFpNaVFxRWFMK2x6?=
 =?utf-8?B?dzFtbnpBckFNTnpLbVgzYnlEMGVuMGFwbHRkbThBUmRtWnpCaEhDckpIb3ZB?=
 =?utf-8?B?U1NDVlFwUEsrYkdxWnlIeFB4amVnZlU4ZGs3MDJSOEpzd2d5cDhPSzRhY1lX?=
 =?utf-8?B?Z0MwNGh6cDVMakFUOUFiL3BlOVlPZzJYM3hycXh6VEZhN3pYelB4YTZneGVY?=
 =?utf-8?B?eHN5NGVVV1AxM1R2QU9yTGo0cXphWG0zTllpSXA4SXJLK04yRDRIdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 77b0d2a2-3f92-4787-0642-08df560987d6
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:31:44.4347 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zEPmRTppWZIfPfz6/0nBTrCZHvFLMB9z+8njAdwWKyep5XcN4K6Yo7yOt4fkpt7X
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6465
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/25/26 10:47, Padmarao Begari wrote:
> xilinx_qspi_check_buswidth() checks only the RX bus width for all
> phases, so spi-tx-bus-width is ignored. With spi-tx-bus-width = <1>
> and spi-rx-bus-width = <4>, operations that send the address or data
> on four lines are still accepted.
> 
> Check the command, address and data out phases against the TX bus
> width, and the data in phase against the RX bus width. Keep checking
> the dummy phase against the RX bus width, as it carries no data.
> 
> Fixes: 557832bd8835 ("spi: xilinx_spi: Add support ops to axi qspi driver")
> Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
> ---
>   drivers/spi/xilinx_spi.c | 20 +++++++++++++-------
>   1 file changed, 13 insertions(+), 7 deletions(-)
Applied.
M
