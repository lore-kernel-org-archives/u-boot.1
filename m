Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C57C1606A32D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 14:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PNkQlm4+;
	dkim=pass (1024-bit key) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=UdPiLE44
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A27E4605D4;
	Thu, 10 Dec 2026 14:23:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TVsQ3G42tziH; Thu, 10 Dec 2026 14:23:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 02EB360665
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912614;
	b=H+MY4J4FjD5YZr5tBwID0duKoBfHYYUTlC9rRX+EpkSnpWHxj2qvyWuqdJ2bKBzXxlxR
	 DYjUChHQm0JBx49khs4ZGBgKd+PhOq4ROM06k6hgIjRqrwKEjYr9V3qhugbcgKXm+zNrc
	 HdGYyhQpyAeFTHvnfDawikt4yorpsMMZxTnWHWZIw2yACN8IoTSy2sOXOmzCOkQGofDQ8
	 OhmSTfQCJ5zeBplOfdgtKVNUVr9IEvbNylLTNUOKFYIrW3zBJEiyESfCti0x6jOCyHz/g
	 fMrNqx7yM/MZk1P0WZkGzlliCB57SlNHt37Tyg2ASJCDNaL1K1byJdyXFF52vSo3B3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912614;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:References:Content-Language:Cc:From:In-Reply-To:Content-Type:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9zP27hNIWO3DkUuIHj6THamZhRsVQBVEJLWSt3CiiFE=;
	b=PxlXTmkmsjO6jjHAM6jBOS9zxXpw58qLSrcwVdJKn/OeWU+E4voBPeHVAtyuSz15fo/o
	 SaT9D7tALtMs4ORqOYGJmfOi2VdiTcM7XEHAHVzhPNVEu6v0x3KPtpLoKW6MUGy0YKwet
	 dviHIxG0bWSLA3MV+bYo1iJ30Y/NYzFGZ43SW2izblqnh5bkpR2ZQOPnDOAzU2vby3ZYe
	 ttvIkhSMV2mA5jrsP0HIZPECWKBrdjyM9pS57y2ITGVWbN44cj9HEiH/iGz9SFCiFXfQo
	 yurT4OlMVhf1j2pfYLmZEhPzd7K4YO4dOjtByJgFc0xOPf95qUSjRLL6cURU6AEKZcg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kontron.com;
	dkim=pass header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=UdPiLE44;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796912614;
	bh=9zP27hNIWO3DkUuIHj6THamZhRsVQBVEJLWSt3CiiFE=;
	h=Date:Subject:To:References:Cc:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PNkQlm4+k3YN232P6AcUj16lMAlC5uKGYWlGX4224MfYg0ZIDra3ptD2Mc9q2z4AQ
	 RaQej7WkYbZOgZeW0rWi+F5ewvO5LnPzQVbJXU6m40k/1vSSHFoLpPk3isiP9Cv4O1
	 FUCInWPP/wiJ0v/5rRyTQZXxhBWRuJ1ZUAHcmZEgi5i3Ne/5AVHzfAJiBGbJAFHdN4
	 DeVO6Iuf18jpUzk2gEQZOKXPd0mH8Gz7A+J7W2OtR3CwL4ls9FIjJGjKj4lN6yeHZz
	 9VrHMKyjZwRA65gUPcjamakbqZzdEYVyKaSd4mw+uOq75u36ZZ3mQaIoXn0qIqNrRT
	 rKTJ3Deo0Lojg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 02EB360665;
	Thu, 10 Dec 2026 14:23:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 57038426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:16:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5421B606A7
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:16:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wJEr50cPvikT for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 08:16:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 52A81605D1
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::5;
 helo=duzpr83cu001.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com
 header.b=UdPiLE44
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 52A81605D1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 08:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9zP27hNIWO3DkUuIHj6THamZhRsVQBVEJLWSt3CiiFE=;
 b=UdPiLE44TpHGP9Nbwn+Wth1TAVC4CBDIAqisRVVUuB21nkSo+fDJCIXUbz0FvHcUoHSootaPb3/G0FsYo6Z80oS8SQUAMXCpyunQ6tbHJFJKPIos2VFv3qwkEEAZX3gICxRsnlQAnJa/N5Xa7BhUe2+UQ4tSMbrCG605o80WZhM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by GV1PR10MB8939.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Thu, 10 Dec 2026 08:16:21 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 08:16:20 +0000
Message-ID: <793013d3-4370-4862-a168-d38c077b91c5@kontron.com>
Date: Thu, 10 Dec 2026 09:16:18 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/9] spi: spi-mem: allow odd len data for dtr reading
To: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Tom Rini <trini@konsulko.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Frieder Schrempf <frieder.schrempf@kontron.de>
References: <20261209211222.3871071-1-mikhail.kshevetskiy@iopsys.eu>
 <20261209211222.3871071-3-mikhail.kshevetskiy@iopsys.eu>
Content-Language: en-US, de-DE
Cc: Vignesh R <vigneshr@ti.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Christian Marangi <ansuelsmth@gmail.com>, Stefano Babic
 <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>,
 "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>,
 Chin-Ting Kuo <chin-ting_kuo@aspeedtech.com>, =?UTF-8?Q?C=C3=A9dric_Le_Goat?=
 =?UTF-8?Q?er?= <clg@kaod.org>, Aspeed BMC SW team <BMC-SW@aspeedtech.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Chia-Wei Wang <chiawei_wang@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
 Daniel Golle <daniel@makrotopia.org>, Aleksei Sviridkin <f@lex.la>,
 Zunyi Hu <roberhu001@163.com>, Raymond Mao <raymond.mao@riscstar.com>,
 Miquel Raynal <miquel.raynal@bootlin.com>, Yuho Choi
 <oss.patchbox@gmail.com>, Alexander Koch <akoch@initse.com>,
 Michal Simek <michal.simek@amd.com>,
 Padmarao Begari <padmarao.begari@amd.com>,
 Akshay Belsare <akshay.belsare@amd.com>, Peng Fan <peng.fan@nxp.com>,
 Cooper Huang <cooper_huang@aspeedtech.com>, Mark Brown <broonie@kernel.org>,
 Quentin Schulz <quentin.schulz@cherry.de>, Cole Munz <Munzzyy1@proton.me>,
 Boon Khai Ng <boon.khai.ng@altera.com>, u-boot@lists.u-boot-project.org
From: Frieder Schrempf <frieder.schrempf@kontron.com>
In-Reply-To: <20261209211222.3871071-3-mikhail.kshevetskiy@iopsys.eu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0435.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:d1::14) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|GV1PR10MB8939:EE_
X-MS-PublicTrafficType: Email
client-request-id: f3b315fc-c6ab-4995-b546-8e1b838a0d98
request-id: c20163c0-a651-41ec-2c66-08df5695ded9
X-MS-Office365-Filtering-Correlation-Id: c20163c0-a651-41ec-2c66-08df5695ded9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|23010399003|366016|4143699003|11063799006|56012099006|261009223027099003|22082099003|18002099003|261022075727099003|10067099003|261102123227099003|261026140227099003|261021123027099003|261022105027099003|261028144727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: qQo9UzVUcRTAzTl3Ec4ZQGrb61fq9EEhEJ7DxmFDsrMaTh521ZkJqZH5xA3TeyTGO8h5zbITJb59shj/bK3kL6TJMecrr+vypDxoZzQzQyRzw44PyU0GMRRRAhYYxSgSmhCwLfH3y0OglcONN5By9OFbzU8EKBSFF10EUUOYvppKogY0IcybQKUcLcAlXrvKGB4nDTOCtAnz7Wkg0IPmkHIkao9HHUynXlWgvVCg8ZBmhzMw9gejHZU7ZxGMp0ukwb5W8YEqS7yHKvzsfuL5uxAxDfqBrx5pzKbLManWEjzzqVwGgDkxMxgYvMkt7B5taXpTFj6i9ZJpm814ysLdHqIOsRF7wwIANcK2wya4W2rPI9Dy5qaGZu/bjCgm7s2BwSw+8JsVM8BfBCJs2XnvrVb28mkH32r9SMU5yBI16mxMKTo9kSmXBzJU/FlHw4KvF/Y1YqMaW6Gotuzt8FbNGYff7zfcu1p8j9BGqOWasP7sQCwu+PJHPr9m0+J+ONd5qTV1pr7Y2CoiykNR1IikqFck40bUwIsqmuVNFMyjjW7MIF6v5CsA9cL4fEXxze+SNiDRKfXtkt9+Lxdcw0UvtSbJe4MyVO2G5ztnwQSnctoJwfrLIEke51dXZz5kkJpk4I64pw4YYvvolmFgbvHt2ks6YKEhSAb5uYcqSGSS6Uc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(261009223027099003)(22082099003)(18002099003)(261022075727099003)(10067099003)(261102123227099003)(261026140227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261021121427099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WUJIdkQxcm9hQTdpWFJ2eU1lMlpmSWJBNUJKamNqT3J0aE53YXNYaFhBUEIz?=
 =?utf-8?B?VEdwRlZVcitPeXlsYlRkV0xGQjJ0N0xKR2dKWTBxSE5CTG16MWFKVmtvNkJW?=
 =?utf-8?B?Tk4zOXFLQW5zeTcyRUQyZ3dVb3h3WFhZaXRFNXk1SmZhSFRzRVFYMC9JWXls?=
 =?utf-8?B?OThJSXJNVGdSTy93cU8xZG5mclFka05IenlBd1F5RGpZTnRzOEp3clFMVkI3?=
 =?utf-8?B?VEdIU2pzYzFlZUZhSWpqbUlDbnhzcktNZ1Q0ZzJIWThPbzRJT2VrY3FhQVdn?=
 =?utf-8?B?bko4aW50WDh2NncvUHJLdWNoSXUxTXVQZ2pvamwzWGVqdm4rc0gvVmxFS0tD?=
 =?utf-8?B?N2s0cG1ZNzNzR2R5bWxMK2kzK3NkallGeHV1d0paTHpTWjdEd28yLzdqRmds?=
 =?utf-8?B?R2hFQ1dwUitXTG1GTGFLMVQ3RzBzN2hWYkVEY2Jza0dlL2gxcGw3bHZPUyty?=
 =?utf-8?B?S2RSb1hHVXFkdXpJckxaRTNTdHA0ZnBtSGQ1L0YvOE1sRm5HcDI0MThGR2Vp?=
 =?utf-8?B?cmo3ai95WGJ2NmY5RE5obk55eGh1blVuNENyODJGTnN5YzNxWFd4ZDczUTYr?=
 =?utf-8?B?bFFOaEUwYU1EeVJHUnQ1WFZGeGhqSnNNTHFFbFNCalRYKzRjcFFJYVE2Wklq?=
 =?utf-8?B?U0ZuNC9SajZ6a2ptU2J3azh2UmJMTDUrOVlYaHR1S1VUbGhrRXZlK0lnajZE?=
 =?utf-8?B?bS9jWDBwUjVqVExma1FUTWxuT0M0RWNtY00zV3hDRkR2S3RtcllDUFdsMFZJ?=
 =?utf-8?B?dWc5NDhUdnpNOHM3bjVtUWZlMi94ZDFkbCszUmR3YnRZRk5vblhjTmx6SXhT?=
 =?utf-8?B?dG0rdERlOGhTUi9lUDh4WGlMSkxDVFRaZ0xiWHN4THcwOEcrNlUzU2crczla?=
 =?utf-8?B?QXJodnNEWDdpV3FlRURIVk9rWDNkV2tOK25DdkhISjU2a1ZQdnVEQkM3RUxP?=
 =?utf-8?B?NU1uLzFtV093K25QTldPbTJ4RFpzc3dpRCtRc1c4OTlLQ1VoMXozVXBOM25k?=
 =?utf-8?B?SkZHeXZvbVB4NnZsQjExdGFCNDVhZUNoV29jVGJOVjJhN2Z6RkFGcTg2TjNP?=
 =?utf-8?B?QW1ISmZra0VydHdremh3ZXBvSFpCQ2JtTnp6c25qL0RPaXJCRE9kVDhFVVhi?=
 =?utf-8?B?UUlTTHQ0UHpnQk15UFhHWXNMMEdvMmVqMzVNS2FmSis1TTFiSnVsU3F1dkZM?=
 =?utf-8?B?TlRYRDVzK0h6M09rYmhuUVNLS2RxK3VvamFjSVFka2dGajhaWUxlaG5nY0VW?=
 =?utf-8?B?a00raXRuV2JnbW5za2ltYURHOGdpakxINGxEbGxBWitjazRSb2tJdHVnMVpk?=
 =?utf-8?B?aTdLS2RGTXgrVm9hZXdocC9GNlIwWWI3U2NZOE54cjBMY0pvWngxRDhpcU5W?=
 =?utf-8?B?bDU3bFN4WVB1L1czQk1xSDJqZ3BUWTY1dTQ2c0x5OVpIYmRjMmZHTmh0Nnp2?=
 =?utf-8?B?cWtqdDZPVGNYMnZIamRwQ1pjS25udFNEOTRSQUxnLzN4cVVKMWhNRk4wRW9Y?=
 =?utf-8?B?NzdpWEUyQXZQOHNrVnlveU9ZTFdrL0c2V041Yk16cW5EeXBaMUx0QStNU2xv?=
 =?utf-8?B?V2lPVW5telVyVmxZSklEV3VMZlNXRGZCdERaUmVyTGlyMnRZY0c5bDBPSWJ6?=
 =?utf-8?B?U1Z3cW1UNW5lVWg5RCtBY0krN0N2LzBxNFRJdEVaZllwTXJBVnRidXNwQ3lv?=
 =?utf-8?B?SHhjUzlrVVBJbVRkQzRUdkVpak1vL3QwdFUyRnpvZzFtSzh0eDVxZXR3Y3R6?=
 =?utf-8?B?SGFxMVVRbDAyOWRQM3RkdWgrYjVMUytzWHFYK2VtMk1PeElqUGphYnEwK2RP?=
 =?utf-8?B?VzhtUDcybFg0d0VVN1UvZnhDVmVkeVVCU2U0Z2NWYmJhUzNocGdvZ0l5N1Rk?=
 =?utf-8?B?Mk91NjJLcVBVb2VMdm90T3F3azM3cDJONHNqcG03bTdSVFZXOWxHK3YzU2tm?=
 =?utf-8?B?QkwxR0xMVnc2QXJPcDF3dFBsUTd4QUdqbmtyMHJyMzVKQVk5VUdSc3FlRnpQ?=
 =?utf-8?B?SlRQdHZkNnZvUU5hZzc3VS9USzJ5MFhsR2hoTzRvT3Z0YXE0Z0RQREZ3MStn?=
 =?utf-8?B?N0RVaERkOW16TVA5c2oxNWdZZ0NERjQrVWd0cjFUekxzQ1NrQkQ5WmJ3YVB4?=
 =?utf-8?B?aU5tOHd0bkdGS0tnYXA3WWI5cU0rTnA5dmxtcXdpU0lUVktsWVlkRFBxRTV2?=
 =?utf-8?B?MUhMZ1g1WVhQanhlbkJ2TjAxQjVZcWJ4U1VpTHAydW51bFU0T3JSa0tWeEZ5?=
 =?utf-8?B?QjlHTWhPSlRiR252N0VJNkZ4UDRTQzdBYktkYklOY1VURVFTS3VDNmZDU2V6?=
 =?utf-8?B?YnNNQUpibmR5bjczUitZWnp3bXVsZ2t1d3hsTjVGUTMrSEJYL0dET1ZmcDRI?=
 =?utf-8?Q?8BENRl26pU1N1tog=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c20163c0-a651-41ec-2c66-08df5695ded9
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:16:19.9955 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ls5oDOWAYEqTYgn3TxCHAxd+mjRsi5cvhGCdgZhiHQBKDTZfkVmT3GnPI7YpmU/5Jcc4bTMOQquc6UylcWEPTT9UcQROx6Yvo0+ZJk/HQvE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR10MB8939
X-Mailman-Approved-At: Thu, 10 Dec 2026 14:23:31 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09.12.26 22:12, Mikhail Kshevetskiy wrote:
> Commit db58dc5438e ("spi: spi-mem: perform odd len check only while
> writing data") allows odd len dtr reading. This patch restores previous
> behavior for common dtr/non-dtr spi_mem_default_supports_op() function.
> 
> Signed-off-by: Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>
> ---
>  drivers/spi/spi-mem.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/spi/spi-mem.c b/drivers/spi/spi-mem.c
> index 1c23f3d8843..b911134bfa9 100644
> --- a/drivers/spi/spi-mem.c
> +++ b/drivers/spi/spi-mem.c
> @@ -193,7 +193,8 @@ bool spi_mem_default_supports_op(struct spi_slave *slave,
>  
>  			if ((op->addr.nbytes % 2) ||
>  			    (op->dummy.nbytes % 2) ||
> -			    (op->data.nbytes % 2)) {
> +			    (op->data.dir != SPI_MEM_DATA_IN &&
> +			     op->data.nbytes % 2)) {
>  				dev_err(bus,
>  					"Even byte numbers not allowed in octal DTR operations\n");
>  				return false;

Please squash this patch into patch 1 as it fixes a regression that is
introduced there.
