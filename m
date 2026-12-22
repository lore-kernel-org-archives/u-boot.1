Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D98606A338
	for <u-boot@archiver.kernel.org>; Tue, 22 Dec 2026 20:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=w256QqfG;
	dkim=pass (1024-bit key, unprotected) header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=kfUppqFJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 55C9760AAC;
	Tue, 22 Dec 2026 20:33:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JcPP8pfKpExB; Tue, 22 Dec 2026 20:33:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3C91F60A45
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797971588;
	b=hcznwT83WdgFUu1/5MQg3vdfrSqDLrouwturq1IwnBNa7OWugOxz+zEj2JgXSiol1esH
	 xHW05sAKw3fqjDM5RjQ4YFib714Dd8LgtQHg4G3RfkZhAk/+/a4bYIpE2KSwU16jenT9N
	 LgiU5gv6KRS/n34HMZGtgdKOjIwqrn5VPiP97vfG95LM6SWi4Ut4J2RGBeEtibJnNzC4X
	 bOfUBiXL4SQJfxehf2tKizI+/zi6J8OMfka4+ah/6H0g+kf2FfOLBUL/+y7fhQWSQJfTW
	 wKW6lQNv+6oDkD1w307hdRR94nvFtgrfox0IbAp0H0q84WgLKi1wzw1SkJeFcCXRHVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797971588;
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
	bh=nq0KxYEclvJkav/RpzzfpFlfE2tyYJkliLber09nHmM=;
	b=Ggj3wHYRYFyP/wi9gFqZmtB1ESTMaGwVrxdoUra1EghZkt0NBr2nWL08Czn6tJDV8TVq
	 AqApDZqaq0gkn5AV780Z+YkL7qQF4ASroQYvx3Qgj6QlRKIRKfXxiCsXSEhw15uSA3v0F
	 I+7fZ08+6ztvlMst9MIFu2sV5B//tK76XyPYCmkX6Jvqi7jmEtnPzcCyhPeH5VZJ9I27X
	 JzGr5ihbppIcn2CBB/d56g8V06OzCBW00clpTrjbEaWLOl+Hel8PO1fO0++Sj4ksUBbFq
	 uaAKurVjEu1Jlqe9af5ydiAqf8S4beMYAHaSdbl/NplFjaysCA2joVL3DVBYn16NyqQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kontron.com;
	dkim=pass header.d=mysnt.onmicrosoft.com header.i=@mysnt.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mysnt-onmicrosoft-com header.b=kfUppqFJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797971588;
	bh=nq0KxYEclvJkav/RpzzfpFlfE2tyYJkliLber09nHmM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=w256QqfGHc37v4r6SG6kiZBIRbjAMdymLkKwgG1e7BPcnGFmflXnNp2JHqBZS63jP
	 xLiTyKs9H9L8tbhEMoLrfIQMH9a9Kq0R8A8m1/w0sJQzxjubFShnmJrn3GKfgLd2Li
	 ZQglN92oh1gg0y4UsLtsQx25WctNuR1GylGif75LBfh7PDXMmPN/mpnCUb+oVx60II
	 PcXTylh/yTuP1Z7y95kmROesuft+Z5k0QvxaWLAPoHwiefu5Rop1iHFMW+nKtLDJgm
	 6Sv5OwFqzbosUHEMHjUKMmWuHI/cpI4HsFJYkwIfZ9Cxl/3oi+90Qd+pyyqFmv+CJT
	 z2YErxcgXx7vA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3C91F60A45;
	Tue, 22 Dec 2026 20:33:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 07F7C35E
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 20:33:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 055DB60A45
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 20:33:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F9pKEcTmmj4o for <u-boot@lists.u-boot-project.org>;
 Tue, 22 Dec 2026 20:33:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1EAEC605D5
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
 header.b=kfUppqFJ
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1EAEC605D5
 for <u-boot@lists.u-boot-project.org>; Tue, 22 Dec 2026 20:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mysnt.onmicrosoft.com; 
 s=selector2-mysnt-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nq0KxYEclvJkav/RpzzfpFlfE2tyYJkliLber09nHmM=;
 b=kfUppqFJ7l5WnUyAgjBd9w9eEDprxPaGJXMtUYoZXMbwuXj3oJMMMcCSx9XpF/B7qpkz6/olaBcbb1qT2hXTBKHavZYZ4I926Bq/eHXQTgyzaJKfWTxvfIaDFqD3RDkmu02Afzq8K2gPFCLR7VHMDpMH4FKxU9N1CMKEEz6qtpI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=kontron.com;
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:1fb::23)
 by BR2PR10MB992332.EURPRD10.PROD.OUTLOOK.COM with HTTP via P2P;
 Tue, 22 Dec 2026 20:32:58 +0000
Received: from AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22]) by AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 ([fe80::a276:4ad7:962:da22%3]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 20:32:58 +0000
Message-ID: <4dc369ef-8c4b-4c3b-a064-fddbedee70cc@kontron.com>
Date: Tue, 22 Dec 2026 21:32:55 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] boot: fdt: Add firmware ID and version to /chosen
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Alexey Charkov <alchark@flipper.net>, Johan Jonker <jbx6244@gmail.com>,
 Peter Robinson <pbrobinson@gmail.com>, Frieder Schrempf <frieder@fris.de>,
 u-boot@lists.u-boot-project.org, Tom Rini <trini@konsulko.com>
References: <20261222130642.363748-1-frieder@fris.de>
 <3D873483-B0D9-4748-92DF-6E82F2E1DB17@gmx.de>
 <e8d61a1e-0725-43e4-8c67-901c66acc7bc@kontron.com>
 <C5677A14-8137-462B-B947-450D2F8772DB@gmx.de>
Content-Language: en-US, de-DE
From: Frieder Schrempf <frieder.schrempf@kontron.com>
In-Reply-To: <C5677A14-8137-462B-B947-450D2F8772DB@gmx.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0246.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f5::15) To AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:1fb::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR10MB4277:EE_|BR2PR10MB992332:EE_
X-MS-PublicTrafficType: Email
client-request-id: e10f3672-5e9b-4937-ba07-4da0fcef291c
request-id: 487f95c6-abe9-45d6-1e1f-08df606ac3ac
X-MS-Office365-Filtering-Correlation-Id: 487f95c6-abe9-45d6-1e1f-08df606ac3ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261022105027099003|261022115727099003|261022075727099003|261021121427099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|4143699003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info: nzGARenEbRYu0CJ3u4pzfqMIyz85dyQUyUscjZ4KvmMZSQvPAe0I2UKeV5tnK5HVkfLCuZ4Wm05VfDDaqAW/G0KeZc10TK9D59ZdnpeUd5xVylyYnVd0P7ek27vB3cVynKI4ApRqyQk3fvrAaY0wNzZoML7rVq4/sufQ2SsVHsdbUYJ10xEDw8jU6UY0rdUeIpIEsewCIDi/Ui9DLHCdDbsA6d7FOpeavfOZkMxMJds+45MDotyPV4TX1zGWQ3yTkkPcie+WeclxxF4dFwPE3sTDMZWrRC9q3KjIxS2dcxA+Mmj+Aa5g6qlTeyj1BBxBorjyMawVcNg/6FsGgtlWbwzA0jN0coH9HNkfWn4mm/Rj0hu1huZz+NMKjnFlURIzrs8SAoj6OdJb4HGa3E740AaHtySfAca+V0+T0cxp+70o5SaiqJ3JCFy+OWEU3f3uV25CGQyJfO7sPCL50D25hUyl/WxCxVYPm4bYTOEfW+Ac+TVM31br39luWXDxQfCuMm/FcUBQ0Bt4oVh7KvhTRf6i4nyxxfR7O86lFg9I6eBdi9J5ImR7VmT/bY5NwipTkVFghVzxtmSc5IXWFSlw0AMaICb4SCstlmHsb8NY3Ek=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022115727099003)(261022075727099003)(261021121427099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(4143699003)(56012099006)(11063799006)(5023799004);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MWhOUHRMRE1LeDlFYVViUHZ6Uzd0SS9BNkJxVENKNnk0cCtVNTl1YVB0QTlt?=
 =?utf-8?B?YWlJWWp4SzJ2Rm95K2pOeFdHOGpWSDY3b3p6bWpwY3VvOXNCdUErdW5UbHlH?=
 =?utf-8?B?bnZDSG9jMXBuMFZkdVBKclBYUVNzemtyNmhGbnB0U3J3aFhsL1lDdktROUJV?=
 =?utf-8?B?VTJiejF6aWxMZ214YjFXenA2bmlTeWM3anRMeVVVTTZEOEpTZ0ozUW5FVXhy?=
 =?utf-8?B?WlVXdG9Cdy9GM2RaOFR2SlhKSUdPSEtzMjROUDdwUzdTWjBlUWgvRlV4WS9j?=
 =?utf-8?B?U0xXWG9makZVR295OU41TzVSbzl2dTRlMGhjWGxNRWdpeHppd2M2S213RWt6?=
 =?utf-8?B?SC9EUFVwVWpuSy9ENkI1SldSNS93ZUxkWjdSUEsxUWFRaythcTUwd1lBODVX?=
 =?utf-8?B?ditMQjk3Yjdrbm1yeVE5OXpkODBMc1BlRGhvNS9ZVEUrbk5PbGlEMzlCVi96?=
 =?utf-8?B?ZFR4SEc5YjhrZzA2STI4dFUwaTBJV3JON3R2MVgrTjR3SUhFQXdmMzZROHFT?=
 =?utf-8?B?Kys5NS9UU1A1U3o3VzYxMmlVYVRmTUZOYlJxeUdVZkN3RC9BYzY0amxvMCs2?=
 =?utf-8?B?dWUyNWFHMGd3RyszUHYyTStwanprdmc1V1FxeDRvQlJWQjZlc1VnZUJJR3A3?=
 =?utf-8?B?L05IaW1tRlNWcU9jRHc1ZVdDczEvS1lKK3BWdWFsaWxrc2x1b2x3cnhtMUlx?=
 =?utf-8?B?K3czR2hzNGpHRWJ0TWFSZjIwaGhXcWVxa0h3S0NqWUNZb1FKSmV0K2xVQnpK?=
 =?utf-8?B?bDIvdUtWSE9zTGdDaUpwMnlHT0gxU3V4TmhYcXVGR0t6WHRGa3pVOWdRcGsr?=
 =?utf-8?B?OWFmMi8remkxeFp5Um03UGVUZ0phQ25Ta1pwQzRoSWVxdDZ6ZHlYa1Z2a2tt?=
 =?utf-8?B?ZGQ5RUZDL3ZkdlE5aGZTU0p6azFFcUtDRlYxRVdoVmpub2JTaGJ0dU5PQlhM?=
 =?utf-8?B?bXNWejN1ZlpEeW1DQTFFZEhxMFBDYk1Yd2YzZUFWemVuZVV5NnhhRk8wQkFj?=
 =?utf-8?B?dUtXZDRlcWJpd09iVzVvRncyY2t3ek1tTnpMcnpvcGhJY2MvTkJ6djZxcjJi?=
 =?utf-8?B?a2Y1RDNhVSszelg0cnFvWFpzSGkxS1J1dGFBcGVZV3hxTzcrVHA5SEo5bXZC?=
 =?utf-8?B?YnNIdS8zNEpWWGJIbWE5dHFCeVpQczVaUFhkSGg4M3BVeE15dlJjeFpuUmJ4?=
 =?utf-8?B?eWVQd2xNOVhFZGFOQlZkTXh1VDlUalFmR0Q5a1oxbGRrc3h0RGd3VmkxbmFs?=
 =?utf-8?B?M3FocG1QNWVNR25VaEJTejBDQTA0UW1MMUROQ0hsck5Ma2pvQStRdjd6anRC?=
 =?utf-8?B?NkFCTVlOYlFZWHBYejllMUxVZEJUb0hrYTJVcENJWERZYkd3UTZFVmpQR0tv?=
 =?utf-8?B?ZUVsL0xaSEhxb1d3a0JYbGorTEw0RUxKZ0dXejdEYkd5Uk5tQlFDQm55N3dX?=
 =?utf-8?B?RGZpckF0cmNPQTRNRVVlWFF4RlRKVEluZXlqbzZGRlpSNHNWMGVEeVpvSjAr?=
 =?utf-8?B?R1grVlU1NXQ0b3ZrOVArZThicHd5R0tVQ1lwTzNxdXJRYWxZa0wrUXJiQ2ZJ?=
 =?utf-8?B?Ky9PcytXV1Qrd2JXNnkwOUZGQkxTQlFjMVR4YnFiczlpaTk4Rm14NTl6RVp4?=
 =?utf-8?B?L25wbHVJR0xRYXQwUnVDN0swSmV5TXlqbmtzdGJUTUhlL1MzM1NoMmNGdFd2?=
 =?utf-8?B?N21oVDdUV3RFUTVyaGMrRDdxM3Q5cXNWMzVwRzZkSENUcU9ycnhha3l3aWFJ?=
 =?utf-8?B?S2VQd09yYjRzWnNVN3lkMGNrc3p2ZTZqVUV0ZHlweDB1b0xiekp6QjFUZ2ZE?=
 =?utf-8?B?WlI1UDBFR1FreU1xNXlNUDBIeUhhK2UvRS84OXBscDc5WnBRTGdPL25kSElj?=
 =?utf-8?B?c0NLSThLMk5tejdVcXcvLzB1ZGhHdlR1TnJLRHVGRnVvR2VzRXp3c1lFTFVj?=
 =?utf-8?B?Yjd6QkN0WWpYaklyRmM3bWxTV0FjUlU5czVjcXdJS3RPdDliM1Juc0l5M0kr?=
 =?utf-8?B?UytobFpPOWd6eU9qRU1mc09jdlN3T3VnTklIYnRhcTRvU2FyTmRTNmZwR1Yx?=
 =?utf-8?B?WTRwOVZ1cDd2clh5YXlSTHBMR1FlZHMxUUdyNU42S3RVekJKeFZpc1Rrd3NZ?=
 =?utf-8?B?S0FaSmwxS3Q5VHNOODIrdjdDTUhpR1RhOXVBc2tjRno2MGZBVkliOVVyZjFG?=
 =?utf-8?B?Mm50Y3dlY3l6UnVQRzlXZktFaG5maGIrRkM1bzB5cjJkZ2tTajFwMkgzRlhK?=
 =?utf-8?B?a09yTDd4MEpIQVMrUytkY2M1QjhsL1lqQWFTN1pqdnIxUTVrMTI4bzJLVFht?=
 =?utf-8?B?NVlydldkajR6MUlFSk1XUG1XaXlkbDRZRlN5RXBNSjllSEcrdVFXR29yMHJT?=
 =?utf-8?Q?Mzvw2eSlCRBjgROQ=3D?=
X-OriginatorOrg: kontron.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 487f95c6-abe9-45d6-1e1f-08df606ac3ac
X-MS-Exchange-CrossTenant-AuthSource: AM9PR10MB4277.EURPRD10.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:32:57.6818 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8c9d3c97-3fd9-41c8-a2b1-646f3942daf1
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YQQe2PGglz04Uhm+QtaQ5itubMTAgUlzg8XWwmLgRXoKz9cW+TjNUoiM5u6OPUVEpZckCoLtSqRV8Gkv/ujzmoiirVWR2wa1pG22kWhm81I=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2PR10MB992332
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.12.26 21:00, Heinrich Schuchardt wrote:
> Am 22. Dezember 2026 20:17:07 MEZ schrieb Frieder Schrempf <frieder.schrempf@kontron.com>:
>> On 22.12.26 19:33, Heinrich Schuchardt wrote:
>>> Am 22. Dezember 2026 14:06:40 MEZ schrieb Frieder Schrempf <frieder@fris.de>:
>>>> From: Frieder Schrempf <frieder.schrempf@kontron.com>
>>>>
>>>> The /chosen node tells the OS the U-Boot version (u-boot,version), but
>>>> not which firmware release U-Boot is part of. A firmware image also
>>>> contains components that are built separately from U-Boot, such as TF-A,
>>>> DDR training and trusted firmware, and a new release of any of them
>>>> leaves u-boot,version as it is. The OS has no other way to read their
>>>> versions.
>>>>
>>>> An update system needs to know whether the running firmware is the one
>>>> an update was built for, and whether it is new enough.
>>>>
>>>> Add the options FDT_CHOSEN_FIRMWARE_ID and FDT_CHOSEN_FIRMWARE_VERSION.
>>>> If set, U-Boot adds them as u-boot,firmware-id and
>>>> u-boot,firmware-version to /chosen. Both are empty by default, so that
>>>> builds which are not part of a firmware release do not claim one.
>>>>
>>>> Tested with the sandbox fdt_test_chosen, with both options set and with
>>>> both empty.
>>>
>>> If you are using UEFI, the different updatable software parts should be described in the ESRT table.
>>>
>>> Could you, please, elaborate on your use case.
>>>
>>
>> Thanks! I already wrote a few lines on the use-case below. I'm not using
>> UEFI.
>>
>>>
>>>>
>>>> Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.com>
>>>> Cc: Tom Rini <trini@konsulko.com>
>>>> Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>
>>>> Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
>>>> ---
>>>> Use case: an A/B update system (RAUC) checks before installing a bundle
>>>> that the running firmware is the release the bundle was built for (same
>>>> ID) and new enough (SemVer precedence). Firmware built outside a release
>>>> sets neither option and is reported as unreleased.
>>>>
>>>> Some related existing interfaces which do not fit:
>>>>
>>>>  - u-boot,version / CONFIG_LOCALVERSION: describes U-Boot only and does
>>>>    not change with the other components of the image.
>>>>  - The firmware-version node (doc/device-tree-bindings/firmware/
>>>>    firmware-version.txt): holds the lowest supported version of
>>>>    incoming EFI capsules per image GUID, not the version that is
>>>>    running. Our boards boot Linux with booti through bootstd and get
>>>>    their firmware by other means (factory, uuu, RAUC).
>>>>  - SMBIOS: no kernel reads the SMBIOS tables from the DT.
> 
> There is no SMBIOS information in a device-tree. The sentence above is unclear.

Sorry, what I meant was that there is smbios3-entrypoint being added to
the chosen node in U-Boot [1] but nothing on the kernel side that would
handle this.

> 
>>
>> See here ^^^
> 
> SMBIOS and device-tree are both provided by U-Boot.
> 
> SMBIOS table type 45 (Firmware Inventory Information) is where you should describe versions of different firmware parts (like TF-A). The U-Boot version is already available in table type 0.
> 
> SMBIOS is one of the information sources for fwupdmgr.

Ok, I see. It seems like the table type 45 would fit our needs. I also
found the kernel side now [2]. I just need to find out why it wasn't
merged back then and how to get it unstuck.

Thanks!

> 
[...]
[1]
https://git.u-boot-project.org/u-boot/u-boot/-/commit/209bbc4e0032228c6ea17e2172a8a6b89756c4f5
[2] https://lore.kernel.org/all/20251031115917.713105-1-adriana@arista.com/
