Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE25606A323
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 08:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KeSmlxuB;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mwZtwsiy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3CF8D40B97;
	Thu, 10 Dec 2026 08:08:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YsZGe_JBNwfi; Thu, 10 Dec 2026 08:08:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 807AE40B71
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796890082;
	b=WJ9q9WDB/zL1MHNUjmzaNMkjXwEtde07k8IjXlEXPZVjbn+SAenxhSKLi6pW378917Uu
	 783PJ1DXWODd3HzCxgqZ9AqTp2FrdFX5B/0kKFnH6p2slUh9p+RocmaEIcM+iLfahh0eT
	 m0QbHeMTKYRbT6SywfCEq7+IeiNS7Xyvv4c4LctJJQX6ThqtKV+KKMvgxMnRyLpLOgsAZ
	 5F2Y3eo3vfJjycNiaqc5WUXdxZ0P34utli2roo6lQ0IXUxtvYaDsM1rD2j5rcK317trXz
	 5d6fT0k7loH8u2eiNTUmA6/f8MAOI6RH0JL8VFYHbiectcZHQ0fsxebkcE4CJL8YW/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796890082;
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
	bh=HAz+jYItxgJQ23ZDIG6BPSC0Eokjf+7D8Tq2Oh7fJEI=;
	b=leSd9obGCiiMP5HjJ9chMrFFbawxGl81hxd6jvyN/77TdHJlAbvRNNOLcDx/5GRFZ3AG
	 TnEWamZK2Yh+q+kOBvHX9DrNc1c6g0K2ZjfhozcIR3pCAyEkkXyDbPXGtwB5KsgKAtLhZ
	 XRpEAzdN00QmoyKmSrSC2Vw+qhawN8sEUJhJplFztJoqwpJUM2pjDvThoaeWO8W1FI4to
	 I19udHsA9OizilSiV5EpPq+gZyqeUNJy4/XEcNdqfBl78V7z3xqBR0/V6rmhiLupk1cyG
	 ZrQtMqKSD9AO0XwaELPCe4Z84DDbqzIH9XmTWSpsWiPfAIpeqYVjAs9lsjkO3QwKBHQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796890082;
	bh=HAz+jYItxgJQ23ZDIG6BPSC0Eokjf+7D8Tq2Oh7fJEI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KeSmlxuBFU49rCopIiH74wUn+jJk1cRC5yZn2amB1G0RUc04f7yFohI+0yn1EAVu9
	 /GvaFEbiwEbZazFFX7bxj1nUKd2BF4/vpPoJU13gzv8mdXzDwJ26zlGjq3SkctIkWN
	 Qs9L+KxvEhWkY2nboxN8ZHYSewoTkTziQqv2xP4TjTx9Y8dwVzAlH+xmyUnHC4NnrF
	 KzyjUHs1JjTw97EqTqgJD0tMpET64aFYE+SErsQnksdwkrhc9yDDt792B0YpOYa6IZ
	 A1Sce71nGFtssLo4Ko0RoJHToHpl5FBf/zdp8g8T1CN4PpOd9DjAprTLR0eLtQdY4q
	 czi4TDpYmQ2SA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 807AE40B71;
	Thu, 10 Dec 2026 08:08:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 675871BF
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:08:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4D56E81EAC
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:08:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id enoaPG4HmRH9 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:07:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8365781EAA
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c107::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c107::3;
 helo=ph0pr06cu001.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=mwZtwsiy
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c107::3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8365781EAA
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HAz+jYItxgJQ23ZDIG6BPSC0Eokjf+7D8Tq2Oh7fJEI=;
 b=mwZtwsiy8yLED79F7RMNMm/Ly2HcOR6VfMjRtQd78B6YRtHcTcILh5KP4nRCsjP7trc77BRf3NdgcVdWPfpfKsXEjbYwOCEU3EU0jv8JyTPQOoHJ4y59AIEvycSXFv+fR0E6RbpCqXBURVhm4b8pxETGvcZ3SoJfIT+4BIx/NZ4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by IA1PR12MB7567.namprd12.prod.outlook.com (2603:10b6:208:42d::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 08:07:48 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 08:07:48 +0000
Message-ID: <37a236ae-9758-4206-aac8-0553405b5c1a@amd.com>
Date: Thu, 10 Dec 2026 09:07:44 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [UBOOT PATCH 0/2] Versal Premium Gen 2 CPM6 PCIe support updates
To: Pranav Sanwal <pranav.sanwal@amd.com>, u-boot@lists.u-boot-project.org
Cc: git@amd.com
References: <cover.1793351784.git.pranav.sanwal@amd.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <cover.1793351784.git.pranav.sanwal@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0203.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::28) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|IA1PR12MB7567:EE_
X-MS-Office365-Filtering-Correlation-Id: d6cf528a-d6c6-4f8c-b83c-08df5694adcd
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|10067099003|56012099006|261021121427099003|261028144727099003|261021123027099003|261022105027099003|261026140227099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: F/oka4bAzoQX1M+OMpbEjA+WMA2jSXD+iyUV4DZhNDc/4PPgk3e4PlkO9VmPeebSl5n4GsNaZmObYHhNE3B+5j6laBkSc5NmAmiQSJ0tQqdLfpTzcm+70byciEn+fgzvD1AHMbvQTrHwe0/kX5Aonso3earCDXus9PpeB3/rae8xJ+M6wXxarLH3EVewHM6zvGLY6E0NugKF4WY7Z5LV2EkfKojDCnUR8jNAgKiqZRZrp3CYhJYuS0MUnP8FO8ejyrV6a3PnF1r+gLZAHh6nIVqqc9Go7v1+qym/zKKmnT1WhVtAFvnfBfCzVCev4jWygGPMO0K+H3VP92i2GE+kWEyfDRtaEKfYoxbMykIUCcbssztU/87noYTOkZFkw7sruqM4U6e4DwLkFLlto/rMiOfLYcPbyGeexgMz8Gos7gobONqrUOVNH4hXXbS0fZJmR+7FWaHmA0ZDPmPeSrLEMxcO59DJcYr8ONqYqBHFkC/vCxACrdnkoKq5jXGIHFazEoxi1wq3c4jkPOxH13+sltCUM1dXPu/TO2sDm5XHcn0K4EMYhFgynb2J0Lxlpi3LzwCVM8r4eXDL+83EulJ4qGJmDvy8t6xjVKdgzvPD7emOtK9h6NMZrJz3AaRsttR7PM/2it8iMpXc8SK0NtFzoi49U3bSMKYRlG8F2qxPEHY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261021123027099003)(261022105027099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N3ZaRk1jcEY2NXpVMk15ZDVrUW9TZm83K0FxWFBjYkIrSXZmeDhOTHdaOXo3?=
 =?utf-8?B?ZHhVbGNSRkJjWTVYbE1ydXMzRXR0UVEyN1dKNHBmK2IwazBuRFNFN3B4c0w3?=
 =?utf-8?B?MUtIUkNrMEZjWEVxQlNWeWFwV25BUEZVVW8vd3Q3RXp6RE0zbVczRGEwZjh4?=
 =?utf-8?B?dVhhVWpCYnBWRHdZVWJOTG5Cd0Zaa0RpbE54SjVzcWp3YnZEc2NOZjcraTVI?=
 =?utf-8?B?QnlYVGNtc01na1NWb2RCcUk5aFUrdDVwT3hHYjRST2xxeHRpeCtic0RjRzZI?=
 =?utf-8?B?QmZQV2x4WWE3QkNSdUFrU0o3bGsyNlRjcHZRcytwRGczb0U4TjZRbWpiV25w?=
 =?utf-8?B?R3dPaTR1UmxQR29ySkFTcSszTFA4SjBlMEZJakhtL2tmQjJhQzR5Q2RiaHpX?=
 =?utf-8?B?eVoxZE1Bc3FlTWlqUllXczlpVXNHN1JGQ1IyMmJpUXZBeXFVYnBCU2MweFlM?=
 =?utf-8?B?d1M4LzhiSStnSlVzcWFoV0NFUnluTWwzQ0VtNVRhOE9zOFYrZXdMM1pkUUkr?=
 =?utf-8?B?cGhPbHU4S3NtWkN1Y2NqWU1jM1lBNVFWTHVLQVUzT3ZROGJMWFM0MUxmOExo?=
 =?utf-8?B?RThoeDJhWGNUN3ZLMnRnQzJ0MVFoaFE0UU1ZazQvbUFvRnNnN2JwWjFyUDVG?=
 =?utf-8?B?bWZxVHNvR3BndkhBd1VQLzl2cm5YMGUwYTE1WUJnL2JabVZKa3VGTnZtcndE?=
 =?utf-8?B?SStPSlJURDUvc3MzVHd2aGxkNTFEZlBXRzU0Qk9XYzdhYWtGV0VUR0t2MW9D?=
 =?utf-8?B?WDFBYytzWHNxWVdQWTJuTU1JNkR6cC9lck00bDJ0TmJVRWNHdWV4VGZyaS9W?=
 =?utf-8?B?WDlSTlhFQlV0Wm4vaUhydEgwanRiTENtNFRFdU8rMDdCN2s4a3JXTjl0Skti?=
 =?utf-8?B?MEpMZ2NZTExheVkrV2s0aEpZWFBhb3dXTWV4S01aeHgyeHBnMVBFaFlSY0xp?=
 =?utf-8?B?M2tPRnZVNzRobnVmZzlEd0ZZbm4rRk1ONWE5Y0xRelJrY1JyR3FqTkoxK2Vl?=
 =?utf-8?B?aTYvYjFER0VJWkZFSjlzMnVHVGp2WHE2OTF6Tm1jMHYxZUZDSC80YnZZaFpv?=
 =?utf-8?B?Tm5rUzc1enY4WXZOdnU0dEFZcEFrYlBBd3hxQlZycUtaeXA5Z1lENzNVRFRa?=
 =?utf-8?B?UlZuYWo1Y2tURnhiNjdSWVB1eVRkTVJXcmw4aWtSRjRpa081NDZpTTdaZ2Ez?=
 =?utf-8?B?cHhXN1h6U21BTE9FZ0NnUlE2aGdmOUFBQ3AzT09RMzNKcjlxTTk2K0toYU0z?=
 =?utf-8?B?R1dFTWhNRlFGaU1IL3FETzErdjA5M2l6UjVDUGsxU1ZNMGEza2FCcTNvWnZK?=
 =?utf-8?B?Q25WdmhVc1k3RWxHS0RHZmFDSzJkLzdtbVhOT3R0UDRzbm5xOTlVUXBSb3lM?=
 =?utf-8?B?RWlzSlZjNGRNaDc0eU05MWtmOE1RNXdnM1QyckFORnEvRmF0MHlyTTJSVFFN?=
 =?utf-8?B?WXdub3BaNnA5aHo1a3NrcytNRTJHOUFseXBzUmEza3Q3YXFPeUR2eG91bE5O?=
 =?utf-8?B?aWZJa0Yrd3NydXFMOVJqRnpWdUVpSUFqZUFYOUQvaUQyT0cyWlNnM1dGNnd6?=
 =?utf-8?B?YjBZUnR6cWd4Z2pUNzhXMVRpM29vT2lGQjBPY3RvNHVEMDlGVHh2OTE1LzFK?=
 =?utf-8?B?dGRmVHBvS09DRURHeXRlVm5QTjNOL252OEI5a1dpbTBCcWo1cHc3aFN0ZE5s?=
 =?utf-8?B?RFB4OXZJRWU2ZHZVWlZnZUNYaTdEQUE0R0orYTZGSnBGeEVkTEZ1TkVZczUx?=
 =?utf-8?B?MnZiQVFaRmcydy82UkVZSzNZOHNkTnRXeGdsbFpaRnIraDNCQXczTlVSNXQ4?=
 =?utf-8?B?dDh0cTFzeHRsQkVRZkFqbUp6ZUxzL0hNQm1HWVhRL0VPWHF5RktaSkxNSFoy?=
 =?utf-8?B?VlBaUDk4SFJGZ3ZDREYzUThBZHNHbjhYR1E5NjNHbkxkVnRvM2RFSVplODlq?=
 =?utf-8?B?d1gyZENyUFluSnNodHFscHEzT0pGdHRENXJTNUtZcHNTNm02Z3k4TjFzdzgr?=
 =?utf-8?B?TzIzd0hLWFZCSDNJWmVDQ1p3cHpsdjRzL1ZacDBoQmFlZkdwVjg4QWtldUpB?=
 =?utf-8?B?aEMrcXJkTktxQmN4ZWd6V3pZYlRNaExZUWl2bmJldVhjRVE2ZGI3cmVId1po?=
 =?utf-8?B?akFDa3Zoa1hHblh5b2lvZEcvejdTWVhuRUtLU2d6L1pNb3V3b055R2JLcnB5?=
 =?utf-8?B?Y3BPR09renhDVWErWW82VGxScGRTMCtwcEtLbk9weW5aRDRSUWpqYTJJYmVV?=
 =?utf-8?B?QkEydVRvSi9NTlZpZ1FyRXhPbjN3RzN6L1JOOVU3aTVoYThYcllhM3ZWdEdz?=
 =?utf-8?B?NTZ0dkVOTUE1cVJUUXRNa2xBTGpOT3ZaZ1lmYWtyUDMzL1R1em1qUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d6cf528a-d6c6-4f8c-b83c-08df5694adcd
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:07:48.2220 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T32Kv4O57j1R2v4WsoikEXFw5CKY2JWLSawQ5d5QpawfA1vpisZLtC1atFidcm+n
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB7567
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 08:11, Pranav Sanwal wrote:
> Map the CPM6 PCIe register regions for PCIE_DW_AMD and release the
> optional CPM6 controller reset before link training.
> 
> The reset takes effect with the series:
>    [U-BOOT PATCH v2 0/2] arm64: versal: dts: Add CPM6 controller 0 reset
> 
> CR-1286609
> Branch: master-next-test
> 
> Pranav Sanwal (2):
>    arm64: versal: Map PCIe 0x6/0x7 regions for PCIE_DW_AMD
>    pci: dw_amd: Release CPM6 controller reset before link training
> 
>   arch/arm/mach-versal/cpu.c |  4 ++--
>   drivers/pci/pcie_dw_amd.c  | 45 ++++++++++++++++++++++++++++++++++++++
>   2 files changed, 47 insertions(+), 2 deletions(-)
> 

Applied.
M
