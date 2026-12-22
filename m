Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F021C606A31A
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 19:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rqZm8FHo;
	dkim=pass (1024-bit key, unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=a6IOxlah
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 30B5660AC8;
	Tue, 22 Dec 2026 19:17:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id spRg4URLzTDL; Tue, 22 Dec 2026 19:17:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 314AF60AA8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797967044;
	b=qlcyhYnngGwid/8SbM7oHh+iGQfR6aDJbs/Lla363cprq4QTUJ+nLpBkK5Pvco4wJUmY
	 OU/j2IEI+zcb7bRStts0vOn1UbGo/4ZGj9JC8OxiozrKSNqJdMQ9Fl+7Mru6/ewDSnxYq
	 T6LykFeBoHGc1W0rTtiMd6DdicQtkT+P6mu6A+mbFSUryewu6ggKnpIOWTrDdmk5v0Yta
	 mAYcULqJuYaffWY3+JwEWIQuY+QezCyQcVc/A9lMmna6x1PDRG/vB0yQMqapdWVuxROW/
	 lg4vYwgQLPaUfWD8abmRV+1ZUVD6mU0mQ0gJouC5Z+VS+V22N1E7YhWf0F0UUuh3jGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797967044;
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
	bh=87bd2SDQhbnn0syLHI8Y09n52UoI5Ev5padJ38j0eYc=;
	b=USTos9FjKA2dtS2chzAf15pu75i/6Ya80xOEuoqkAL8Gzd4icCvdBAsliLr1lmvU/oHZ
	 NSTTLUCGMCt9Ilc9esrE2Rc56+aKAppI6QsKnazhD9LfCg78KM6rEDfJZMiZ8mDlBy1+M
	 DGKsR2MnNxJ3gLuvwyicInBKYzxAR+OSUqkprV2892obySfjgeA/QDmKpUcQAZ4cYpQwK
	 6W8jMwSJcZ4e/Yl1wuFR5UhRxAAbjXJ36WsWGPLcziY64tjwWUsD+eASiGZsKE48ZyVWI
	 roUWWrSLAMB1FDdwsu0E5kgupsz8gJEJ+M6FeASsBHtZy/nPAY69058uG6JkdOInsUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kontron.com;
	dkim=pass header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=a6IOxlah;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797967044;
	bh=87bd2SDQhbnn0syLHI8Y09n52UoI5Ev5padJ38j0eYc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rqZm8FHorsW5zF8E1tOO75zihCsWDS1AuMNN4InoDfyKfHzifsZ5wDye7w+15IkkD
	 8IlgFgty5dMw1XrvtSGEKJnnyJwjxYKD1J6UNj/kusgalilGSO0+XH4THmEKUZPuNf
	 CjviPctYdKQCdIBBI7ZCzuJkq1yJ+wzF9GfBVIrnM6+yLjVvkTiFXflkWNX2FU10Kq
	 uRipkk7cAg+6IXBISV4ZfBoyFX+cdrydU93+Axrb2GBrUQDGBScejgsOJKD3umeIFs
	 VTS4Hb+Cx1bf9knwEk0dO0GzasCPbIF8EPwavUmOsCCjURZn4P26Ko4EM4yz91suh5
	 NkfyMrVXKuyZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 314AF60AA8;
	Tue, 22 Dec 2026 19:17:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BC84D75
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:17:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A6B1560AA8
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:17:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id loQl-EPjkY2I for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 19:17:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0106860709
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=frieder.schrempf@kontron.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kontron.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com
 header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com
 header.b=a6IOxlah
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0106860709
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 19:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=87bd2SDQhbnn0syLHI8Y09n52UoI5Ev5padJ38j0eYc=;
 b=a6IOxlaheSuFaq+x3OXlEKjfnCaagxVq68rJ/B5RJ5EaEbOZBH3ueFLuBHH5Lyb290Dr+AExYiLXc2BuCH5+5nWNxL+nRbgMQMJJllpVn/27/2t0rBsHeFZ72grFoAKlW2xtVMIhlDOO/8/kpdYcqnaA+CdZqX0fGtFaWgkxTR8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by PAVPR10MB7491.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Tue, 22 Dec 2026 19:17:14 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 19:17:13 +0000
Message-ID: <e8d61a1e-0725-43e4-8c67-901c66acc7bc@kontron.com>
Date: Tue, 22 Dec 2026 20:17:07 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] boot: fdt: Add firmware ID and version to /chosen
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Alexey Charkov <alchark@flipper.net>, Johan Jonker <jbx6244@gmail.com>,
 Peter Robinson <pbrobinson@gmail.com>, Frieder Schrempf <frieder@fris.de>,
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
References: <20261222130642.363748-1-frieder@fris.de>
 <3D873483-B0D9-4748-92DF-6E82F2E1DB17@gmx.de>
Content-Language: en-US, de-DE
From: Frieder Schrempf <frieder.schrempf@kontron.com>
In-Reply-To: <3D873483-B0D9-4748-92DF-6E82F2E1DB17@gmx.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0256.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e8::19) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|PAVPR10MB7491:EE_
X-MS-PublicTrafficType: Email
client-request-id: d6d375e8-3f57-469d-aab7-bedeccd626b4
request-id: 512b903c-ab14-4403-f2fc-08df60602ea3
X-MS-Office365-Filtering-Correlation-Id: 512b903c-ab14-4403-f2fc-08df60602ea3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|22082099003|18002099003|10067099003|261022115727099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261102123227099003|261028144727099003|261021121427099003|261009223027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: zcLwbScqj5CunJ3umqz6KdE53TNB0KZZpf5Q4UY3YUaiJkyDSZGFxZnxjhX5iCYvMcI6rAbnkp5QNamjbdErwXHYsPM2Y5l+fLziIHZDxfVzyb4vTAvRd44h83tiLnK6lin1ua6RO03pptWr0wKQUmoOnZoWc6VRgjL9I4M3DGhJzHTxBL1um49ayoI6KKyiOx11djBUb2RkvMvmV1Os9fIF79iqzNqWEy9MKMjtSw5R0VslZGEFsbN7L4SE2sHOmzijDLSDjNHiCIhLS/n4mOxB2nDxbVnfN6wvMICDPTvaZw4C0K1Ec6hGarYTZ58++qsiSjjOzrIImOig5r8/AH2UThH4Q9b5ZT+Az116KmiYM5ydwvLVlsb7q2xZwOLhLJetyQbz1QeCaEXyNdkzVedfjjl6cTBfM3NEujuAb3N6egjXyRzVyacMoJq46LHK83RAh4dijiV4ppGGBqNoyBuddwgsbrV1H5hqlwylFlkuyK8AbATij2pT+VbPMh4urkMWfhO/2ohdgqwYOEtHFn2Cd4jq6jwSIJUBj6AePQvBRMvlhLD4Ghfkj1IcQCuomJCnmBrWrKMuhlxbGPXGkNfW0o2GGipVUwYjidKX0ncce/uftk1nQs9Sesq8M/N4QsAIa0zO1jtnFLO5DszxguieM7+oN4MHsFpliO90xDM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(10067099003)(261022115727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261102123227099003)(261028144727099003)(261021121427099003)(261009223027099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WEFZa0kyMng2eEFKQzFJVTdzbVg4WTQ5YjBMOVV0M2IvWXZWNXBxeGNlNzBP?=
 =?utf-8?B?bTZFZFQwODhIbUtJVnRXWXAzZGJxNFBiZmppcURwNk1TajI3cS9FallNZ1dS?=
 =?utf-8?B?MHJ5UkhDRW45WE1YTS9wSzJQT0g5L3FhTWpKVGQ3Z0MxaVNRUHJDQjFqTFNQ?=
 =?utf-8?B?Y3lXNGhiK1I4QjNLdjYvbEh2LzZJVnYvQ3pBdXFsUk92bldIQmVXd29DRUhY?=
 =?utf-8?B?dEZrSHI5NHVRcWFhenNDM1UzbVFTa2xiOFpIUlhpdVVoZlJyQmJNKzhGbStj?=
 =?utf-8?B?VE9QRHV1dy9uYlIrQVFFWjBaZEFIa0FnOW9YUjhSV0lsUyswcTh1bVpra3Y0?=
 =?utf-8?B?YXoySG1YaEdnckNrQzQrZGZwTlBSbllMenlSN0JSY0wzUEF6RXBHSGs1eHhH?=
 =?utf-8?B?cXZwNlY3QWg4TjFHNWRmS3d4TEVkLy95TktvczBCUlp6bG83cEFxRlBKTE5F?=
 =?utf-8?B?SjJTcG0yVXM5NDFQQUNMdG5la3Y0MVdHNVYybTh3UDg2ajd5alVNWGxYNEJB?=
 =?utf-8?B?THJGRXdWWG9ZK0xZMHN2YXJrZjFPN2I5dGhROGk1Q3NoR0RHWC9sSWc4NTI3?=
 =?utf-8?B?ZExmb3lWb3Y0VGNkOGlkRStlRnBjcnZrWmczWXBEQmRpZDJIZ3V6NzR0eEtm?=
 =?utf-8?B?VU1uZXJkQktLMXU3cnY4NndNQWplcW9zWlVHanFqdHk4QTVqV090T2c1UlBW?=
 =?utf-8?B?VmpBcjVBV3dVUkNyQVJYcjlOUlpZMnVvelhJb2tJNFB2dHppVW9ESXBCcXh6?=
 =?utf-8?B?bkgwT3NmL2J1U1VuRWsweE53bnBHMXoyRHh2bEpMQzlhYWI1S3AxV3NobVRj?=
 =?utf-8?B?VStYbDNBVG5jUFl2MXZDekg3QzYzKzlrWGhGdGRqaTFxWHZqVmZ6dUxsZ0dX?=
 =?utf-8?B?eDcxeFZHOHlmSzVBdS8vQmE2VXNIVmVLNzA5bmpXK0wvako5cnBBQk1SdXdQ?=
 =?utf-8?B?dkZpdHhKbDV4V040Ky9CQnd1OUtHL2NNSUhGdEFtRGpPbXJKSmtLSDRTVUww?=
 =?utf-8?B?MTBSWStwUUFzNHlQVWh5QzYyWjBwOC90ZEtNVGZoNy9jTzJEZ1lNOU02c1g0?=
 =?utf-8?B?ZWRKalBTdDBVaUhPbnVCMFlxYUZ1NFpMTWxjcHdLZWlwR0ZkdXpEblVhSGNu?=
 =?utf-8?B?UEN6bEdHQ3haTnYwUFF1VlIzaENLV04xOTRqTnF3OWJKUnR1ekFUR0p3WXZE?=
 =?utf-8?B?OHZLVWQwVURwNzkwSThha0pmOWkvK1k0NFpaMFB6cjVhOHJTaTNJL3hFQ2Fk?=
 =?utf-8?B?WFJ4bC9xdnhrc00vNUhsVTZ4cUtjRitkbWhIUjVUd0JxdFExZGVFbTk4QU00?=
 =?utf-8?B?Zi9OVFprYng4WE5aMGdodC9uSjhlRFh6NEpKOXpuS2dsU0kxS0JNMW5HMWxV?=
 =?utf-8?B?cnZ3UURrc01YWldqS0pCaDFNUFl3d01MOG9uaVpOdU0yS3Jid2tad2Fhd3l2?=
 =?utf-8?B?L0I3VEdHdU5kMS9YWjhkRmR6UURoWEJlL2p2d3hXVTNTL1BOTGhtSDBLQWlq?=
 =?utf-8?B?M3ZTREVPK3pmMElGbjV1RlFrN3d4ZTllV2FmclA3Q3k5Q3QyWHdnODZvSTcw?=
 =?utf-8?B?R1dSSmhCaHhTRWpPTDgwVVlrNG1WVXhuQUdSa0l2V28zMVJ4eS9wSktaMk9D?=
 =?utf-8?B?ZlgzNmVFMnlpajhkY3V2eXNLVU40MFpNaVpCS2hhS0N4eVlDeWJCR0l6RFM5?=
 =?utf-8?B?a1d2VlA3cnIxQXVkdElPUS9QQ1pwbXA2djlWM3JZV0RxcFIzWmVLczRnNEli?=
 =?utf-8?B?a1hLWFlONWxaMnVRTGU5dUc2TCsrUnYvSUl4aFhDdkszTXoyNVgxdkZybEQ0?=
 =?utf-8?B?d1krMVZYMVdQYXBLZ1BCbUUwb3pXeXpVenMyV3l1emwzSEZ0eEtDZ3RVUzlv?=
 =?utf-8?B?dUJ0ckVGNitWMUdGQUNFTURLOUJUeThtK01QTW9ySkxUTlY2Tk4wTHAyMWVq?=
 =?utf-8?B?SjJCNElWMHhsRUpGRTNVeFFLK2RzRVJWbnpJSFdwYkZpTmg1RDByR0dCbEV1?=
 =?utf-8?B?ck5pQXlLNG1SVjJIOHROYnZtaUtwbDRUY2RjaThGSFB2Qk1Cb2g2cEMzTUNk?=
 =?utf-8?B?NWJZVmlSWlluODYxWUtaMzcvd0swelE4bXBjdVBlK1hwTUtndHFIRTcrV3Np?=
 =?utf-8?B?Z0czYnhxbGhjNTZIdjM0MXdoNytES1BlUmlNdU1tN2Fvb0lFS1RjdjNFa0F6?=
 =?utf-8?B?a0luMWVmQkpSc29KeG8wV2l3SVVBWE9GQXpQRE5Hd2xNSERpeGRGMHozdTJH?=
 =?utf-8?B?S3VTc3pCb1ZWaEFFWVFnMVRZZldiMSt5ejk5MDRLV3ZKRis0RThhMXFISlky?=
 =?utf-8?B?TEthTktHVEk1d1kvc0ZsS3E0djhybmdOd2hlREZJZWdRaEU3RU4raU9OYkV3?=
 =?utf-8?Q?LYOyzvb4IFCvlluk=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 512b903c-ab14-4403-f2fc-08df60602ea3
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 19:17:13.6021 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: y/TGXfAQ/JvMiK1ROG479pbKN2ET9rqgcggkbaA4Xz21RQQ3DdPAJWD56aSAtkck+af2cgxh8rrALZ8UnORFDUiUP267bz/1AxvW7WhKZXM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR10MB7491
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

On 22.12.26 19:33, Heinrich Schuchardt wrote:
> Am 22. Dezember 2026 14:06:40 MEZ schrieb Frieder Schrempf <frieder@fris.de>:
>> From: Frieder Schrempf <frieder.schrempf@kontron.com>
>>
>> The /chosen node tells the OS the U-Boot version (u-boot,version), but
>> not which firmware release U-Boot is part of. A firmware image also
>> contains components that are built separately from U-Boot, such as TF-A,
>> DDR training and trusted firmware, and a new release of any of them
>> leaves u-boot,version as it is. The OS has no other way to read their
>> versions.
>>
>> An update system needs to know whether the running firmware is the one
>> an update was built for, and whether it is new enough.
>>
>> Add the options FDT_CHOSEN_FIRMWARE_ID and FDT_CHOSEN_FIRMWARE_VERSION.
>> If set, U-Boot adds them as u-boot,firmware-id and
>> u-boot,firmware-version to /chosen. Both are empty by default, so that
>> builds which are not part of a firmware release do not claim one.
>>
>> Tested with the sandbox fdt_test_chosen, with both options set and with
>> both empty.
> 
> If you are using UEFI, the different updatable software parts should be described in the ESRT table.
> 
> Could you, please, elaborate on your use case.
> 

Thanks! I already wrote a few lines on the use-case below. I'm not using
UEFI.

> 
>>
>> Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
>> Cc: Tom Rini <trini@konsulko.com>
>> Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>
>> Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
>> ---
>> Use case: an A/B update system (RAUC) checks before installing a bundle
>> that the running firmware is the release the bundle was built for (same
>> ID) and new enough (SemVer precedence). Firmware built outside a release
>> sets neither option and is reported as unreleased.
>>
>> Some related existing interfaces which do not fit:
>>
>>  - u-boot,version / CONFIG_LOCALVERSION: describes U-Boot only and does
>>    not change with the other components of the image.
>>  - The firmware-version node (doc/device-tree-bindings/firmware/
>>    firmware-version.txt): holds the lowest supported version of
>>    incoming EFI capsules per image GUID, not the version that is
>>    running. Our boards boot Linux with booti through bootstd and get
>>    their firmware by other means (factory, uuu, RAUC).
>>  - SMBIOS: no kernel reads the SMBIOS tables from the DT.

See here ^^^

>> ---
>> boot/Kconfig       | 22 ++++++++++++++++++++++
>> boot/fdt_support.c | 21 +++++++++++++++++++++
>> test/cmd/fdt.c     | 12 ++++++++++++
>> 3 files changed, 55 insertions(+)
>>
>> diff --git a/boot/Kconfig b/boot/Kconfig
>> index f251fd3acbe..7ad68b30227 100644
>> --- a/boot/Kconfig
>> +++ b/boot/Kconfig
>> @@ -2019,6 +2019,28 @@ config OF_STDOUT_VIA_ALIAS
>> 	  incorrect when used with device tree as this option does not
>> 	  exist / should not be used.
>>
>> +config FDT_CHOSEN_FIRMWARE_ID
>> +	string "Firmware ID in the device tree's /chosen node"
>> +	default ""
>> +	help
>> +	  Name of the firmware release that this U-Boot is part of, for
>> +	  example the name of the project that builds and releases the
>> +	  firmware image with all its components. If set, U-Boot adds it as
>> +	  the "u-boot,firmware-id" property to the /chosen node of the
>> +	  device tree passed to the OS. Leave it empty for builds that are
>> +	  not part of a release.
>> +
>> +config FDT_CHOSEN_FIRMWARE_VERSION
>> +	string "Firmware version in the device tree's /chosen node"
>> +	default ""
>> +	help
>> +	  Version of the firmware release that this U-Boot is part of. Unlike
>> +	  "u-boot,version", it covers the whole firmware image, including
>> +	  components that are built separately from U-Boot, such as the
>> +	  secure monitor and other firmware blobs. If set, U-Boot adds it as
>> +	  the "u-boot,firmware-version" property to the /chosen node of the
>> +	  device tree passed to the OS.
>> +
>> config FDT_FIXUP_PARTITIONS
>> 	bool "Overwrite MTD partitions in DTS through defined in 'mtdparts'"
>> 	help
>> diff --git a/boot/fdt_support.c b/boot/fdt_support.c
>> index 2941df55996..b5abb563712 100644
>> --- a/boot/fdt_support.c
>> +++ b/boot/fdt_support.c
>> @@ -395,6 +395,27 @@ int fdt_chosen(void *fdt)
>> 		return err;
>> 	}
>>
>> +	if (*CONFIG_FDT_CHOSEN_FIRMWARE_ID) {
>> +		err = fdt_setprop_string(fdt, nodeoffset, "u-boot,firmware-id",
>> +					 CONFIG_FDT_CHOSEN_FIRMWARE_ID);
>> +		if (err < 0) {
>> +			printf("WARNING: could not set u-boot,firmware-id %s.\n",
>> +			       fdt_strerror(err));
>> +			return err;
>> +		}
>> +	}
>> +
>> +	if (*CONFIG_FDT_CHOSEN_FIRMWARE_VERSION) {
>> +		err = fdt_setprop_string(fdt, nodeoffset,
>> +					 "u-boot,firmware-version",
>> +					 CONFIG_FDT_CHOSEN_FIRMWARE_VERSION);
>> +		if (err < 0) {
>> +			printf("WARNING: could not set u-boot,firmware-version %s.\n",
>> +			       fdt_strerror(err));
>> +			return err;
>> +		}
>> +	}
>> +
>> 	if (CONFIG_IS_ENABLED(GENERATE_SMBIOS_TABLE)) {
>> 		/* Inject SMBIOS address when we have a valid address.
>> 		* This is useful for systems using booti/bootm instead of bootefi.
>> diff --git a/test/cmd/fdt.c b/test/cmd/fdt.c
>> index f0b35cc3bb7..3813d880fcd 100644
>> --- a/test/cmd/fdt.c
>> +++ b/test/cmd/fdt.c
>> @@ -1297,6 +1297,12 @@ static int fdt_test_chosen(struct unit_test_state *uts)
>> 		ut_assert_nextline("\tsmbios3-entrypoint = <0x%08x 0x%08x>;",
>> 				   upper_32_bits(smbiosaddr),
>> 				   lower_32_bits(smbiosaddr));
>> +	if (*CONFIG_FDT_CHOSEN_FIRMWARE_VERSION)
>> +		ut_assert_nextline("\tu-boot,firmware-version = \"%s\";",
>> +				   CONFIG_FDT_CHOSEN_FIRMWARE_VERSION);
>> +	if (*CONFIG_FDT_CHOSEN_FIRMWARE_ID)
>> +		ut_assert_nextline("\tu-boot,firmware-id = \"%s\";",
>> +				   CONFIG_FDT_CHOSEN_FIRMWARE_ID);
>> 	ut_assert_nextlinen("\tu-boot,version = "); /* Ignore the version string */
>> 	if (env_bootargs)
>> 		ut_assert_nextline("\tbootargs = \"%s\";", env_bootargs);
>> @@ -1325,6 +1331,12 @@ static int fdt_test_chosen(struct unit_test_state *uts)
>> 		ut_assert_nextline("\tsmbios3-entrypoint = <0x%08x 0x%08x>;",
>> 				   upper_32_bits(smbiosaddr),
>> 				   lower_32_bits(smbiosaddr));
>> +	if (*CONFIG_FDT_CHOSEN_FIRMWARE_VERSION)
>> +		ut_assert_nextline("\tu-boot,firmware-version = \"%s\";",
>> +				   CONFIG_FDT_CHOSEN_FIRMWARE_VERSION);
>> +	if (*CONFIG_FDT_CHOSEN_FIRMWARE_ID)
>> +		ut_assert_nextline("\tu-boot,firmware-id = \"%s\";",
>> +				   CONFIG_FDT_CHOSEN_FIRMWARE_ID);
>> 	ut_assert_nextlinen("\tu-boot,version = "); /* Ignore the version string */
>> 	if (env_bootargs)
>> 		ut_assert_nextline("\tbootargs = \"%s\";", env_bootargs);
> 

