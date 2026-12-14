Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629B9606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 18:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n+0YqIa8;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=f3A6Y8Cn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3B47780E9B;
	Mon, 14 Dec 2026 18:40:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RszJTNjFC3CS; Mon, 14 Dec 2026 18:40:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0666280E05
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797273613;
	b=iLcfbSN7Q18VFrr9FX0ohhta2/ffdzh+xCI7hfDAi5P3pcnSrObwQFgMLY1EMSIuGF3q
	 eXsYgufeNc/zGzyCWNQR2yXRHFkojVrM8rIgG/DQZaVVY6iTayIItV/LK/oz3UKKH2SRj
	 KJiTbD0vYl+TZgBT6x3C3fiAA6AnbLPRF2hh3/ijdn8g4ufWxoc53O0pJ+foGz9UZ6bDF
	 8na8aZat3/LODglcDkUWyABEmctUGM7p7upluwDtuMBttLRausadIVAoUf7bHNlpM5J/+
	 vpTZwdLvUN4oBQvWQ/qoLX15B4ta2QL5ez8IE/+0p6sjO22lZLbgNbq/Sf4y3RRXchg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797273613;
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
	bh=ykubPDijJlbr+2OyIwNaV1TlnHKP7rz7dBU8MLt4nu4=;
	b=U9TeB+TW1A+ecv7UKn1hQt7dEn1H2gA/cI07bR/ducLn0YH8MW+UybifgeHCXtc+z/Oh
	 7+26kNyUwCzYS67w0LzS6on72VcqrmqFnyOcLFiOU4rfmOu7nGz7WQrKqxK0LFtEJk8DE
	 9MO7SY6na8mal3e8Z/lFPGWP8GI8YLPYAr4cLzta+mK6xzLdpIBSgNQuisk1Jz16+Q1ve
	 86e5cf6mv/eKIN4oKHbo6lvSOb5/oLXaYTKSJ+LEEqFZmX25EzMDZrfi/JgNBFRpxKz8a
	 y7/hoVsAmo8+ZVJMiwdA5YajbDKpWWiFis+slIFhyzDT6QjhznpVGPxxZeI6P7g5rPw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797273613;
	bh=ykubPDijJlbr+2OyIwNaV1TlnHKP7rz7dBU8MLt4nu4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n+0YqIa8Dax4Xz6yL/0g0Ce96opi1voHgCynUKoFlvgkWqUNj1NAAweGhM3Wh2fAE
	 qyoejbEr/qRzBkk/xoPeecpNlS5GyIENDUFW2BI3DlQvTyXX71pTzi3mPWzsbS8eaD
	 6gaRWVSIrMD6R9YESTVXj2eK8+R5d2KLFnQi4/SDbxFGdZTqOIhJhaH6eoMaiF8wQl
	 2zB5y6mkSXOoEhuIKJ9JqHPVP5A666R3oaLEcC5BF7W0zEo4ErJ0cXUgB8LlHwFmcf
	 At4QlxPb5h3RuoADVl0HXeBX1e03FxU76xZpqZgxZyofmWNi9n1Ld6iDaOSgrg1mgo
	 bhT6Z190ftxHw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0666280E05;
	Mon, 14 Dec 2026 18:40:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 674304AB
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:40:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4401A60867
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:40:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rH513aDX7HA6 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 18:40:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 735EF605F1
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=f3A6Y8Cn
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 735EF605F1
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 18:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ykubPDijJlbr+2OyIwNaV1TlnHKP7rz7dBU8MLt4nu4=;
 b=f3A6Y8Cnv3iQqBrmffPxZpxRLP9QHyhbcJvpuD9FXIh95anWgzAn4bQBHJxPQ+BVbh7j0y3UoJ4bbE/0mPkMHw5P7ilk1BrsgGf45lHuF1/XhckDZ8/8MDE95t3oy0CDUYKvPFOuJ3T/x3sI+klnVOqjRuygAQmxtrnK70twHbo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by DU2PR04MB8824.eurprd04.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 18:40:04 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 18:40:04 +0000
Message-ID: <02f2ac16-6b4e-4b93-86f7-df202af21af9@cherry.de>
Date: Mon, 14 Dec 2026 19:40:03 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] arm: rockchip: Avoid BSS SPL config options when
 unneeded
To: Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Tom Rini <trini@konsulko.com>
Cc: u-boot@lists.u-boot-project.org,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Jonas Karlman <jonas@kwiboo.se>, Johan Jonker <jbx6244@gmail.com>
References: <20261002-config-v1-0-11bb20983682@gmail.com>
 <20261002-config-v1-3-11bb20983682@gmail.com>
 <888f4840-7c54-4b24-85a0-b3cb645a94bc@0leil.net>
 <CAC928HZwf5yv0MTp42sFtZoMyW+ug44PFyE6HWftHQJb+CXXPw@mail.gmail.com>
 <f98899ac-148b-4256-a7c7-5ff23f535dd9@cherry.de>
 <CAC928HZzCScUNwCng5bEv_=yepf5z5i=eS2+D7yn3FpqGDd6uw@mail.gmail.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <CAC928HZzCScUNwCng5bEv_=yepf5z5i=eS2+D7yn3FpqGDd6uw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-ClientProxiedBy: VIUP296CA0156.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:35d::6) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|DU2PR04MB8824:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1c1c2e1c-ee28-4527-99f0-e8e892098f5a
request-id: f92ee4a6-cd5a-49be-ea09-08df5a11ab33
X-MS-Office365-Filtering-Correlation-Id: f92ee4a6-cd5a-49be-ea09-08df5a11ab33
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261026135527099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003|261026130827099003|261021133027099003|261022075727099003|261021135927099003|261021130227099003|261021123027099003|261022113327099003|261022115727099003|261022105027099003|261021121427099003|261009223027099003|6133799003|11063799006|56012099006|5023799004|4143699003|4133799003;
X-Microsoft-Antispam-Message-Info: J5vF/MJKsKmXWdwl8szq5mZUyiko6a75UUOZq8TXppN3qAlhZ3c3AJy85pHn3qJe1DLwxxd2DTmcYYmFVTk3I13aw3vFy3TYrU9unfMML/xlbJwGHgqWNVEXZre+O35KCqtaTOFMLdOJ9xcSeFi1PSJwiZXSvScgSk5lmC9K4K6YrP1HSkCpD7u9Nxm3RtIcZyjyBlQIP5iPaESFkzcE6R+Jl8FRIoIz+c0IcTRVXjRQ9nUc+QiEycJ+TwGaqHirsD2N1zKoWyK4tr45KjaosQJ4vGSs9EWpTcaNQkDE7IjFHFrXCSceDfSmjGCYY5m7UIyTsvY8JJGLNmTZlrLnQTdTyOxAgAy3HPmzsgVTHqYTSF3KZMXDYAcBwrAqO+OwG1llxEUxaTnpwLLLrYcryTI6Eus25IqvuX0W9/QdeI94oYOUOylIWznOnsXn40XyUKG+J9+xYz648v1o4TBA2LPeTHIZzzpwK4P2salr/ZrOhTS4uCGLjZas7h5WrPjfb/vVW8wk3bJWvuncG+EiTXrjbVysckNbfcFXqNu25QgBqb+W9XGXG2QRovitVtaTTsS39LBtMyLYWUF5cGYeWLPeQu/9Y8/gszVToIhVSO46ZxH7T5thOX/zHSWCcCvf
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026135527099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261026130827099003)(261021133027099003)(261022075727099003)(261021135927099003)(261021130227099003)(261021123027099003)(261022113327099003)(261022115727099003)(261022105027099003)(261021121427099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(5023799004)(4143699003)(4133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QlkwaXJIa3ArOFVsUS8wbG42d29aUE1uQUl6WjlETHN4OHNmK3NqS2lQYTBW?=
 =?utf-8?B?d2h2eXdKUS90Wm51S1RsaFJwTEFYK2VkcUtnRlFwSXE5b1o4UHhUTFZCMnkz?=
 =?utf-8?B?eFpQcCsxQm84djlNVlllME50cTdSN3JKbkpEMzk5MUdRSkFqcEt4VE5iNDBW?=
 =?utf-8?B?QVFIZUZvZjIwY3hUeFRvdkMySWFFUUF2VTJDZmpKOXZuQitFcjFSV0lqRUJ5?=
 =?utf-8?B?aG0vQjJYWFpKK0svSnE2eW8xUjhHVEtFdThkY2wrR2J3VkNtZHNDYzduVUdm?=
 =?utf-8?B?OEJMMnhaeThQRFJUb1BGNlpmdlVRblp0QlVNNnp6YjZHWmFUazBycElabEI3?=
 =?utf-8?B?QnpYZXlqM1prUlhoMTE3bnhvUm81bFRpRDg3NWpKL281Zjh3OWhLdGtKUzVJ?=
 =?utf-8?B?SnppdTBWOTlING1keGg3cHJxc2tpSnNzOGJhTTN4ZkpORWVMWVl6Rkw5bDVl?=
 =?utf-8?B?NVdWMXRUMmd4bnl4R0thTEJ2NFYzK21UYkd5alJESGl5dm42Z3NVWndac1Bu?=
 =?utf-8?B?USt1WmZVQ0pHeHA1OXhGNSsyREhyVlpGcldndG5TLzFvRlEyU3gySE1Bdlh0?=
 =?utf-8?B?OWdnclpYa2g3bzlMVUhiZHRqbFJTUE5HR0lmWDNGc0RoQmhYeW5oS2lDQ3k4?=
 =?utf-8?B?c0kvL1lrK2VxSmI1VmJVMHlaalZhSGZTSUFhU2J1Q1ZUK3U5Vm9BUXY3ZWpk?=
 =?utf-8?B?aFpwekkwMGRnZk1RWVl1cGxLV2lYRC9HbVEvTXp5SWo1b3Fpc2xnQkdHMW5u?=
 =?utf-8?B?UEZDQlFlVXNiUm1Gd3RvZ0cwNEtJU3ZTaklMSmJzUTdxa0UwQ3RXMHF6V2Ex?=
 =?utf-8?B?NnNRMmxxckdTNFIyMmJCV3ZiSU9sNFZsRjJpQWlRdTVFM0NDQ0tnUHMrMEJF?=
 =?utf-8?B?elp4VWNQbGtPb01mUGxVdmRGQzd5Tm9ZSWpja0c3cG9BYXVTcWtqSUNoVkZP?=
 =?utf-8?B?R1lQcDZQZTVBYkJ3aUdjbmtlbkZBUXNCZWU2dkt4SGVIZGZqazNITERWYWFZ?=
 =?utf-8?B?c3JSN2JOa2xUYzg4VGZGZ3RuNkJzZHQxOWpKTGxsdnByU1c5QXRQZGI5aEQv?=
 =?utf-8?B?SlRvbmxkMXBSNWVsajBnaDdOdW9aK0tCcktOWkdJcnpJalVKN3dsbGhxWkd3?=
 =?utf-8?B?RmRjTS9scTlJdmVnUXcvdjYxUVZtT09Xd0NVOGN1ZCtCdHFOc3B3bE5WaWxS?=
 =?utf-8?B?bjVHS2R4aHd2RDJVYmNKRWx6eE9UYytiZ1VTY2lxamxhRm5WakZERjljSzQx?=
 =?utf-8?B?cFBvUUNVUC9DakdmNVNnM3creDFWbWRmT25XQTd3blFxSmZ1bytHZ2xTd1BH?=
 =?utf-8?B?akFtd3d2Sy9vOXNnRjdlaUFEalhwcFEzbzMxRk1GeGZoVkE5UFF4aEZtY040?=
 =?utf-8?B?M1BNaHY2Zk53NVdTN0xHYlNRdkRMeGNFcDBOSXRjbUwxUWF0RVkwMW0ra055?=
 =?utf-8?B?N294TzBkZ3ltNmZ5RG03YlhnaWtJZkN2RGhZZTBhM1BrdCtoQTlwN202anN2?=
 =?utf-8?B?dWRmKzU5S29lSFhNWkhyZTFCVFBnTVN5MllQa3FKOGdJQTh5U2UySWpYZHdk?=
 =?utf-8?B?Y3pYKy9ieU1jZEJtMUE5d1FpQy80YlhCR2RPVzhKVjZBNzQyYlI3ajRhV0No?=
 =?utf-8?B?WTg2bG1qNjZtVVVGZCs4UmV6UDlzc0hzUGNtc1BGZVN1dFJ3VExYdUtONVNS?=
 =?utf-8?B?d1M1Vk84bUZSUjQ2Z251MDBLekZVakhNa1prbk42RXJWMGNxYlVtKzdjcXQ4?=
 =?utf-8?B?cW5tYzJDMDZKWjNLWHVNR28wTE1YVGxFMk9xbWRIcm1rRTlyTU5WN0xQS2xh?=
 =?utf-8?B?MFMvZzNzKytlTWFvbjZ0VlUxZko5U3lGcmQ1eE44a3p3VEd6UmZYTVNFbHZ6?=
 =?utf-8?B?aFNQRis2N3RzTnkvSU4yTktoaUdpSGhGeXlpN3VQVmIxRTk4ZHMzakJQZmtz?=
 =?utf-8?B?dHFUS3liYkFyQllrL3R5bHQ2d1NXSGRtMUkzYjFFRjA1VWZ2QWZrNnpKelB5?=
 =?utf-8?B?VlVLd3FTQjFFalozNWJRaWJIS2hpNHByTzdHMXlrRVppeGh0V2laWXkzU1RS?=
 =?utf-8?B?RDM3eGFWZk1ycjJJSjNDc1hUUllKL0NOLzhybzZweHo4ZTBwc2VONUF5TmVm?=
 =?utf-8?B?ZWwrTDRVQXc2TCtqMVpyekFubU8yckEvNXY4S1I4QkNUVWYwcXcwT1hNaFJM?=
 =?utf-8?B?SXlyUjM4RzlrTjNGUnBGZlNOL0xUakVmenA3bEU0bEMrUldxVmlwT1VXeUlZ?=
 =?utf-8?B?TUJFMVprWm9KVjBCYmV4SkE2RjRoWVZYWnZwcTVkTFlvVTJaeEQyMW1hK0Iz?=
 =?utf-8?B?ZFJ4V0JnVWdkaENVRzVJWFppY05LM3JWUDA4UGl5WnNHMWg3Ymczdz09?=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: f92ee4a6-cd5a-49be-ea09-08df5a11ab33
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 18:40:04.4414 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8hMO2bgHe/2mB1McC20nT7ROwGQdZn0kwRlLk46oaoL0bEya1fhlaDGhveHOyqwg8HinaIlzpm1Z/Ahco81TyYT4Xs/7SAeDUUzMOl4J6+Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU2PR04MB8824
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Massimo,

On 10/17/26 11:02 AM, Massimo Pegorer wrote:
> Hi,
> 
> Il giorno ven 16 ott 2026 alle ore 10:00 Quentin Schulz
> <quentin.schulz@cherry.de> ha scritto:
>>
>> Hi Massimo,
>>
>> On 10/14/26 8:22 PM, Massimo Pegorer wrote:
>>> Hi Quentin,
>>>
>>> Il giorno mer 14 ott 2026 alle ore 18:25 Quentin Schulz
>>> <u-boot@0leil.net> ha scritto:
>>>>
>>>> Hi Massimo,
>>>>
>>>> On 10/2/26 6:36 PM, Massimo Pegorer wrote:
>>>>> The configuration options SPL_BSS_START_ADDR and SPL_BSS_MAX_SIZE are
>>>>> guarded by SPL_HAS_BSS_LINKER_SECTION and SPL_BSS_LIMIT options in the
>>>>> common/spl/Kconfig file where they are originally defined. Addition of
>>>>> a second config statement without 'depends on' guard causes these two
>>>>> options to be put in the configuration even when the guard is not
>>>>> selected, which is unneeded and sounds wrong.
>>>>>
>>>>
>>>> I'm sorry, I don't understand the issue. Can you clarify or provide a
>>>> way to reproduce the issue? Multiple definitions of the same Kconfig
>>>> symbol are "combined" as far as I know so this shouldn't be an issue.
>>>
>>> The reasoning is almost the same I've tried to explain in [1]. Sorry if it
>>> sounds like ancillary changes. But in this way qconfig tool is more effective
>>> and helpful.
>>>
>>
>> OK, so I *really* do not want to start doing this, especially if we
>> don't have anything to make sure we don't do the same "mistake" again in
>> the future. I'm sure there are *tons* of other symbols with a similar
>> issue. I was under the impression that Kconfig would simply merge
>> symbols of the same name, but this behavior seems to indicate there's
>> some additional gotchas (or bugs). It'd be nice to know if upstream
>> Linux suffers from the same issue or not. If not, then it's likely
>> because we are far behind Linux for the Kconfig we use. If it is, then
>> maybe it's a bug the Linux kernel isn't aware of and we/they should fix,
>> or the documentation isn't clear enough on how we can specify additional
>> information by "redefining" the symbol.
>>
>> There could be some issue depending on the parsing order for the
>> symbols, I think there's an importance for which symbol gets parsed
>> first before it is "redefined".
>>
>> Can you try to reproduce with the Linux kernel? Does anyone have an idea
>> on how to tackle this issue maybe?
> 
> My two cents: I think this is quite intrinsic to the flexibility of Kconfig
> language: IMO, it is a powerful language, but not strict enough to avoid
> headaches and not-so-expected results sometimes. As stated in [1]:
> 
> "A config option can be defined multiple times with the same name, but every
> definition can have only a single input prompt and the type must not conflict."
> 
> Therefore, there is nothing special in the first definition, compared to the
> next ones, except for the config option type initialization. With or without
> an input prompt. On the other hand, regarding the if/endif sections, [2] states
> that "the dependency expression of the if statement is appended to all enclosed
> menu entries". In other words, it is exactly like having a "depends on TPL"
> attribute under each of the config options in the if/endif TPL section.
> 
> Having a single definition of each config option can help, but with some
> trade-offs, as you have already outlined. I remember an email from Tom about
> this point but I can no longer find it. Moreover, each reverse dependency, e.g.
> "select FOO" lines, can break the game [3]: "select should be used with care.
> select will force a symbol to a value without visiting the dependencies. By
> abusing select you are able to select a symbol FOO even if FOO depends on BAR
> that is not set." And "imply FOO" lines, in some ways, too.
> 
> [1] https://docs.kernel.org/kbuild/kconfig-language.html#menu-entries
> [2] https://docs.kernel.org/kbuild/kconfig-language.html#kconfig-syntax
> [3] https://docs.kernel.org/kbuild/kconfig-language.html#menu-attributes
> 
> To make the game even more puzzling, note that there are several nuances of
> dependency: we can build and run with TPL_LDSCRIPT and without TPL, therefore
> someone may be wonder why TPL_LDSCRIPT should depend on TPL. There are build
> time dependencies, run time ones, and logical ones (this is our case, here), and
> just one way to convey all of them at configuration level.
> 
> If I am wrong, I would be happy to learn something new, of course.
> 

I eventually came to the same conclusion.

> That said, I do not understand what exactly it is that you *really* do not want
> to start doing.
> 

I don't want to start maintaining a list of dependencies in multiple 
places. Nobody will remember and it'll keep breaking. I was about to say 
that nobody really should read the .config and use the defconfig 
instead, but then I had to dig deep into the database from qconfig.py 
last Friday and I was upset by the same things as you: there are things 
in there that shouldn't be there and make finding boards with a specific 
config unnecessarily harder (and error-prone).

I think we should try to reduce the number of redefinition of symbols, 
project-wide. It is however a bit nasty to shove all our 
Rockchip-specific stuff in the Kconfig file where the symbol is 
initially defined, but maybe that's for the better in the end?
What I don't like about it: many people will be in Cc of those patches, 
and they don't necessarily need to be (at the same time, they would then 
be aware of our (potential mis-)use of them, so general awareness 
increases), you'll get in Cc of many patches for the next 6 months if 
you change a high-traffic Kconfig file and I hate that for me (so for 
contributors, even more), potentially very big amount of dependencies in 
the original definition. For Rockchip, I would like to see us move away 
from redefinition, but I'm not sure whether it's desired at the 
project-level or worth it.

I tried:
diff --git a/arch/arm/mach-rockchip/Kconfig b/arch/arm/mach-rockchip/Kconfig
index 5146713ae070..ce1db2883f02 100644
--- a/arch/arm/mach-rockchip/Kconfig
+++ b/arch/arm/mach-rockchip/Kconfig
@@ -867,3 +867,10 @@ config SPL_STACK_R_MALLOC_SIMPLE_LEN

  endif
  endif
+
+config TEST_SOMETHING
+	bool "Test something"
+
+config TEST_THIS_OR_THAT
+	bool "Testing stuff"
+	depends on TEST_SOMETHING
diff --git a/arch/arm/mach-rockchip/rk3588/Kconfig 
b/arch/arm/mach-rockchip/rk3588/Kconfig
index 841ae490e85a..7008c9fe75c5 100644
--- a/arch/arm/mach-rockchip/rk3588/Kconfig
+++ b/arch/arm/mach-rockchip/rk3588/Kconfig
@@ -451,3 +451,7 @@ config SYS_CONFIG_NAME
  	default "rk3588_common"

  endif
+
+
+config TEST_THIS_OR_THAT
+	depends on !TEST_SOMETHING

and with menuconfig, the only dependency is on !TEST_SOMETHING, so we're 
essentially replacing the whole thing except the prompt and the type, 
when we are redefining a symbol, aren't we? If that's actually the case, 
then I find redefinition unnecessarily dangerous as the actual behavior 
will depend on the parsing order of Kconfig files I assume (and if we 
move symbols around like I did for CONFIG_NET_LEGACY for example, one 
more thing to think about and test for).

@Tom, do you have an opinion on that maybe?

Cheers,
Quentin
