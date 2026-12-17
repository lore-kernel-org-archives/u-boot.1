Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4194606A332
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Lw+Yu/8a;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=VYCGoWSd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F2DA8222B;
	Thu, 17 Dec 2026 13:32:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EkGGjXWi9lsL; Thu, 17 Dec 2026 13:32:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DD7F38220B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514364;
	b=HvnoQXsEAEtDAF5CYb4q5cYIxo6mTM5K4DwwZ2oJQ3s+WXgDLPW1wjOFcU4tZExWMq3u
	 xO3tyW7uDs1cWta7UwZc6Hvi2FNrhsfubEdyJXT23IQR2yMCnLLg+MoFzxD2Xx4AZEPAg
	 VWDGliEd9RYCvoxiZwyR680RfojblTmN+xE5C/x+XcS8048bT8s79z5EBrnQ3frAUSXJn
	 8QOPz0GKxkCFs0E3snsy36RW1S8KiGVVodZhMlmcjN8G2BeqvmrKkm9aLotfxStgWDT2O
	 094MZfYSNBjkbZoKjjttyJr7VKAXtRwh82btLLiAQ8ARj4M32yWRB3/zbyFuPd+i3lg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514364;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:X-Mailer:
	 Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=SPKmug/nTr2xE3FkofiWTZucH6jMqyMQWC1wFhgUcq8=;
	b=lc314S7u72+hk5YDuXJDQBWdGwXD/RWHeS5ogVz2rMj/5XcRPtpARKBQ4Cc2ZCS+S4Rb
	 zzIspeAagZl4oMtJvJzMexWilTzleD6MO0DeE2IkHoesS36tu1aFKMjmEKYBPfghChWWG
	 LID841puY6HP+k//Ve46w7VcPK6w8C+F6IbN7HEZVuiv5nOqimav/ggPq/FPHjD67Df7B
	 LLz/Z1WnMljAwbQIjOnNdBQnSptTQq/LM7T5qlYJsXMBluC0fWG/RGcMtIszCCtQP6UuR
	 d0/cHIblI5jp+fggH0TUfQKY6d0z+65Om6IHQW1DbZrHs62yw+n0RRwCCys16M5sI/w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514364;
	bh=SPKmug/nTr2xE3FkofiWTZucH6jMqyMQWC1wFhgUcq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Lw+Yu/8az8bAJrLYjQ5qT0iywagBHkXlTQNVbCX8ZnqyePbXnOubzGFUAolAHYjC7
	 r4d/pg+rv3YPzBWMs2P7IssixEHS+2UZtrgxfkeuD4oxYzv87N4kpiHnhNawPtQYqR
	 YRfwQz2iLEJVDUPKqkAbI1mT6AenBzG7b9CFcSeUjRYuurgz7vMOKHxrV7crrTYfZ0
	 mFf062iBYr5ecGGngT+50vW51i1So9OqXc/4GiUM0NDsTAQ2Eo1PnOr+s0HGEQtbBG
	 GEIxqV6KivKSI40Xy/X4N5dgX7S9Ztfvbi5Alby/BPEoiXCj83oLwqzF6JqV6otfuh
	 yZYYnFwp5tjbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DD7F38220B;
	Thu, 17 Dec 2026 13:32:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D0EC0E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:50:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CED9160709
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:50:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jLw9pspFFZUz for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 03:50:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E5F80605DA
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d001::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:d001::1;
 helo=sj2pr03cu001.outbound.protection.outlook.com;
 envelope-from=andres.cera@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=VYCGoWSd
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazolkn190120001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d001::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E5F80605DA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 03:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SPKmug/nTr2xE3FkofiWTZucH6jMqyMQWC1wFhgUcq8=;
 b=VYCGoWSdZQ43/7HeEKHROcrzSGtm7S2dmHeWr3eb3cb8qTi26pV1HJEpXl5EZ2Pox6MsNHNe4DHnFilMthC9SacvK9gVJpUyAL7+QBkVOSWoNAQ7i4MIcW3IvHi8nNqMfoj0stdtIT8NpW0fSSaybafPbEOE13h1gKu/USc1Bb9mQd++kE8ahmnIj0bacpblHqSv9WeDcsyc7b1WfdBdjYldC5dICJRrozJUb0ijDLjSv0QUtD1YbbDmfCKGmi+DCQgFrOMyZG8bWpus5e59HUAXECny3AhjJzlQKTfn/QldEKj5gNvRlNTTlJA1CtKg0oTikMv/X5egqRR2/s6ttg==
Received: from BL0PR07MB4132.namprd07.prod.outlook.com (2603:10b6:207:4e::18)
 by BL4PR07MB10449.namprd07.prod.outlook.com (2603:10b6:208:4e4::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 03:50:43 +0000
Received: from BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa]) by BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 03:50:43 +0000
From: Andres Cera <Andres.cera@hotmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>, Andres Cera <Andres.cera@hotmail.com>
Subject: [PATCH 1/3] usb: tcpm: fusb302: Preserve queued data on RX re-enable
Date: Wed, 16 Dec 2026 22:50:35 -0500
Message-ID: <BL0PR07MB413220A624153955A72CF30BFB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <BL0PR07MB4132C1A0A1BF2CB89289D386FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
References: <BL0PR07MB4132C1A0A1BF2CB89289D386FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: QR2P297CA0003.MEXP297.PROD.OUTLOOK.COM
 (2603:10b6:3d0:6a::20) To BL0PR07MB4132.namprd07.prod.outlook.com
 (2603:10b6:207:4e::18)
X-Microsoft-Original-Message-ID: <20261217035037.2148466-2-Andres.cera@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR07MB4132:EE_|BL4PR07MB10449:EE_
X-MS-Office365-Filtering-Correlation-Id: 64a59b50-98e6-407d-db52-08df5bf0ec6e
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|41001999006|24021099003|8060799015|25010399006|260925184616899003|19110799012|51005399006|5072599009|23021999003|15080799012|25031999004|6090799003|12091999003|40105399003|56899033|3412199025|440099028|1710799026;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?S2MrVGRiaFVHZVF3M3BVdnNOeDJYZGlFUDFPZU5uc3p0aVh0SEZ3K0tCWWZL?=
 =?utf-8?B?ZFE1aEljVEQyeEU5Vkw2YVVnakFRK1o1cHNDUDI5aXozSW0xbmpmWHljbzJa?=
 =?utf-8?B?WTRrN3hDa0hzclYzWExtQnRlVW1VVlRjakxnV0tLUEp3REZJRXJjSTJmeHlt?=
 =?utf-8?B?enJqdmxqd1FEY1BzVUQ0N2pacDFFZjdSZVF3bE5RblcyeGh6eFNxRUowR0VE?=
 =?utf-8?B?K1dJc0R4bGhuUnUrd2Z2V2ZwQ0txd05PZDlDZkFxZnZ0ajdKbFVyczFjdFZ5?=
 =?utf-8?B?RzB1ZUZIcU5WcWx1N0VCWHZYaXB0SUlVWTc0WldIaGdqZEhtVTZiU2JOK0V3?=
 =?utf-8?B?UVJxckVvODFkd2sxOGxCVmh5b0ZDakJ5dEJvUElMcldENnlObks4Tytlbk9i?=
 =?utf-8?B?T0lqc0RlM0RqWWt5cCtBeEppTThoSW9hSjN4ajUxQTloQkVqYXByZEorcGxI?=
 =?utf-8?B?anZ5T3cycGNqaEhyVlE1OHlDdjhuRFFyaVk1alpzTFhldFVLUlZqcjR4ZHBh?=
 =?utf-8?B?djFJWmg4UGlWYlJXSGlKcnBVTnZ0bXpRR1Vmc3pwY0lWb2ZWMTZBdmlJQnEz?=
 =?utf-8?B?WGZZQjBVNHFxNlphcFNSbXRVMWw5U1VHRUlxUjQyWk1sQVA3aG5vb2g0YjMv?=
 =?utf-8?B?R09maUZzbDc2ZXJBcVQ5bWo3UzZneFJwdjNyUTFQUmV1QkM2a0pVQjJKMXkz?=
 =?utf-8?B?YWhNTFprcWhqcnYvUnB0MnZlb25HZm1TVHFLdE5HakxYT3A0RWtnc0pBYWpO?=
 =?utf-8?B?alJOT0JncERuUTBkZUxHeWlrUmRtMnRJRXF5NU1hK1R1aSttaHNxNUJ6Sm5J?=
 =?utf-8?B?ZU1NYnZuMmVWZm1lRDFTeGI4Wi9oOXo4VHZGampFVmJQN1ExUzhpMHI0SUxU?=
 =?utf-8?B?NEEzTU8yOVY3RkM4Q3NDLzZ3dm8rNkRQM2RWdVhyeHYvK2tmRUNZS21YVlNP?=
 =?utf-8?B?dHBFU2tyYUVzOWo4M3lwL3dIWi94VCtlRmxlSDJHRWIwSk45YzdDYXczU0xV?=
 =?utf-8?B?RzhhM2VmS2FtcFBBUVA1UWczZFRPZjZHTlIwWE1jTkVuaFZNZkFBRmIwV3FC?=
 =?utf-8?B?dzUvWC9sZDBWOTJSNWt3RjNtQThRbG5iRE1JVWJhS08xb3EycCtJWXlySlpX?=
 =?utf-8?B?ZHNlemd2S3krWS9yT082RTB3NlNTWW53TC9RMi9EQy9RL2VTdCtIMlBhVUs5?=
 =?utf-8?B?U3hKNzF0WDYrbWpPU0cyZlU1UnJOckFqUVowd3hUV2RLcVRDanpwUm9CbEFk?=
 =?utf-8?B?UkZkWFZGU1J6K3lTOHdSTzcrc01QaHhvVUQ0SktrZndDL1NBTUxrU2RPRkpJ?=
 =?utf-8?B?UkpZdGo0MmZCWUc5UktEV2grRkJmSnFYRmZaVDI2LzFxaWJEM083L2hyTmli?=
 =?utf-8?B?UGtteTVJeWowbitvTVZsL05nZU1UZEhSRytncklzTWxRWk93SHVWT2lmQWV3?=
 =?utf-8?B?bDRFS0RjNGNTRFRiaTdsYzJjSzdCZEtYSmlhRStnPT0=?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TzFZTDcwb2R5Z2k5aUUzU1dOcUZudHRzSi92WUlySGhIL2NlcXFrYjY3cHJu?=
 =?utf-8?B?dFozNEZhcjU3ZEo3U3lzaWpjT3FBcm9xdWhUcmNWSWdyalo0cEFHVmx6MlRQ?=
 =?utf-8?B?NElZMGI0NGxSN01QSFlrUFVMTyttRDFXOEVzTTdydlNrSmhIQjBHeUZRUkZK?=
 =?utf-8?B?RnMxNkVXcStGRkNqaDZSVFRKSG9GbW1rZTJkVDhqcDl4aFkvbmg5QW02TVl1?=
 =?utf-8?B?Mm9IbGhDN1NjTFBkY3crUmtjMytkVks1VWhNWkJjQVlWckhJMTM1ajZMRTB1?=
 =?utf-8?B?UGJOSWtWL0FNTFliUEVUcHhuMDZuM20yc3hXdVdmcVNXRmVtUWVWOGhvSlN5?=
 =?utf-8?B?d0RBSDgrMmlQNytSWWFucXRrZjFIWHBtWGJYZEJuelZJdW1SbUpvZ0hsZUdz?=
 =?utf-8?B?dWhDdlhDelZaRDB4ZUlqaGl0WkVGWE0zaTRmWjUwVVBBZ251U081S0FWMTZ6?=
 =?utf-8?B?d1BPWkxQQVpNb1J3SWl1aGwvR1ZCVHB1RkdMYk9EY2EwMm9UWDFLQkN2dVhZ?=
 =?utf-8?B?T3ZJVG5aOFpaT2hsNk1YQ3kzUEdPV1g4WGtlNTMrK096SWFkc056SE5BM09E?=
 =?utf-8?B?WnBzSHcrTzB2VWhWSnBqTkF4ZVh1SytiWm4rVkdQcERZVUNyS0JHSnQxSmQ2?=
 =?utf-8?B?bVhhK1pwbUxxTTM3Mmh6RE1uZzB4TmJHM1FJK0NVUkFLczdFSjRNQXlGVHNZ?=
 =?utf-8?B?d1o2T0ZaUlYyb2g1bjQzbjdEVnFFc3A0YVl0ZWtEM2NNR2pkaWVnQzZvdWpU?=
 =?utf-8?B?UjhXSkJlTGNNOVUxakNnOXBYV2RnOHFFYzh6Z0pCTG5qM1lPcGtaVUc5NW9Y?=
 =?utf-8?B?RTY5dE1Sb3BKTTA5QjdaUnFQT1Fzbzh4NlJ4TDFsQmtUemhVUEQvMDcwbzN2?=
 =?utf-8?B?dnNqNm1hdnRjSkdFS2w2b3R6Ym9vUE1RMW0vN0RXai90cU1TY3l3bWpTV3pL?=
 =?utf-8?B?MTRKbDVRYy9WeDZCRUhKNFlNcGpGRmppbFJlVUw2NTA3WjY3Z2VlcGVDckdv?=
 =?utf-8?B?V0JvZStoaWNsYVhkSFVHNVdZbGFvNnB3ZkcwWjVNNHhCVnB4ZGU3dFJTVUJP?=
 =?utf-8?B?cWFXb3k1OHk4ckdPRTBnbXNRK3B6eFhRL1hQNE5OQXVvbDNkVE8ySVN0SGdi?=
 =?utf-8?B?aEJIUmUxRzRLd3BqekNEcmpuWVVmMFh3ckI2cFJmN2Y2REpsb1lnWjQydjRM?=
 =?utf-8?B?Vy9lU0lpS2VyWGZMT0RYemUzT2x4SnU1N1VvTmdHTTVTMDhIOFZrOS8xeHlQ?=
 =?utf-8?B?V1pEczU1dndrTVdlSU5yYWpvZzdaL051SVJSbThzSWxUUnVFckVWZ2FvWGs3?=
 =?utf-8?B?UTJOYVQ0cEI3QzhKMTBLYSsyNnhJNC9EMWl1RFBwZG1iMUFtZ1lWWklsZm9i?=
 =?utf-8?B?UUZMeks5eWxKcjR3WVJYaFhyRUxXc3dXMFRIZzQ0aHA5VnlLMGRjTWpqOFpJ?=
 =?utf-8?B?MnJ0b1ljdUhMTVlyNVh6WDQwZzdPU0w5L0dOaDZsVnZtQVdqenZlZVZHSHNs?=
 =?utf-8?B?amlvSkNXQjg5OUtlQnNONHJCR3dHZDlEbVFNVTByVExxbWFqeS8zQUo0eXND?=
 =?utf-8?B?eVkrVzc3alVHeFhwNTFBcmEzZ2xMMXMxSEVuSW1PelpZQzVqY3NhWXdoNGpD?=
 =?utf-8?B?THRHUTd5YlExVm9TR0ExdWZUVmxCSlZwcWpiVWM0R1p4MXJ6cmY4TWlSWCsw?=
 =?utf-8?B?b0ZHaERXODlZbFFINVFSZ3hxbmh0RE5SbVpNa1dxTFluQjhtb1BWT2lhQzFE?=
 =?utf-8?B?L0xnREluSlA1RHhnbGJNWGNHYTlwUW50a3Azb2UrMTlkSDN4VjBURG52TnRj?=
 =?utf-8?B?ZkpvOTlibTdmQXc1K3p0N3J5QVU5VUc5MjlGdzFUQ1M1RmJ2ekZpcU5vMHI5?=
 =?utf-8?Q?7dDZkxPACKtD0?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-13ed7.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 64a59b50-98e6-407d-db52-08df5bf0ec6e
X-MS-Exchange-CrossTenant-AuthSource: BL0PR07MB4132.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:50:43.1681 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR07MB10449
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TCPM enables reception on entry to SNK_WAIT_CAPABILITIES. When a
Soft Reset is accepted, the next Source_Capabilities may already
be in the FIFO and acknowledged by the controller. Flushing both
FIFOs at this point drops that offer before TCPM can request power.

Remember a successful enable and leave the FIFOs alone on repeated
enables. Keep the flush on disable and on the next fresh enable,
including after an unsuccessful configuration attempt.

Signed-off-by: Andres Cera <Andres.cera@hotmail.com>
---
 drivers/usb/tcpm/fusb302.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/tcpm/fusb302.c b/drivers/usb/tcpm/fusb302.c
index fe93ff3d..c0f143f8 100644
--- a/drivers/usb/tcpm/fusb302.c
+++ b/drivers/usb/tcpm/fusb302.c
@@ -51,6 +51,7 @@ struct fusb302_chip {
 	/* port status */
 	bool vconn_on;
 	bool vbus_present;
+	bool pd_rx_enabled;
 	enum typec_cc_polarity cc_polarity;
 	enum typec_cc_status cc1;
 	enum typec_cc_status cc2;
@@ -558,8 +559,14 @@ static int fusb302_pd_set_interrupts(struct udevice *dev, bool on)
 
 static int fusb302_set_pd_rx(struct udevice *dev, bool on)
 {
+	struct fusb302_chip *chip = dev_get_priv(dev);
 	int ret;
 
+	/* TCPM can re-enter SNK_WAIT_CAPABILITIES with an offer queued. */
+	if (on && chip->pd_rx_enabled)
+		return 0;
+
+	chip->pd_rx_enabled = false;
 	ret = fusb302_pd_rx_flush(dev);
 	if (ret) {
 		dev_err(dev, "cannot flush pd rx buffer: %d\n", ret);
@@ -582,6 +589,7 @@ static int fusb302_set_pd_rx(struct udevice *dev, bool on)
 			on ? "on" : "off", ret);
 		goto done;
 	}
+	chip->pd_rx_enabled = on;
 	dev_dbg(dev, "set pd RX %s\n", on ? "on" : "off");
 done:
 	return ret;

-- 
2.56.1

