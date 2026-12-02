Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5BA606A31A
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 11:07:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ikZZanaR;
	dkim=pass (1024-bit key, unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=UPkXdKft
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A98C40921;
	Wed,  2 Dec 2026 11:07:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xEVpylNyNHoG; Wed,  2 Dec 2026 11:07:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 98B5E408F0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796209640;
	b=aAXYCeiqq2Evz5N3cYEuBmvvaOH3o42rsgo5qg2950s/ZmXLzPiSMmDHsQrOzxfr5MI/
	 3Wa4HoYmQ3M5dM7jIwe67U6+i2onF31lBwmouwv+LtJacDkXhaY4JF2D2polNkf85ZDde
	 S/HTqKE5SenF/vzQZWqpERE2AGD4pyi+DcVG60amwQAdGZZwVf2wPcMVXyINdvWCODaeF
	 mo0pa2nHZIlx2rc6rjL5Uyf0bf9Gx06aKRyKkFeX8UT1L6C9GHTXslhcigpAN298MG0na
	 1TDi32UzkEDd6uFQKGkmpWmIzgqiiwQQ8vIJoSRJUbYRkbxFVCRY+iXw0JJ71JrhaMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796209640;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:X-Comment:Received:Received:
	 Received:DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Virus-Scanned:
	 X-Virus-Status:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=RSd2PrunFKrI6XIo937TSXf3mTYcuoftERemILnkvm8=;
	b=N6q6xbsHMe8vpU8507itb4GMpFTjqJTPau+px16nNse99b0u5spn9HiwTzJVz5xEfjEB
	 fTSDXAQ6X/2vH/Uyr8vfPKAeRAqmGOjUscSvhA+BnmD+1xZl0AJZZI9Sg+42Q+V1YmeDX
	 YjfhId21EMYmh/T4F19ckCMiP97kD940RqVyDfmq1kTVrNT+ugiArJItHaNAS/vApUUmD
	 +vYNSY9xaaxkVaxw+fOgHYUn911euObOKJlyGJZ6lyHIsVso5jbrdu4jzz8smGhGdGj5D
	 qfCexBftClcGxn0goVAGxcBIApyBsuVbE4SgtDQBoVOohqLLdJGDd+uF8ActrXjbQqg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=cherry.de;
	spf=fail smtp.mailfrom=cherry.de;
	dkim=pass header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256 header.s=selector1 header.b=UPkXdKft;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796209640;
	bh=RSd2PrunFKrI6XIo937TSXf3mTYcuoftERemILnkvm8=;
	h=Date:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ikZZanaRTksE75doP6TbNOZwM5Xw0Sf1Oo36L3A4lv4rsDs/RNmlCF0qgCDNopG/K
	 c1+xUn/DPYnvwtwFYXGc3oEACCARGZVucuPz+OJD0GHogry9v3hpML/9/bz/PqcoWv
	 Ehc+xujuUkAzXr8oVg0e4rvNnTcWeDAaYwHKXnFexls5XMgSBX+XiD995mmJiBNicZ
	 CyKnPPyV1zU1rimPwN0Vvxo5ftqHXCsoJL+YRBMkihIY1aH9795e1SXwtVAp2oe7sm
	 6vMA5hjxUqyzWy8A5obuMcqLR551emY5BDDL7jJ1UIxqOgkbC9BC8iC/yyHw4ijuZh
	 Zccq2Tsv4bczg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 98B5E408F0;
	Wed,  2 Dec 2026 11:07:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E236C427
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 11:07:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DFD1C408F0
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 11:07:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2BbktysGXUnU for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 11:07:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 96F11408E3
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:238:438b:c500:173d:9f52:ddab:ee01"
X-Comment: SPF check N/A for local connections -
 client-ip=2a01:238:438b:c500:173d:9f52:ddab:ee01; helo=phobos.denx.de;
 envelope-from=quentin.schulz@cherry.de; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: smtp4.osuosl.org; spf=fail smtp.mailfrom=cherry.de
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=cherry.de header.i=@cherry.de header.a=rsa-sha256
 header.s=selector1 header.b=UPkXdKft
Received: from phobos.denx.de (phobos.denx.de
 [IPv6:2a01:238:438b:c500:173d:9f52:ddab:ee01])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 96F11408E3
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 11:07:16 +0000 (UTC)
Received: by phobos.denx.de (Postfix, from userid 109)
 id 46978847EC; Wed,  2 Dec 2026 12:07:13 +0100 (CET)
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazlp170120005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::5])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits))
 (No client certificate requested)
 by phobos.denx.de (Postfix) with ESMTPS id F1F1D847DF
 for <u-boot@lists.denx.de>; Wed,  2 Dec 2026 12:07:05 +0100 (CET)
Authentication-Results: phobos.denx.de; dmarc=fail (p=quarantine dis=none)
 header.from=cherry.de
Authentication-Results: phobos.denx.de;
 spf=pass smtp.mailfrom=quentin.schulz@cherry.de
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cherry.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RSd2PrunFKrI6XIo937TSXf3mTYcuoftERemILnkvm8=;
 b=UPkXdKftf2b8y8NuFhnSR+KLgOC9yB8dQuBhlSUd4YCB3Azjqse+YlaaRl8OQ/pEcYZWq8gloL0/TM6JgeVnTWXa1H+6xle0zcDhhcEUYFIe85oCf67vlc4EcjICtJcXV47AiYZHmOxk+iJMPUdMxYFHPhU3d7AmIK7PQwfHtyE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=cherry.de;
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com (2603:10a6:102:4ab::7)
 by DUZPR04MB9748.eurprd04.prod.outlook.com (2603:10a6:10:4e0::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:07:03 +0000
Received: from PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d]) by PA3PR04MB11153.eurprd04.prod.outlook.com
 ([fe80::6b02:c0eb:95a4:3c3d%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:07:03 +0000
Message-ID: <8e275e6a-83aa-458a-abe0-0c94e734fa9b@cherry.de>
Date: Wed, 2 Dec 2026 12:07:02 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: Possible out-of-packet buffer reads: dns_handler,
 dhcp_packet_process_options, and tftp_handler read past received UDP payload
 length
To: Blake Jiang <blake970612@gmail.com>, u-boot@lists.denx.de
References: <CALA4Nctrr7F_W-50jYnKW_Up9k7OcM086_y65V4sTXzgpdvZoQ@mail.gmail.com>
Content-Language: en-US
From: Quentin Schulz <quentin.schulz@cherry.de>
In-Reply-To: <CALA4Nctrr7F_W-50jYnKW_Up9k7OcM086_y65V4sTXzgpdvZoQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VIUP296CA0006.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:34f::13) To PA3PR04MB11153.eurprd04.prod.outlook.com
 (2603:10a6:102:4ab::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PA3PR04MB11153:EE_|DUZPR04MB9748:EE_
X-MS-Office365-Filtering-Correlation-Id: c11e0800-2717-45a1-9a24-08df506464c6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|10070799003|1800799024|376014|366016|18002099003|22082099003|10067099003|56012099006|261026130827099003|261028144727099003|261026140227099003|261021121427099003|261026135527099003|261026121527099003|261102123227099003|261021123027099003|261021135927099003|261021130227099003|261022075727099003|261021133027099003|261022105027099003|261022113327099003|261022115727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: BlLMvX06HUcJsrz2rsk7feIw7JJ7Gw+1q1KK+CpphG5cchtQIlBzHp3LPtUCwCiSoJlMBH7eb1CHb7TmlvCyVH3FXFe7cLKMFkLRflb0Xj6xt880gg0TNOz4NC3ZFVniHpGy6JSfJ67k4w+2qpfjO81/w/Y9GYUqipxEADdUEfUYXkX2HgnPtC4/75vJ/3wuqaKSxD2QqF5Wwl0KeW9eeqHvRgbxRWlxi2OriqRkk+zbJ7tDOMNRDruzwIAaZn14Tyjqqlym8u2rpOHb3e4yN0K5B4/gdYkbZU+q7oAhY6dvlkDu0C+RoBgKo+LtL0/RlThh+NtF/qHyQfSzq7LkxUjR55cgeK4Z4KBVVfXnesTCucIYJGUOlQLP5LNMfpONdi3KBIQEphL1mgBOfzJiDOGzxDWdrkkkZrx0S7HST6iYFTsSl567bukf4/w1n19DVxfomrIxmoeh4O9Bn6f/qKy3hZ8mSMc9Nqou0OhT9Pd1D8Qy8//SHsKQzCEc2QP4HvNsaT4xPEKKh6gkEPEX2gh0lUR555E5rSNv6TRSDyHkrzJ5CKzXdcq7HnMDMeRFdcmvdGTs4EaLOzLNYKjqOELr7wZsyynV6R1bXBShfdwRnW9McyE6cPjrHn/kDV5c
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PA3PR04MB11153.eurprd04.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(10070799003)(1800799024)(376014)(366016)(18002099003)(22082099003)(10067099003)(56012099006)(261026130827099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026135527099003)(261026121527099003)(261102123227099003)(261021123027099003)(261021135927099003)(261021130227099003)(261022075727099003)(261021133027099003)(261022105027099003)(261022113327099003)(261022115727099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?elE4ZWZRb1EycHdlMXhkbG9ZMkRBd2RCKzI3bllLK3FuOWVzdGRLeHZFekJr?=
 =?utf-8?B?L214V3hrZHRnZnhjaDJXOVlPeVhQUFRSUkdIc1RMYkxtU1hSdFR5czQxSklM?=
 =?utf-8?B?THNPdTNjS3U5QUlqRllkWXpTT1dpRjVBY09JdlVmNGdsZTdXUUxCU1FoQ2hF?=
 =?utf-8?B?VUJvWCtzWHJUOVp0Skc3QzJ5VTNYN3VuTE5wQWJienl0VmhGWnRjaGk1RXJa?=
 =?utf-8?B?YlAzSzltMWZVNHdjYldxdVNxWjFlZnRZUTNsRWlBNGYxUytJNlVjbzk3di9P?=
 =?utf-8?B?aHR1WHk4c3RvbDNOejlyaVBLd3pJOGdWT2tFbEJoVzhUNHBkSW85ODZrdEVw?=
 =?utf-8?B?ZG1DanN2b1NYa0RNRmxuRE4zWERZS1RFWHVvWnJvYnFxcTZWbXNhZEd4azJN?=
 =?utf-8?B?bU9ubUsrdGtCaWk1SEp4TXppV0VsWGlCc2tHa1ZrN3Q3RjhXMlVBV0JDVjND?=
 =?utf-8?B?WVVPUzV3L1pxZEVERElnbDdlUTRTL2hvOGd5bm16a3E1OVhxRDI0L2RXVXow?=
 =?utf-8?B?elFzYVIvT0liKzREWmphTHBKSThLdTBvZTNBWUQxWGp3R1p2OFBoSUFoRFIv?=
 =?utf-8?B?WXhESkI3b00xek1OYmtlVmxwQlVJR2lVc0JJOURaTER3Z0FFeWdhYm80K2VB?=
 =?utf-8?B?UzR0TGo3a2lGQS96eDB6MnJBNFN0U0ZjT3FLZzR2c042Qk1ITHVQdmNWd1o2?=
 =?utf-8?B?aW5mMVB6dDU3WTJRV3FMMnkrU01rT3g1NkFqMnFiTm41R3VkaTN4dE5kWEVo?=
 =?utf-8?B?ekw5Y0FOaDhXaVJLMUtxcmg5Ujhrd2l0SCtUSHJ1YlFQYXcvSDFUZHNOdU5W?=
 =?utf-8?B?bGNvZVBjSGlhL28vdks3THl6dlFBQkhOQll3dnpTNzRObkZpaXc4L1B2ZEJQ?=
 =?utf-8?B?ZFZoU1djTTJKc2FKYWJGQjhQcm1ZaUNiL0tzb0ZmcXJJUlRSYmhvOFZSRVNQ?=
 =?utf-8?B?NDl0MzYyV2FHOEhKdUQ4U1JVVndYZ0l5UnNZZE1oZHo0Q2lISmU2d1NBUWpw?=
 =?utf-8?B?OTNrQnNpN0kwU2FoMHlBRzhSQ2FLbmlYQml3M2RkbkhoL1VycXZnNHRGT1I1?=
 =?utf-8?B?ZTJaNkwxMnQvOWt2YzMzaFRBQzVodG5sQ0lkZXY4ZTFuTkMzNWlkSUkxTFRN?=
 =?utf-8?B?RnlHVmhlWkxmczR2K2dEMHpOaDIzMHdtWExZUVpvRU5iSlJxMHF3dGx2b1RX?=
 =?utf-8?B?cFExZkw5elR2cnlzWE00T0wzUllCTnRHQ3lrOHYyR2FmYkhUUSsxM24xeHhV?=
 =?utf-8?B?UjRrN0g2VDRXOW4vUURUNWhjOHZrMFpzZ1JjNzN1ZjFleVdEdFlMdnU0a3JD?=
 =?utf-8?B?UnZOWi9UU0tLOFhQdHhUS2hxUmhHZXJDWm12d3AwWVZMdXV6RnNQWHk2MzU0?=
 =?utf-8?B?SzZkemdmdW9seDB6V0dxMGdDeG00RHFHTHpIN3FmVHlUeWVkLzhUM3R4eDB6?=
 =?utf-8?B?alNrY0NGSlZ1OWxCOCtBWnBJM1RBbjRjS1FGMjZrTlNZYjF1dEs3SG05VnVa?=
 =?utf-8?B?Y1IwY1gzeWUyck9HdXVhNHp3Z1QxYzRnWGo5ZVJ3Z0RXWHNjOWJ0ZnBsZ2pC?=
 =?utf-8?B?ZHhZWG92S1E0a3poYmpaaWVkaGdaNjF3eTBOeWIyWjU4bkJiNGduVU1meVZE?=
 =?utf-8?B?S1poVGdoMUdILy9QQVhFc3NZeWI2Ujg4cFAzci9uRUx5MEpOSk9rZ0ZXa0Zy?=
 =?utf-8?B?R0RUSkVwc0RXZkNNYXY2S1lRZW03QmZzUFAvQVZKR2VqL2c3aG9kYktVaXQy?=
 =?utf-8?B?aEFlMHBtWGNVQytFdzhuQWNkYjZLWUtOU0FUdnhvNGkybnN3TWl1VVA1UnpL?=
 =?utf-8?B?SE1lZXQzcjlDaXVxUmpveDJEd0dYTlVRR2xoMnJzL1ZHMTNhTFBiMDVONHBs?=
 =?utf-8?B?aTVzTnRvUXFndzV3M1BtSlhLYys3ajBpQmNnckZCaVZ3T09FUlJSUVk2MFhJ?=
 =?utf-8?B?UEx2Q2hLdG1kTmE4S1ljYzk2WjFGVUJZS3FuKzgvSmtyUHZzdCt1WVQ3Tm8r?=
 =?utf-8?B?TXk5Q05wbWpwYnpiazl4Q1dPVWVPdENsT1BxelNYY2VBZkQ5bHk1bVVmNjky?=
 =?utf-8?B?OGhLMGF1Um9OZTJIYVd0SktFQ2VuejlmMmdvSWpvWVk1QytCWnNkVGlYdTV5?=
 =?utf-8?B?VVhjdmQrbHdNL2trdDhyc1dJMzlzcklXRHpyTDhhQzFQT3A3UndoUHJuSjFn?=
 =?utf-8?B?Y08xSkVYOHlxS1lEcWtGR2NtZlFTcDFocTZRSFkrdHNvbTRqbVV4Ty9FcWJr?=
 =?utf-8?B?aXNtV0hVdmxSQnRkMWtGVHM3clZicmR5NktxTlV4d1lhWDBFdVJaL2RDaGR1?=
 =?utf-8?B?SVUraVNQT21qeERpb0VZWDByWk5wMWJVRXdtQVM2UC9Mb1RLdnBNdXBLTU5P?=
 =?utf-8?Q?nmmlCVOeaTnTrS4QjsyLqgz0+/s1Kz8DxvmprExsqC21q?=
X-MS-Exchange-AntiSpam-MessageData-1: afuDe665fV7sW694MyDEDgHHOsKnRwGj9G0=
X-OriginatorOrg: cherry.de
X-MS-Exchange-CrossTenant-Network-Message-Id: c11e0800-2717-45a1-9a24-08df506464c6
X-MS-Exchange-CrossTenant-AuthSource: PA3PR04MB11153.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:07:03.1563 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5e0e1b52-21b5-4e7b-83bb-514ec460677e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4gwkeezU97MEtLGiUnSROs6lfnoloGvORjccxxTu9sRg6ukd63Y64JCp/wefb5/fTijvG0nTO8nhogn+WLc5qxO9op75ozsX3ZEOuFQwZSw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUZPR04MB9748
X-Virus-Scanned: clamav-milter 0.103.8 at phobos.denx.de
X-Virus-Status: Clean
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_FAIL,SPF_HELO_NONE,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/30/26 12:43 PM, Blake Jiang wrote:
> You don't often get email from blake970612@gmail.com. Learn why this is important<https://aka.ms/LearnAboutSenderIdentification>
> Possible out-of-packet buffer reads: dns_handler, dhcp_packet_process_options, and tftp_handler read past received UDP payload length
> Description
> 
> In net/dns.c, net/bootp.c, and net/tftp.c (commit 40bafcab3bea0511eb3925da2f0fdc1df9758e3d, also in v2027.01-rc3), three network handlers read past the end of the received UDP payload inside the static receive packet buffer:
> 
>    1.  dns_handler (net/dns.c:188-193): Checks &p[12] < e (>= 13 bytes left, i.e. 12-byte RR header + 1 byte of rdata), advances p += 12, and executes memcpy(&ip_addr, p, 4) BEFORE checking if (p + dlen <= e) (and without checking dlen == 4 for DNS_A_RECORD), reading up to 3 bytes past e:
> 
> // dns_handler, net/dns.c:188-194
> if (found && &p[12] < e) {
>          dlen = get_unaligned_be16(p+10);
>          p += 12;
>          memcpy(&ip_addr, p, 4);
>          if (p + dlen <= e) {
> 
> 
>    2.  dhcp_packet_process_options (net/bootp.c:971-985): Computes uchar *end = popt + BOOTP_HDR_SIZE; instead of bounding end by the actual received UDP payload len passed to bootp_handler, reading stale RX buffer bytes when a short BOOTP/DHCP packet omits 0xFF (END).
> 
>    3.  tftp_handler TFTP_OACK "windowsize" (net/tftp.c:528-529, 545, 576-578): Line :528 (if (!len || pkt[len - 1] != '\0') return;) and loop guard for (i = 0; i + 8 < len; i++) (:545) keep 7-byte option names in bounds, but "windowsize" is 10 characters (11 bytes including '\0'). When a TFTP_OACK packet ends with "windowsize\0" at i == len - 11, i + 8 == len - 3 < len enters the loop, strcasecmp((char *)pkt + i, "windowsize") == 0 matches using the trailing pkt[len - 1] NUL, and dectoul((char *)pkt + i + 11, NULL) (:578) reads pkt + len past the received packet.
> 
> Reproduction
> 
> Found by static analysis and confirmed by reading the code; not measured at runtime.
> 
> Suggested fix

If you have a fix, send it in the proper format, c.f. 
https://docs.u-boot-project.org/en/latest/develop/sending_patches.html
