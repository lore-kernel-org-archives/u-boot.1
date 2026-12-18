Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E2DB606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=asPH8b1Z;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4wvjOBNQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F0E5C4104B;
	Fri, 18 Dec 2026 09:27:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FihJVrW_bYfV; Fri, 18 Dec 2026 09:27:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D7A4640D45
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797586029;
	b=HfOmHYDNKPdfvqT2xThzKeKQwluV7wsZvKAelAoQCTETvJtfO5ulYAoMt/pi7s0SHIj+
	 vxpM6l6d8UND5lTw2EKQ7pVdc5bs1nBjgoLJ30E+Fztt4pHOmDLyvpARWXSvw5RQGPssH
	 9ud8dAyeSo8MMfNNBiMReV4n6lTF7uPX/IWRd5wOFEqQlGrKc0ALCrtF8Cld2Q47nna22
	 Uefe5XC5vqcLXPp7tEq+ls3auDQTsJ8CSL20m+4mDQ1P0Th9e0vlLLMl+Kk+6Wo4pV+p8
	 K0Ayp8cOyTZ9Xq5bdX7Wr6z4ZhQewDMxzFp34RdvmciJ2s2DxEgvUVg+boVeBsNBcfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797586029;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=KnfesxO4WDd3t0UeeiIfqOi9vHQLGgmgoYXFPYtV2Xo=;
	b=Pd/fgqtZFr1a1o290JbMuu2/KMF2IiS4e+qnaynegk7Uhe6qtr8j/9hQzRoySn9vffgJ
	 ae8A7pMRvuj21Uw0XjutIKovlHiUjJKvf784D4+1GRavnWvGeMq75xxPX9j/mDKlcCv9q
	 dsb/LrqTdLRclcg9tdpka/lPtmBFbW+h+piaYZt4Dc3jIunjNHmlUyvvwmlgBGTvgMncW
	 k7rZ2PkJ14kqNwwE2ruFKK+XvadX78AoVg8KGeC1MoMUOXzcKHLBsGj/eurB2Nf5gxS6q
	 8Iq+TYDqkTgwGQh8HdPOwfV9blI6fyoOqu2debiy53QHc905Md6HL/vr3bNHCIoFNkg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797586029;
	bh=KnfesxO4WDd3t0UeeiIfqOi9vHQLGgmgoYXFPYtV2Xo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=asPH8b1ZUTX2pzCiUDsiL4einWn+yTkiKzRnhNzg3UduRn17JUbe6fiPtykLOndW0
	 pyPB1414B6QZxENj4iV44gi0zxBU01RHJWC9HIDToMS7Imn8zOnnwFZN4vDrbkYG0i
	 /LcmyLu2sbjfdm5xjbCeTximEQfkIFibbnD0lr2QjFPYFKrxFZ6madis/qcYt9GvOv
	 8MkCkNZ5F5GC5Osf4XGrRl8vV+SWeYnD8PlHSk6dBy/rZUvxOoVjbAYqeyEc61McY5
	 4lWNSyQ7gWIg1wvNQnC9gONQsTHPnFmavL+7qV1PoNS4Su9+dX1v4svbkZBCIN3uu4
	 wPoOFi6AUK98Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D7A4640D45;
	Fri, 18 Dec 2026 09:27:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 995DBF3
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:27:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8AD27606C6
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:27:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lRQB8EErJ9kJ for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:27:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 917A5606DA
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c105::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c105::5;
 helo=ch5pr02cu005.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=4wvjOBNQ
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c105::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 917A5606DA
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KnfesxO4WDd3t0UeeiIfqOi9vHQLGgmgoYXFPYtV2Xo=;
 b=4wvjOBNQymDo8cXyX2uqSyPjkh1H+2oiW0n//0Jfvo15kdvIt9QDwaIJ09tyLUAFTxfFq1Mxpd7iMTGOASFrCDNRnriJHi2zo0tmDIkwVjjehsDB6IMKTAkF2pYHkhW0+hNotpsySHtlngZumVC2j0XponXKOH2TX+bz0xGaHBc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by IA1PR12MB6042.namprd12.prod.outlook.com (2603:10b6:208:3d6::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 09:27:02 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 09:27:02 +0000
Message-ID: <161574df-fa4f-42a4-a561-eb88d23d40a9@amd.com>
Date: Fri, 18 Dec 2026 10:26:58 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/7] zynq: rsa: fix the boot image verifier
To: Andrea Scian <andrea.scian@dave.eu>,
 Siva Durga Prasad Paladugu <siva.durga.prasad.paladugu@amd.com>,
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>
References: <20261119-b4-zynq-rsa-v1-0-62ed5f983d1e@dave.eu>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
In-Reply-To: <20261119-b4-zynq-rsa-v1-0-62ed5f983d1e@dave.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0179.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::34) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|IA1PR12MB6042:EE_
X-MS-Office365-Filtering-Correlation-Id: ca4f8aeb-ff4a-4464-ea7c-08df5ce912f3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261022115727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: NtPSY3N13hFsQAq4eoyrW1rqsRI4Tgsp7kRfpTVbjPxMDcgie1St2hUX2NlSl0eiHyU1xEw4mucmulNxoVQePA3FcxijxfF11bQR9livKHtcR2ZPwulCEJlSKRuY+XFVdpLGVvXeHojJUpKGQd8GXAvHn8ayh3MSTnNvMYB2s/tAifCSc6RdteCk+4qi8qiWeTKsQNWUqyjpWakDzDW5NcuhsnANQv8yAnjyl6kr1C2+sCdvOkK9eD6WKLorVoh4WWCq2RXP19KqTk31exPSxmdcKXql8XQJo5I+fqkGozMOe0g4a7s0Ii2rL6yI5N547bldSyDREQb19FIBZ1l+aQ68e1g+tR+v4oDCehnuMZPt9nJanj0ETnBbuBD/L7ire1BwA4Nvb4VI1TJNyoHWsL8nguKOtjDFmJ7U4pqTPdCKfN+bzse1gWVnvA+HthcYLBX405OghRaWV/ngKGr11kTBQFlzg0woL6g/RzcG/zySQ5rsghAT8nbhybPwpaCvwFBBvwGIGEVyyy6QQrcJeea3RCLtoN+VLZS7oJbNcqu1ACaBcEUowh6zKEVZPRBdj8NG/nkB9qvZSBvu6RIwo8bbnwfWz/nbLLnivFTcL44AuY7WwvzzMHVucBsJ21I5uly+Y2HlA99EXQdy3cZPGS4+7oEmgqP0VOvt7sNoQE0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022115727099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WjVqTEJxWWlNaDh3Y2pPWHR5TVJEVDNvN0UxdGREZmpIVzVObFRKSFVXbVZY?=
 =?utf-8?B?OGRRMitRSkk3b1ZPNUs0Ymw2Ti9UVXp0NkdEamd5OXJkWlhGUWg3am9MQmRu?=
 =?utf-8?B?RThoc3ExdklkaGhvdDAraDVBWFBwS3FEaDJmeGxCNHpPUVVvZk1KNkt4VmNw?=
 =?utf-8?B?ZWxRYUNBcDRVMVVHS2NTRVBqUzdvNHFoMU5VcERxalk3Z0o0UnR5SjFaTUJ4?=
 =?utf-8?B?N0hNVlI0M1pvZ3pUcGhKT1JicXZKY0FoQkpPZHo4QzNRbzBDd2wrdE1RME5a?=
 =?utf-8?B?UlV6VzJ0cFgvUWQvYllLbkZENVNBeVBiY3Jtb2dNQk5rUTJRUGFnUVhMZWli?=
 =?utf-8?B?aVNwZzM4aWlMNzJHek1zNU1hVjU3OTZZckhmc1RuNk1Ib0grOW1DakR2RGdY?=
 =?utf-8?B?U2JqZURYUUc0WW5ra0FRbTUrdld1MVp5cGhHd25xSFVNa0xFdmx6OTUzVDdv?=
 =?utf-8?B?SVFmY0tKdjd6MzZ6dFZEa1lSaUUvcDdNSDQydkV1YmNMZFFTaFc3Q3NsdmZS?=
 =?utf-8?B?cVpuL1BrVEU5UEFweHB0T3RzWGVnUHhiZkNTYzFWak9HaldPYU9GS0VJMmd1?=
 =?utf-8?B?SStVSDBVeitlMTVmMEM1UDI4My9BZXFzUnN6Yk5RcjFFY29mUGRJK1F3ak1h?=
 =?utf-8?B?NVZVNFBiblZWYzFyc2VlZEk2K3ZaSlAxcitTR09KYTFrVXJ4RU9ZN1luS291?=
 =?utf-8?B?aFJ1UUt0VkZmNmhyU21nZVpiUlpObG00Z1FybTRZQ2VBOEZoc3R6eUxUMThs?=
 =?utf-8?B?dHhMSHBMTUxXNndGM2lxYTU4ZXFnQWprb1M4T29jdHhPbTJLdVJtTjJVcVpN?=
 =?utf-8?B?bEFwS25oQWZOdWJITnZuYUdpYnE4Rm9HZmNkK2ZoZ1p1Mk8xbnRaSDlBNHQy?=
 =?utf-8?B?SHNVUDIyUXNrNEZ4MzVhaDFQME5QR3h0YUNISHZNLy8vZldOSHR6YWZKais2?=
 =?utf-8?B?UTg1V1RvOWRWSjArczdIY2ZNQ3pZZ0tCMkhEZ0d0VlUvZGVCNDd0TFlUVk5q?=
 =?utf-8?B?bFBPa0VDT1NFSDYzZCthUklqRUhQZ0JlQlM0d2F4TkpqeStwSFV2bWdTaWo1?=
 =?utf-8?B?eWhPdU1GM1pVQ1g1a1RFcW9JcWhzTDcxSW1QZzdPZHRpN29OcGlyRmZ6SXdV?=
 =?utf-8?B?WjBiaGcrNlEzdnpqRGQ0Mis3ZnM0N1l5RFZLRStaZ01WbW9pWFRlQXhORDhq?=
 =?utf-8?B?OWtZQTh3WXF3L2ZjcC8vQi9vTVkrMkRhNSs3cEgvL1lidjEzNytwMEc5NEFX?=
 =?utf-8?B?ZHltNEZGTnBXS29YUkY0ODFpZ1V0UTc1UlFPWE9sa2plYzZuc1ZpL1ZDTjh3?=
 =?utf-8?B?a09oaWNNc1NMTzQ3blNnRjViUXptd2VHdXZQQ21kUjZrWnRUaGQwUisvUkJ1?=
 =?utf-8?B?RE1IcVlwVTQ2T1p3UGpsVEhsNmVLSWFTdDFwK0N3c3EycVNMUnA3SFZPWG1C?=
 =?utf-8?B?Q2pSRkJDU05WTjJueHZnQlF5UnhyL1B2Z1JObFJ3WXpGSGwzbDdQbStIZ2lG?=
 =?utf-8?B?TlMxRXZTOURjVCtTc0ROR3E4djZiQUp2THpHQ2tZK0xPaS95OEFZSUNsb0N4?=
 =?utf-8?B?NzQ1MFVSaC9tZkxOa1BadVdxUW1ZQmhQMUpsN1huVW14RnlBN2xGTWFzdm8x?=
 =?utf-8?B?eUpKL1dZZGxoanBBM2RFNHBBaUF4ZHRXK3ZFTEZHb1h0QkZIQ0RqZ0dSQlM0?=
 =?utf-8?B?NEg4YUhaV0xJVHFRT01OT1ZKWmxiV3ByZ25rcnlQRHRWVlJTNEdlWlNtdDdD?=
 =?utf-8?B?Q2dDVDlsOFIxOUVHQ0k4dHRxMjN4RGVmM3ZBTUJGWEZ4OGRwS01abXBTWGJZ?=
 =?utf-8?B?Z3dPWjNxbFFKYnRKS3BkMmRmZU1PRURDR2szdC9WR0pVNlpiOEs0VjdzcklD?=
 =?utf-8?B?L1U4L2hYNGVGSEZER05sNTVaMFlhcE9VNDZ1WWpiaVJScDM5NzhNSXVBZFR0?=
 =?utf-8?B?RFVxM05CS1B2R2NiR2pIQ2VMQ1dTYTk4aHRZZHh6aGxYTUZqT3B4ZVUybFB6?=
 =?utf-8?B?ZmFXSmc0NFBIVHZ3TmY0YmxGVHJYMGlNMVNVTndBQzZFU3VKR0pJYmVScll6?=
 =?utf-8?B?dVlmUFZSeVNaVjcxOUx0bXVUa1FCWUw4QWNMc0xzUFBFdytpazNCT3FyTHBW?=
 =?utf-8?B?cWhJdTg5UXZQMXc1MElWbDFJalRhanBjN3lxcHc0Rk1JVHNzTmhXM1dJQ2N4?=
 =?utf-8?B?VzRSTXgzS3JvUklMZUNocnhNdVVuTmFPbkM0d0tIbXEzc1ZReENlWnA1V0JC?=
 =?utf-8?B?TThsVmprajlLcnhkak5nMlVUdUdETTBYRDVxMGRnRzYzc2thZUtaZUNXc2lO?=
 =?utf-8?B?NE5iclpGeWIvMUwweW1UWFlmRmt5YXNwTmVHY1hQaGE1VzhoV1NBQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ca4f8aeb-ff4a-4464-ea7c-08df5ce912f3
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:27:02.6075 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gLKj2Zgnh63GB2J9hiVoKUCJiMXWhLanLo03slzFzfByiT/N6HTXUayAhMbr1W8r
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6042
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/19/26 16:15, Andrea Scian wrote:
> The zynq rsa command authenticates a Xilinx boot image against the
> Primary Public Key of the FSBL that the BootROM authenticated. On a
> Zynq-7000 with RSA_EN burned it is meant to accept only images signed
> with the device's own key. It accepts others, in several independent
> ways. One patch per defect:
> 
> 1. The SPK is verified with the PPK carried by the image itself, so any
>     key pair passes. Confirmed on hardware.
> 2. The PPK lookup in OCM is placed by the image's fsbl_len, unbounded:
>     it can be pointed into DDR, at the image, bypassing 1.
> 3. A partition with only an MD5 checksum is accepted next to signed ones.
> 4. The encrypted and checksum flags carry over from one partition to the
>     next.
> 5. The load-address check uses && for ||: any address above the start
>     of DDR passes, OCM included.
> 6. Partitions are copied before they are authenticated, and the copy can
>     land on U-Boot's own memory.
> 7. Success is returned when no partition was authenticated at all.
> 
> 1 and 2 together restore the trust anchor; 3 to 7 are independent.
> All are in the code since it was added in 2018 (37e3a36a5475).
> 
> Not addressed here:
> 
> - The anchor is the FSBL's certificate as it sits in OCM when the
>    command runs. 2 keeps the lookup inside OCM but fsbl_len still picks
>    the offset. Comparing the PPK with the eFUSE PPK hash would be a
>    stronger anchor, but U-Boot has no driver for the Zynq-7000 PS eFUSE
>    controller.
> - Partitions are still copied to their load address before they are
>    authenticated, and are left there if authentication fails. With 5
>    and 6 the copy can no longer reach memory U-Boot uses; a caller must
>    still check the return value before using the data.
> 
> Tested on an XC7Z020 with RSA_EN, the PPK hash and an AES key burned.
> The tested build was the series on v2027.01-rc2-137-g2f83ef8a7dd,
> together with local patches that do not touch the verifier (one of them
> adds a read-only command to the same file). Since then the series was
> rebased onto the current tree and patch 1 gained an alignment attribute;
> the object code of cmds.c is unchanged. A device-signed image boots;
> each of the following is rejected with a distinct error and a non-zero
> return, where the pre-series code accepted or mis-handled it: an image
> signed with a foreign key (1); an fsbl_len pointing out of OCM, and one
> crafted to wrap onto the image's own public key (2); a partition
> carrying only an MD5 checksum beside signed ones (4); an image with no
> uboot-owned partition (7); and a signed partition whose load address
> falls inside U-Boot's own reserved memory (5, 6).
> 
> These were reported privately to Tom and Michal first, who asked for
> them to go to the list directly.
> 
> Signed-off-by: Andrea Scian <andrea.scian@dave.eu>
> ---
> Andrea Scian (7):
>        zynq: rsa: verify the SPK against the PPK from OCM
>        zynq: rsa: keep the PPK lookup inside OCM
>        zynq: rsa: reject partitions that are not signed
>        zynq: rsa: reset the partition flags for each partition
>        zynq: rsa: fix the load-address bounds check
>        zynq: rsa: do not copy a partition over reserved memory
>        zynq: rsa: fail if no partition was authenticated
> 
>   board/xilinx/zynq/cmds.c | 156 +++++++++++++++++++++++++++++++++--------------
>   1 file changed, 111 insertions(+), 45 deletions(-)
> ---
> base-commit: f6e8f09ed39347359ebddd983b96993c78b4ec7d
> change-id: 20261119-b4-zynq-rsa-3f29b858a222
> 
> Best regards,

Applied.
M

