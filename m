Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E5CF606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 16:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Wu5LCFGn;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TwUsBSNt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 306D3605E0;
	Mon, 30 Nov 2026 16:20:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s5bWg1UOL5jo; Mon, 30 Nov 2026 16:20:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0286460715
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796055608;
	b=HHG34eZMU6JuRRw9I7ytPtw1VNwI5GjPJL+X80viWXDs+roLo1WVyI7e0v9fPNniuqae
	 dWseKekiNTMkGAfeSbZBbIjQD+OgkaQTvQ6+vwqi64PTZBb/ecFuU6ATxc6ZSAFM/393e
	 B0zKtJzME0eP5yB7jpraFUK6lUj1Vexs2GhTlOt/sneTUDFcvBpNXV2Two5SRXCWkPDIW
	 Wjbou5JUQ2p2yrUlIvL/thiMxgby9IFO9mCj7nzlB60Q5ahF6Twu48Zbz6UW5RH9NWTr1
	 YzAM3fOBVotpBEmq5ixbxsziH3QRVbgAnGmHtZN44fU74XzZ6+o0vpcjcXA4leQCt3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796055608;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=SHp8y/CKo8rv0K65dp8NVjZ4+DY+wMLOeSaJk6LqQQ4=;
	b=lgCb3oJcDjmiqdXcc/1FiIxjrTzR3A/Etr/8CtccKXjd0r1Cujh6O9uJ2KwZ6uMKnGGg
	 EDnXmXIgRdAjYB0mfo/ZzYr9/kWbgI+5cvvzP1DcCBqeVrMKEgFjmZxKy3KYWOUoeW9dc
	 EQ47kxhWhYHvQoRjYgl4tTG/HbYkRDxhO7ydghWLu9PpwvIKInkMlSwdwLgWVBrzVpqQg
	 tQPuIzKGQ3/SZWLFEGheuWdkG0yO2Q+DIAahKfXUI/kWZT1SRsN/Wgp9taj+4WkzCHtV7
	 tXWWeq3gmIdmj0kUXrwnltkNNtUiSuUK4T9FWNB+nVRlP9qVtr/if8axt3T9j81889g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796055608;
	bh=SHp8y/CKo8rv0K65dp8NVjZ4+DY+wMLOeSaJk6LqQQ4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Wu5LCFGnpljcbmlKYI7pnRranIlJ8KxJP6UvWIlilTPL9Aas1nHSkkhx7Ai5Jfkdx
	 bn2Dwrj9BSxhK//DAQL2h+U/9N6MtWK8dp/qpceUWwZLPYvXSRiKA4YI6WDCSgKhGO
	 Km8zkzJ4DZeUiSYyzf09XzNbFB6/x+dekOat9sZsCp1JEEb6BMhnxKsum2r4WM0OYa
	 o064TjNFtp5fMwJjQCLWNDK3hgkIS2VagOIYEE+fldyNyLLtjHPVMq4cdnVFfnx3jk
	 zN0+/wfjCrTF/Hp+CDO3l+MpfjFv6HM432mKLVHugl3n7SiAYz3TyCNOjQO/xbjyhQ
	 e7HzQ+qmuzvPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0286460715;
	Mon, 30 Nov 2026 16:20:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 70A84712
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:20:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5609E4016D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:20:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g6eHI7zjCfFQ for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 16:20:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EF324402A9
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=40.107.208.61
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=40.107.208.61;
 helo=ph0pr06cu001.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=TwUsBSNt
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011061.outbound.protection.outlook.com [40.107.208.61])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EF324402A9
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 16:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SHp8y/CKo8rv0K65dp8NVjZ4+DY+wMLOeSaJk6LqQQ4=;
 b=TwUsBSNtPeYaQfBxJw/rX1N7fgxrTfH0gofZT6+pZnKwpDf99FjQL7LvwcbP1Hy7g/SeIhtHDRMZeecEmV7/74ohTvB1T7faOoMKEIOQjLZN7401wyiEN/HnTxbmj1xnecfaWM5jkO/PkeyWTykGQ1SYC98v66b/RIKNYqv72+0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by SA5PPFD911547FB.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::8e4) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 16:19:30 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 16:19:30 +0000
Message-ID: <15f9fe75-f2e7-4fa6-befc-2ba628d6a49d@amd.com>
Date: Mon, 30 Nov 2026 17:19:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm: zynq: Add missing handoff script to XSA flow
To: Sune Brian <briansune@gmail.com>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
References: <20261112061704.357241-1-briansune@gmail.com>
 <1c755e18-e79b-45f5-9eab-3f0a2d77aba8@amd.com>
 <CAN7C2SD1-32KmrHouwF-aSspvgomCnynB4hnuUHsVZx_VT+_Pw@mail.gmail.com>
 <d5622a2c-959b-444d-bc05-6c8713716bdf@amd.com>
 <CAN7C2SDjuDsN5Y1SuMPq1oKvgu24jih6A0DtBTu2wRA+QdWwKw@mail.gmail.com>
 <55ce4d1e-d0cf-478e-bde1-90e3a17592e8@amd.com>
 <CAN7C2SCYnNK82fp9wk0sQpPip63EgOLiVVju9pE2sWkhN3ps+A@mail.gmail.com>
 <472c3ce9-94e3-4d04-bc30-646e34ea38e9@amd.com>
 <CAN7C2SBacPjuEKzunJ1JRfa=YvE+KZGt-Kw9OctvHxS4Krjmcw@mail.gmail.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <CAN7C2SBacPjuEKzunJ1JRfa=YvE+KZGt-Kw9OctvHxS4Krjmcw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1P189CA0008.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:802:2a::21) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|SA5PPFD911547FB:EE_
X-MS-Office365-Filtering-Correlation-Id: e5a6788d-272e-464a-2538-08df4efdb5f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|10067099003|56012099006|11063799006|261021123027099003|261021121427099003|261021135927099003|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261009223027099003|261028144727099003|261102123227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: Z+CVsKZBdAIt+Z/jwLYrgz44vs0RtiyCp6VFnDKle63tUSfpfgLqs1LsH/+9cSMJGJTSqq/LcDzZ/HGY6VUTptq05E7lZBHLdS3vcp+ZbZpe3wVw9//T7IJe3fmJCBJcTYEB81a+Cu90c1Jarn/VUoZnW0A8Y2HK62/HCEpwf5JsthHv/QeCNE93+5zaAzCxdD6UgBJ2hQtNVyUTt9g+n8dZJbH7Czlx/3sQexbQO3o3+HIy7lN3WBN9wZ9qWb3uFm7JrJ9iyCXUtyLOqKcRsxRg9JGBPnj/Z2CYxZ5MpZeQWYwhMzqvmoH5akcUYYYUqp2S4LNPsT78b9d8H96/QeG13aCCL7ngcz0ZIViDsTmS2xjrEzrgOJsKgn7Vrk1gLEaQgObLb9TeJfp8gtIBJT0y+N7BFZGuDRFDsjRzocIWJSYCWbAyYXzlFXdrgzFAGccNBI2ozu6VY9VLacdcS1g7n5D/lxj3Bfv5GSjPtm8CR5Z5ObroQzp9H48vAWLzerurNUtX33L7VwqRj6AncakxvUmnl53z3jqIdor4jRI2DORC5X14wKszh+8ndRlh5JKU3CCUplkyNS13WJYCxinz+65h72ZjjqXGqKSCYeOxU7zVlQAMTYJrepLStJ10
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(11063799006)(261021123027099003)(261021121427099003)(261021135927099003)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bVZVcWxORTBjMC9NQXNqRk5mS0FSYnN2RFpiMGo2WDNXMllvczgrUHEzbEJq?=
 =?utf-8?B?a3RlRnNjcWZZN1MyaDMyczlrZit5SDNpSDBmc0dqMklpS3U3TnVQWUZENkVE?=
 =?utf-8?B?cnhzZ2ZUbm1mV0RveWxXdzYyWFljMHFzdStVVklsK1RVS2N4UDMvMFpYZUM3?=
 =?utf-8?B?eU9qd0hHMWpTSWtwdVdWZWRCbXpiOTlKa1BGbXoyNC9sQkNwSWZERDRPbEhQ?=
 =?utf-8?B?ZjR1VEZEaDlWZnFGRk5PeXIxa2tiUmJYZjlxMXFwRExhOGVjZ0VoYWZveEVi?=
 =?utf-8?B?aVY1a0NyaEpDRUNMbGhtdDRCY282L0doWWJEQlIzN3J5bkMyMWRURE5ONVJy?=
 =?utf-8?B?aEY0SjlyVFdUUzV4dGxmTVZSWmZIQlFNelg2TUpnODJwc3BxL29obFBnWEh1?=
 =?utf-8?B?d2I0Y3hjc25CN3VUVEZBSDBGTVpLYWZ1K0hCcDZxakZEVXp1clpvUi90aFln?=
 =?utf-8?B?VVlCWENQZm9KTkxuK2htZi9DK0N5MmU2T0x2Rzg2MW9hOENBM21vVHY0RDQx?=
 =?utf-8?B?elZJaWFZVWYxZWhhTG81TllvTFYraDJHd3JBVGZsWGNKMGFoS3RPa0tpaCt6?=
 =?utf-8?B?azhuT3UzWkZjVDFBSG53NmxORjNFTC9WMWpOb0pDUXhlSWQ5bndsTTN2L01T?=
 =?utf-8?B?Q2ZaRmY0R3dmN0ZqV0VyTU8zRFNJZ1JjY0JjK2ttTzVtWkhlZzVNOGJ0d0h5?=
 =?utf-8?B?Z2g2WlM2YTE0NVBnYWZaU0ZiQnlyM1dPNnRuTVU0bU1kdGVWblpIZnBwUWVO?=
 =?utf-8?B?YWdkYm1SWXpidlZZdHZmM0lEKzlpeHpnMXpOTHF0dnRHTmk4N1Q2NXZ3OTZS?=
 =?utf-8?B?bHh6NmUrU2lJeW5zcEIxNmxpWmNEeUdkY3FOR21jR2RjVFgyL1RCamxYUWI1?=
 =?utf-8?B?SHAvdUdkeFRuM2o5UktDcHdNMTV3cVZhUnVPRDVCYW8wcUFqc1pQODVuaWJr?=
 =?utf-8?B?RHdnd2s5UDJhNm1PNmRjdjRrQmlxTUJrYUsxbjFPR1BtMzQ2ZndmamNYVmlT?=
 =?utf-8?B?QlNvaXZTanVCTmkzY1VPOWN1SytzTTJ2WUVZa3pmYUlDUVJ6V3U0ZFBmWEVs?=
 =?utf-8?B?TzVUUzkxTDBsam5OU0dKMFVwTWNVNkcxYmhvOXBPb29VK2lSTy9nMFFXbzF4?=
 =?utf-8?B?cGpXMks0MnQzZ29GRDNZNWRXK3RwQ0dwT01JYlVvekUxNmN1Y2hKd2RUeXV0?=
 =?utf-8?B?dGRGVEtock5WdWZEcXFVVGZZWklJRWNRQ1VpRjRGcHFhcEFhb0JpNHE3K2lp?=
 =?utf-8?B?RDVpQW80VUdyeFZjbWdZUFRvODZpQ0lCaExDTURIK3JBcVJYY3ZPbUZwNC92?=
 =?utf-8?B?U09FMHZaYVRIV3RBV0lxUGgxNnRQM1g5NWxUb1VScXZ3WFd2c3BzdHYyM3hG?=
 =?utf-8?B?SHlVbDhZT0ZpZm8zc2dCTXUvTXk0Z09Ybk9abzg1bWF0dklWOE5GNWZ1b1lK?=
 =?utf-8?B?YU1FRjdGR1duY3AyZ1JmNGZ5WUMrT1NqK0dJdlg0elBwOGlFdUZPRlJkTk5W?=
 =?utf-8?B?ZW9iRnNWVHhCVDROamlvZnRaR3JVN0ZtU01WQUVCWFhBU0JaRThYM0EvcE81?=
 =?utf-8?B?MnVyNjQ2M3pscUJXMDZoaGtZd2VxRUxUbW1aS2thZkhPVjBuOFQrdlE0cFRq?=
 =?utf-8?B?S256WVg0dU5ybVZZd2hwZklKYU52T1N4V2I5OEwwa21vb3BST21nQlVxV1VP?=
 =?utf-8?B?VkpNajV2Q1YxRUtlbEVmbmFNYlJRMmhNSDE5QUMvNk02aC95UWswaUhnUG9R?=
 =?utf-8?B?NmEyU0JoUHlvVHVRdWM5ZkxlMXUzRHVlY3F6ZGpKZTl3citrNXY4VmZNNWZP?=
 =?utf-8?B?YXo1Y1pZbTFMRkF1YzFURFBLYzNGMm85Vk9YeHZFOXVpUGhZUk52MHdZb0lx?=
 =?utf-8?B?cGdpaTBkeWpjUzJZVy9aRFJIWFlnM1JKL1V3QnNCU3BtbW5MUjhpanRTS1hB?=
 =?utf-8?B?TFVXeEdObnB1NGRUZTNDYUEzeVp6NzU0dWJqa0lYSDU1UElycFVMZXJJMjJt?=
 =?utf-8?B?SkhUZTdJYldhV2dIcWpNWmNsc2x2WGYxQkRTTjYyQlUyOWFrVGEwV2Y5WS9z?=
 =?utf-8?B?RkFNYmYvYmVWRlVvdWNrc2xmUkF2WGdQZkJGY0NVL1BoTnZsZHZKMU5Oc2dU?=
 =?utf-8?B?azVzWWx2bEhzLzlZVDYwZGp6eTkrUnExWkhyZHNDVHZxNDJwYkI5L0t5MDZG?=
 =?utf-8?B?WitRVGdKczhNRmRvSFkxYnQwdmlUWTFtN0lvSUhFS0xiQkdPS0xzNC9tTko3?=
 =?utf-8?B?ZVEzb3pndnBRajYvMWdCdjM0QlBpUjNvZm13OFZqd3Y5Vm9PN2ZDalV0Vy85?=
 =?utf-8?B?K2h4anNBSUZ2THdnNUowOFFSUjdrbFRJMUw3c2tOUHl5bEhUQXJpdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e5a6788d-272e-464a-2538-08df4efdb5f9
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:19:30.0608 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fqkkaO2mfXfPYN29i4ffmGWCy+0U29Uvlp1Mtrt3+eLqx9FEEjv0tW+uZEG5jqKE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPFD911547FB
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/26 16:38, Sune Brian wrote:
> On Mon, Nov 30, 2026 at 11:14 PM Michal Simek <michal.simek@amd.com> wrote:
>>
>>>>> Meantime the default setup can be a template for guidance but
>>>>> customization is still a priority and config.mk is what's built for.
>>>>>
>>>>> I think my comments concluded here and if it is still not what the
>>>>> maintainer feels it should be I am willing to turn this down and pass
>>>>> on.
>>>>> Where the patch history aka mailing will be kept and further-wise it
>>>>> can be reference or reuse somehow.
>>>> Extracting two files from zip and copying to expected folder is only one step.
>>>> (And coding style of that files is horrible too).
>>>> You likely need also different DT, bitstream handling, etc.
>>>
>>
>> First of all. You sent me private email off mailing list and I have spent my
>> time to reply to it. After it you reply to this email and CC public mailing list.
> 
> I think there is a misunderstanding here.
> The entire mailing should always show to the public as being private
> restricted others to trace what is happening.
> There might be mispress on replies during the replies.

Look at this.

https://lore.kernel.org/u-boot/CAN7C2SBacPjuEKzunJ1JRfa=YvE+KZGt-Kw9OctvHxS4Krjmcw@mail.gmail.com/T/#t


>>
>>
>>> I would like to correct this DT itself is board based + user config
>>> requirement under u-boot phase.
>>> Which means it requires a template and under the prepare phase users
>>> manually configurations.
>>> This phase user may also have predefined USB or other i2c SPI devices
>>> that require manually configuring.
>>> So there is no possible automation in these bases !
>>> Meantime if early bitstream configuration is required boot.scr would
>>> also be required under the u-boot phase not SPL.
>>> So as such the bitstream handoff also requires the user to place under
>>> FAT which all these are not placed under the u-boot trunk but a
>>> partition media.
>>> As such your arguments have failed completely.
>>> xxx.bit ->FAT / NOR FLASH
>>> boot.scr ->FAT / NOR FLASH or even without boot.scr but env
>>> Both boot.bin and u-boot.img as well must be packed by user or a tool
>>> in u-boot yet this still requests the user to define the media sd
>>> card.
>>> When coming to QSPI-Flash this even requires an on board transfer /
>>> programmer to bridge which even not what u-boot should handle.
>>
>> I am reading it as you agree that there is more configuration required to setup
>> things properly.
>>
>>> At the end u-boot only requires 1 file from XSA to set up the proper
>>> system like DDR2/DDR3 osc freq. BUSs etc
>>
>> And device-tree.
>>
>>> I am terribly sorry to hear that the flexibility is not available to
>>> all u-boot users on ZYNQ 7000.
>>
>> If you think that users should be aware what they should be doing please update
>> documentation.
>>
>> If you want to have all in one solution use distributions/tools like EDF,
>> Buildroot or whatever else you like. This thread is about the ps7_init file, so
>> you clearly understand how to configure SPL. Two files from the XSA are needed
>> to make it work. If documentation is missing something, feel free to send a
>> patch to improve it.
> 
> Try to see if any thing I can do, but at this point I am okay you're
> okay everyone is okay GREAT~
> 
>>
>>> I am also 100% not convinced how generic it is possible on current
>>> "ps7_init_gpl.c" when dual MMC or ULPI or ETH is restricted on limited
>>> MIO when different setup for ZYNQ7000 series.
>>> However I am still okay that maintainer biases =]
>>> While it is well known, maintainers had the highest rights to pass or
>>> hold patches and sometime it may not require any reasoning =]
>> Please keep the discussion technical and avoid sarcasm. doc/CONTRIBUTE.rst asks
>> for respectful exchanges.
> 
> I am never sarcastic, which is a fact that maintainers do have their
> own biases on how patches should go.
> Which is worth pointing out again and again =]
> Adding a smile symbol means not being respectful???
> I am terribly sorry if you feel any sarcasm.
> 
> Again I am okay with your final decision =]
Take a look at this one.

commit 6da4f67ad09cd8b311d77b2b04e557b7ef65b56c
Author:     Luca Ceresoli <luca@lucaceresoli.net>
AuthorDate: Fri Jun 22 12:40:16 2018 +0200
Commit:     Michal Simek <michal.simek@amd.com>
CommitDate: Thu Jul 19 10:49:53 2018 +0200

     arm/arm64: zynq/zynqmp: pass the PS init file as a kconfig variable

     U-Boot needs to link ps7_init_gpl.c on Zynq or psu_init_gpl.c on
     ZynqMP (PS init for short). The current logic to locate this file for
     both platforms is:

      1. if a board-specific file exists in
         board/xilinx/zynq[mp]/$(CONFIG_DEFAULT_DEVICE_TREE)/ps?_init_gpl.c
         then use it
      2. otherwise use board/xilinx/zynq/ps?_init_gpl.c

     In the latter case the file does not exist in the U-Boot sources and
     must be copied in the source tree from the outside before starting the
     build. This is typical when it is generated from Xilinx tools while
     developing a custom hardware. However making sure that a
     board-specific file is _not_ found (and used) requires some trickery
     such as removing or overwriting all PS init files (e.g.: the current
     meta-xilinx yocto layer).

     This generates a few problems:

      * if the source tree is shared among different out-of-tree builds,
        they will pollute (and potentially corrupt) each other
      * the source tree cannot be read-only
      * any buildsystem must add a command to copy the PS init file binary
      * overwriting or deleting files in the source tree is ugly as hell

     Simplify usage by allowing to pass the path to the desired PS init
     file in kconfig variable XILINX_PS_INIT_FILE. It can be an absolute
     path or relative to $(srctree). If the variable is set, the
     user-specified file will always be used without being copied
     around. If the the variable is left empty, for backward compatibility
     fall back to the old behaviour.

     Since the issue is the same for Zynq and ZynqMP, add one kconfig
     variable in a common place and use it for both.

     Also use the new kconfig help text to document all the ways to give
     U-Boot the PS init file.

     Build-tested with all combinations of:
      - platform: zynq or zynqmp
      - PS init file: from XILINX_PS_INIT_FILE (absolute, relative path,
        non-existing), in-tree board-specific, in board/xilinx/zynq[mp]/
      - building in-tree, in subdir, in other directory

     Signed-off-by: Luca Ceresoli <luca@lucaceresoli.net>
     Cc: Albert Aribaud <albert.u.boot@aribaud.net>
     Cc: Michal Simek <michal.simek@xilinx.com>
     Cc: Nathan Rossi <nathan@nathanrossi.com>
     Signed-off-by: Michal Simek <michal.simek@xilinx.com>

Thanks,
Michal
