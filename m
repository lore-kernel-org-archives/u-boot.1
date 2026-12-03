Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E7D9606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 13:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KWHHA3on
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 700A161AC1;
	Thu,  3 Dec 2026 13:19:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JvxTulzDJAQX; Thu,  3 Dec 2026 13:19:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B758C6179E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796303987;
	b=ebgqkS7I0NFnHPGd663ySYYZVJtELwq0m1CtXr6z4zakMShkGX0t0DUavv/YHTCYkfQy
	 w6g2TNNngHznk6vZBTAH9NN0DM+S44mT0I9LwnCGz/rZ0U2eU8RoUU3Hs9y7IZqJ3qMde
	 gl3kLhj36RZWCuRp2JPLNsMn6Cj4rPYNds2+fHU3MDfVILy1H8slmmMMdh2372wE2/e0L
	 +RIIdqBjP3NrX87pgFX4hgI1KuTch6APccYD26Tnwe62TWtsTuoYIgmjUsOppGYFkSUBM
	 XhYsQDzJOxNzsfx1Tnv43ogk2/xFVvRBLmAQ2CqhG13QMje9GkUzvoCHhhLfnJbb+mw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796303987;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-MC-Rep:
	 Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:From:
	 Date:Subject:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6ayf9uyePs37W7PYdy1BnZI5kvqdcA1GXJ8EE/a6nQA=;
	b=Y1DaqELvzQy+mo0WZTsn7zsghH4yq86dGHXUZtdLd9tqEpvGlS274QtRZcMhnyuALMfI
	 GQGhGu8oyUUAWBVsDv5ZuaYaNobcKUtca9etND9ONFqO09tsH6xcT5IT4Cqaxy86OoQzq
	 ZHolMZ87BAI0DCm1q4Qk2KCw0pzCuxA4YQz5Q6S8/zu73H5HMskMZw4O/5y5os53/PMME
	 upvh4thW7clRrwkBhvC9BhKu5CAjrLXaelWci4CyONGpGYZReCR11VmPYUWXPwk3Mh1VE
	 d+uIC24WcO8s3rKkWejkFVIosf7p+rIWEvmwBInLCakgI/s7H7whvNBmyp7NILkl9bA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796303986;
	bh=6ayf9uyePs37W7PYdy1BnZI5kvqdcA1GXJ8EE/a6nQA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KWHHA3onwk0SAp3oVT95mol5UuZe/v1HId/jjKEC51Kbz6oNXdUfUdkk2VHDnT4i7
	 9x50zmWvX2Ezn/0gIe4jp5fGNDxwzfr+GICNYij2f0GqI2/AyrekJtLWBRTdfAEnxT
	 RcJtpMJVlR6rNiuL5FiIz2tCRd7KFlrHDYrf3PLrGwtsSDO6xHwfXJF5JvWnCoAf9V
	 B+CsfQh3b+ycCPGRzv4tMN+E007D4CRrhrzWG6wF/wcnwSuxZLjkUAOpZxbeFb+o8n
	 9mnS2Uut4rAZixLCEiexPtKm78fdAFZMnVjwUlcdpql+ktz6J2+8g3h6/OQsydZcdV
	 NKQAnaeW3CuKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B758C6179E;
	Thu,  3 Dec 2026 13:19:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C0160158
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:56:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A5EB8408F4
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:56:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8zVl69cJItWh for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 08:56:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5D99C406A5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5D99C406A5
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:56:37 +0000 (UTC)
X-MC-Rep: binary re single
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazon11021077.outbound.protection.outlook.com
 [52.101.70.77]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-9-LVjkQZ1EPbmiyQKB3s6jew-2; Thu, 3 Dec 2026 08:55:23 +0000
X-MC-Unique: LVjkQZ1EPbmiyQKB3s6jew-2
X-Mimecast-MFC-AGG-ID: LVjkQZ1EPbmiyQKB3s6jew_1796288120
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by GVXPR01MB11721.eurprd01.prod.exchangelabs.com
 (2603:10a6:150:2c2::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 08:55:17 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Thu, 3 Dec 2026 08:55:16 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Date: Thu, 03 Dec 2026 09:54:27 +0100
Subject: [PATCH 1/3] usb: ci_udc: ignore a completion on an empty queue
Message-Id: <20261203-bst-main-ci-udc-dequeue-flush-v1-1-7b3279b0a4f8@data-modul.com>
References: <20261203-bst-main-ci-udc-dequeue-flush-v1-0-7b3279b0a4f8@data-modul.com>
In-Reply-To: <20261203-bst-main-ci-udc-dequeue-flush-v1-0-7b3279b0a4f8@data-modul.com>
To: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org
Cc: Lukasz Majewski <lukma@nabladev.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>, 
 Ye Li <ye.li@nxp.com>, Boerge Struempfel <bstruempfel@data-modul.com>, 
 Boerge Struempfel <boerge.struempfel@gmail.com>, 
 Xu Yang <xu.yang_2@nxp.com>, Jason He <jason.he_1@nxp.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ZR2P278CA0032.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:47::8) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|GVXPR01MB11721:EE_
X-MS-Office365-Filtering-Correlation-Id: 563ed89b-8a32-4d28-fa03-08df511b26e4
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|376014|366016|7416014|23010399003|1800799024|55112099003|10067099003|56012099006|261022075727099003|261021121427099003|261009223027099003|261102123227099003|18002099003|22082099003
X-Microsoft-Antispam-Message-Info: ApzgvpZPr/Nhj+fEh8ix0DI4f5KydFHMhY9STkWJG41CNsXJ53BchPE4cKj51dMarwqkBLWiQDO1njt3p4PwOw50AaNqdypVzRa7bpSynlmfy19Kbl43b+ruV5/oijdF2Jp0hwyUXKUtQHRUabyOo6+x2r2GHD6e3KBGjm6ESm1KkhbWLkAolVRUsOmGn5rWFSOmZoaV0UPzikq1IGX9E/Ch8zgdxhLfk4X2/Sckoe1T/1CrIOl45n7sYDWDQWH1WxsbOJ1pnW8aSONsSxE5mAK0DDlhB6gkCTvqok3VoQOxCMGv5DemhKmvUYfumQwOgi0BEHiWARArO5WOt7oYw0jxzAcNR3gsN3wQ8cg4ouetYc6Ct8eRnhCFR0v0VJoOTysyWW+QwpTi/8eP++asIBYr9P20oPAUrtS6IlC51ZsH00Rk0GFogmAZR+gbcdW/Gog2hoBk8Js1h0BIMC1EP1XoPNqBdDJXIX707NDpDUleYw6Vh2SaaTYYz3XX8dmqfS0z8jfX18ZI/H2NCMXOyZNbU7uqNJAB5ENfxDonkx3eF2iFWzSZzeSze2unAAyOScsY5P5YSGNosC4MQ36PUqbaWbRgo4Nai3tymDIH6NNLwPrEZs9KRJk7uxI4CMGdqd3ela08datwYpY9fHYhxRsSchL1DRYgeqdz7SNzqfc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AMBPR01MB12905.eurprd01.prod.exchangelabs.com; PTR:;
 CAT:NONE;
 SFS:(13230040)(10070799003)(376014)(366016)(7416014)(23010399003)(1800799024)(55112099003)(10067099003)(56012099006)(261022075727099003)(261021121427099003)(261009223027099003)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dHM2NS9wemhJNjVYeTZ3Zk44RWl6OXozR0NoUjA1RWtUUVIvQWQyczF6M3Nn?=
 =?utf-8?B?K2YvSUJvT2t1MHdEZko1cjcrNTZ2Q0RyRnpPdUVKTnlwLzVueVFqQUk5bDkr?=
 =?utf-8?B?aVZpQTBzQWZjTGJaSDdFVXR3eC9zeXhoSHo2V3VHUzF6L2t2c0Nvb1o1azRR?=
 =?utf-8?B?V2ZNSmJDOW5XUmlweW12WmRhTGdHWVBPSnRuRWg0ZGxibmh4RkEwTllPWmQw?=
 =?utf-8?B?QTBmZFFDaEJURjdvbmwvYVYvUVNsZGRnOXJDb2ZYd1FGM0FaRmkrV1FsWS9n?=
 =?utf-8?B?RU1FbjR4Q1NqR0dyMDRrd1FuejhnTGRtZjkxSXAvQmZwTHcvREhqd0lJNXVQ?=
 =?utf-8?B?bks5N292cms0Q0lzNmNCRFhHb0ZMNmpxalV4b3FVc2xUYTlTbzlWVnkyVk1H?=
 =?utf-8?B?VlI0UHNxWUx3M09JTnVvbWMxWWloZFFyL1hzQXJ6ditDYWkrQlRHaWhQSVor?=
 =?utf-8?B?MW4vZmRjbUdsVDhnbEZJYnl6bWVjSGQyZHNNRjMxOHhQWU5wYUdCem52a1RX?=
 =?utf-8?B?RFVxRVYxd0lyU1ZvQlplOTQ5NkFYTCtyRXhuUHdRblBmeDVpb3ZHNTR5OUUy?=
 =?utf-8?B?UGVkMUdISnQrN1JGeHdQbE1uUDdoMjZ1Zk51YUlZVVlobk81YnpJdC81Q3Bu?=
 =?utf-8?B?OE1PaFQ4aS9hYTM0LzQ2RWV5dHJQYkVJNjFVMklKWGVxcGpPUzhScC90djdI?=
 =?utf-8?B?cERiV0Z6Z2ZiazcyM3pCVUdUZjR1NCswdHZyNmV3VWQwZ0l5alo3cS9HUGNj?=
 =?utf-8?B?bXVzYzhXTXRtRE5vaHBlVjRDditrc2lRMFhTa05EM1VPTUJPekVPQlUraWVa?=
 =?utf-8?B?MkszQ3JJUXZrNEF4Vm5aT2JXMjd0QlNEM2xyQWYwL3c3eEVFWUdKVGU0cnY2?=
 =?utf-8?B?dVkzcFYzZktVUlRpUlh3WEVZS2Frc0lvQmJvbytVMTh4WjRsYXplRnEya2Zh?=
 =?utf-8?B?VnFhM1k5Z0tNRmpEcDJoNVN3Nk95VTNlVHF1NGhFa05yRUhYMkp5d1lzZ0x0?=
 =?utf-8?B?c3UrV3ZFdVpvN3lscGljNU5rYnExOXhTS2cyTkh4NDBYbW1JVHdFQ1NzOXVh?=
 =?utf-8?B?M2xjQ1RqZDZXYTRSdmx1QVhwbnFkaGJvR210RkJnWDB4M1Erc0NoczFtYzky?=
 =?utf-8?B?TjBRcEpBYUVJWnhRNHVlTDlEWm5yWDBQWDg3NTArVmV6N0tKanVIM2FKRm80?=
 =?utf-8?B?Y29MQmR6VjdMK05DYWg2L3V4MDNUOW9kbnlHZEpiaFgzOXNkSUYvWkw2ZHhD?=
 =?utf-8?B?eDFsNHN3YlZQMDIyN1ZMaStHV2VhWEZyTnJnbzBQTFVhR1RqL21YcktjeWVG?=
 =?utf-8?B?YmJaMHhDdytIZ3o5MjRKNzh2cDhjVzArM25NTjRtMVVMWXB5bnQrL1NmWHlZ?=
 =?utf-8?B?QStJUFhNN291WVhCRzIvbzBWQS9UQWk5VTZMOVkwb1phOWJlTExYeU9tNUtQ?=
 =?utf-8?B?b1NRVGpURDNZNFJ2SmppV2NtSWpuSVY5QkgzMkV1VnNKWURpKysvcXQrZkw4?=
 =?utf-8?B?K1BhWnVVWE9TYzVCVnhHSjgxLzZRbmE0ZDE5dUp1VFY0MHRhdDFubGJLVk5h?=
 =?utf-8?B?SFhMMjcvN20vYnFXV0pNQ0Z6ell5SXl4UU4zYzlxeHpVMTdYUzNER3RkSnZK?=
 =?utf-8?B?andhcUtucDIwd2IxNjdBWHdTK2JuSDhvcVpnclhFV1hjQkx5dlBFc1Y4SndZ?=
 =?utf-8?B?QmVhWm51MllsbWhoTDJpckx0SkJSVC9NY0RUTWtNNkNMQXZKdExSR2dNeGsz?=
 =?utf-8?B?Zm5Sd21UTGRjZFVXaHE3b1BoRUhkYzB6VWkyWmFKQnQ3VHl1c1ZFRG9sOVRD?=
 =?utf-8?B?Sk53b3pNeWdGVGJLZnZvSCt5WnZvamNtM3dWaHhjaGExS0lraXFPOEpmL0Vy?=
 =?utf-8?B?RXdIdmUvbCt6eUR1ejZvMDJML1NkeUtKa05OTmhlcUpFNW94T2lsZzdMOEpV?=
 =?utf-8?B?RDlzendwRFdkcFhRWjBRVVFFRjRZTVFFTUdsakV0VTljdkoycFpsMC90cUZj?=
 =?utf-8?B?WDVrMGZkRVhkQUlDME1BL2p1blhZNmRWQmEvSmdseHpoUnZTZGdOWkpvQ3BU?=
 =?utf-8?B?VGxyWSsxdUFkQU4raVJNamVwSWVvUm1QNFR1UE9HUnVnNXN6aGUzcHgvRFNR?=
 =?utf-8?B?emxhOUZYUVNHRUVVbTRzRUs0Zi9waU1aU1NsNzVtOFZ4eXI0a3FETEhMTGlV?=
 =?utf-8?B?TS9kQk1jbkcxdmh2RW5pcVFyMTV0dWN4UTJDQ1BNd0dlelRVZ3NwU01FdDNQ?=
 =?utf-8?B?Ui9RK1JNSUtpZktTQXByTEg3OTcybkw4Uy92ZEd6UGdsUkJJajBobUNzS1V3?=
 =?utf-8?B?U2w5b0RMdGQ4RmdLQTluanMxUlQrRlIzSWF2UkFza2VHUFk2NjVESTV1UHdN?=
 =?utf-8?Q?et+vQM7cU6vyvzNdEzl+14Xr9C1h6C4lp/kP7CRC4QPgV?=
X-MS-Exchange-AntiSpam-MessageData-1: RFc1QbVva6er1PwIYQMjR6hMXz1mhq3/Tak=
X-Exchange-RoutingPolicyChecked: dwok9199K/6rki9I1PXBIHUtqBg0T7VWgl68Ulwpty9zEtl0Uyohto1ubeyEUrojog2kzVaPkI2vtgbn2c6XxXpkkbGnRH9O7Xg2C+1YVPOirRehuWjLCQuhnzdg9NoUD22VDCv7rmMPrWTDSn/cUGAJUbnDVBBcxxuWL7cT6Jwnu4nukD8s5ll4d8ehR6n2U1QYK04QLyUjtpuh6vLHolP+lIemgBO0LsZkp2YSMskBjso0Y+wvKGdd/EvOY5PGL3jpYAvDYOn/9y8La6w1ewxzMXYiWFPxDhuNvriXWjTHLFuN1tdvyos3J2URRmNqDha2NcgqP94FbTYvDDJgKg==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 563ed89b-8a32-4d28-fa03-08df511b26e4
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:55:16.9278 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pK5ldoBq85lOzZBfY7xkq0m0oOMvCPmuk2gV6zdfaD23QI776ksaBUICLKgb+3mYU3ERUHnugwC5wEpGn806t8B70Qtw0vOIYAKYv2xQLwA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR01MB11721
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: LBapXmN-QyIV3tfWSDpe5b99P2u5nNNwYZ2Qs7vfKBs_1796288120
X-Mimecast-Originator: data-modul.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Thu, 03 Dec 2026 13:19:41 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

handle_ep_complete() takes the first request of the endpoint's queue
without checking that there is one. If a gadget driver dequeues the
request the controller works on, the completion interrupt can still
arrive afterwards. The list head is then taken for a request, and its
garbage complete pointer is called.

This happens with the mass storage gadget (ums) when the host sends a
Bulk-Only Mass Storage Reset: f_mass_storage dequeues its pending bulk
requests, and U-Boot stops with a synchronous abort in
handle_ep_complete(). Return early when the queue is empty.

Fixes: 70eaeb03c1fc ("usb: gadget: ci_udc: implement usb_ep_ops dequeue cal=
lback")
Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
---
 drivers/usb/gadget/ci_udc.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/usb/gadget/ci_udc.c b/drivers/usb/gadget/ci_udc.c
index 53796887dac..276e742f486 100644
--- a/drivers/usb/gadget/ci_udc.c
+++ b/drivers/usb/gadget/ci_udc.c
@@ -731,6 +731,12 @@ static void handle_ep_complete(struct ci_ep *ci_ep)
 =09in =3D (ci_ep->desc->bEndpointAddress & USB_DIR_IN) !=3D 0;
 =09item =3D ci_get_qtd(num, in);
 =09ci_invalidate_qtd(num);
+
+=09if (list_empty(&ci_ep->queue)) {
+=09=09DBG("ept%d %s: completion without a request\n",
+=09=09    num, in ? "in" : "out");
+=09=09return;
+=09}
 =09ci_req =3D list_first_entry(&ci_ep->queue, struct ci_req, queue);
=20
 =09/* Check all dtd are completed, otherwise return for next irq process *=
/

--=20
2.56.1


