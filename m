Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB76606A320
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 11:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DBsZymCK;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4i4ZTb4Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 16C7D40669;
	Mon, 30 Nov 2026 11:55:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UHwG1mmYts7L; Mon, 30 Nov 2026 11:55:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 50FC240674
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796039735;
	b=mRhL5i5y1/gHNQK9mhg+v8OdeCZYV21rvk9Tm3Z+waVJhr6X6CvOEf1Ian9DdTFOTWly
	 QsR1S6xAKDZsHkYDGXQUF+6V50Be2wa2xYvVirddqzHnxiy8qGBO1OSdEhlgq1K0Bwlfh
	 UUTaMXd/PkDs4WrnY+ZunKWEVUNXiN/EtJdW8LYIkXkXoV9rBncj/eqOgrGstCXqYP9Yc
	 quhrujvdrCJwCe9RbKNl1p0sHjAkwsCQuONOvWSmLIpf46tiSH8lpfToCzWu9NtPXN2DD
	 JIKaeis4q9pUOpoXdAF4z4sGu/+NfDwKAtYkSuGT9abKy293sJQ163jPFkY5bvXetZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039735;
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
	bh=MyjsLIFUbzgmh+RNMYRofT1LlGixRwh62im7kUbWJik=;
	b=VrEEXgPY7AhplkXQ2WaJnqZPqJp68H+Zr2XnWaKbkP0IjC7xHTZSicpGCMPkkVbF+89p
	 pKAaLdpKwOeUjObBEEyjG+58quJLBqqEBDrkwojsIOLuCIAwSip1TeRE47UEz3Ncqll5i
	 aCXU6pr5wtaPumvva+ptBWFBosP/BmitvckiDjRvF6FuNsTOu2njM/ruwBAKw02zDhZzn
	 onU53uqG5dhqWauPGn3bs+cMtxh3wT8IfAe7YNdsEALWYERzs4irfyHDYFkqJ7Uye690L
	 bt+QVWGXFGfYvLRZH/RrvTdfVgbLPHqTdJrHpLonkb5Qyi4IcnEPPOQASrNW5cghObw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796039735;
	bh=MyjsLIFUbzgmh+RNMYRofT1LlGixRwh62im7kUbWJik=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DBsZymCKBt+wt8maPaSToUg1yg0G3XMKjZVcDw/NyQ8p2/wSCIiDpmodWHlIQcGuu
	 roCeboM3EdhhvvvVo0u+s+QvEdKWF6EfGGACT4dP0IvXnX/CZ0K1Zcw/TNyRC9y5zX
	 PeheUdm0SRR34NVSVkyT43x/QKeC9hbvy0yPHMhoVQNs0IWBJV6SdmVyA7ZU5XCS2P
	 H1u9OA6ZzW4rwuXJ6MHN8qryNEimC0KvLQ0d1WpLuRgWwT5yCLG+Y6J6IhBnRuCIcY
	 oP/H/mj1fAYXFTpLTCmABhu9PFrIIF/6sbbMMx+u037ucPv6my3FPGvaC0FhgK4Re+
	 hjaknR66X3icw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 50FC240674;
	Mon, 30 Nov 2026 11:55:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B826472
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:55:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 451F980D85
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:55:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id glelERA2vXJz for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 11:55:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 458D180DD3
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c105::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c105::7;
 helo=ch4pr04cu002.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=4i4ZTb4Q
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c105::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 458D180DD3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MyjsLIFUbzgmh+RNMYRofT1LlGixRwh62im7kUbWJik=;
 b=4i4ZTb4Q2D7f1s1Kq4BVrmE5zJuhCu5F/y/qE2StXCSnz4R18fivbdb8TM5WUrsXfpCEhuKXLF0XZjBfg0xi2p0uPEP/Bl6NRhTlK+cbaiuzcQ5gtTOlzren115N8SUjOCPd/Lwesb8p8pwVS0VuTAvEII73Mf9t8IQnx0NjEWk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by SA5PPF6407DD448.namprd12.prod.outlook.com
 (2603:10b6:80f:fc04::8ce) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Mon, 30 Nov
 2026 11:55:29 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%3]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 11:55:29 +0000
Message-ID: <e20a4740-7055-4df9-9bab-5d79256849b9@amd.com>
Date: Mon, 30 Nov 2026 12:55:21 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm: zynq: Add missing handoff script to XSA flow
To: Maarten Brock <Maarten.Brock@sttls.nl>, Sune Brian <briansune@gmail.com>
Cc: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
References: <20261112061704.357241-1-briansune@gmail.com>
 <1c755e18-e79b-45f5-9eab-3f0a2d77aba8@amd.com>
 <CAN7C2SD1-32KmrHouwF-aSspvgomCnynB4hnuUHsVZx_VT+_Pw@mail.gmail.com>
 <BR0PR05MB04913253E4BFD86AC00E25D6A3834E2@BR0PR05MB049132.eurprd05.prod.outlook.com>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
Autocrypt: addr=michal.simek@amd.com; keydata=
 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
 mpwx1d8=
In-Reply-To: <BR0PR05MB04913253E4BFD86AC00E25D6A3834E2@BR0PR05MB049132.eurprd05.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI1PR04CA0124.eurprd04.prod.outlook.com
 (2603:10a6:803:f0::22) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|SA5PPF6407DD448:EE_
X-MS-Office365-Filtering-Correlation-Id: da7ae502-4e13-44cc-158d-08df4ed8d428
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|4143699003|15056099003|18002099003|6133799003|22082099003|56012099006|10067099003|261021121427099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: +DTR6eQySC6AvPFdUqrVyu46dHYqGLGwrqNuRhycBDYhUdazK7kdmlrX5A4xLiijnAe8S9itoqFYx/xX6Sevuac0pYOeVb/2LK1l50reuTYcPvbyRrNcDCtBJ+9BrNBpnIEf8C4+I4iunPe3uDm+4LNHysC3hoeBpmDopucn23FueNmg414i0tjQ8L8X1eixqAn/Uv+qdhD2iboUsq4pTSFhxklAEGPLqkt2yexAVpx9/97QBWLozzADbOLv+1cZMVLe/FyF/5ZRUo4gQHVxo1e4xkPUeu3eq36P0HLPXCH0Wk/730lmoKwJrs7xd7ZtxcyHJlrEBpKf9GVpU/AHSN18Rzohajj0c6pR5O+35Wy3wSqdHUQB5glDXDDFs7e3/nMOulMD+MUfQwyeiR/pUkXNNIta0vaiC3K/oh4Uvp/9i/2lsXmqlY0c2B7bI3PVTQfwY4r8z+EYC00CSPlANH9MOeBuh4OoIJjAWLX9tPTZP3Rl1kMaN9WtbzyFHWk7rBRoBrXMpvwkyopzleNCHpi9+u/8fMeZi/1Ql2QmrfSQ6gmcHCpE/RSoLD1FhgShR3kFxyyaurWtF/b8XOnnmCwOYYK7OXpRt/UJYBWRZiybUTVS55ouRrIO5p6UN0ih7j7Lbg9NILNtiOqpZKodEcgUWzOeuOGy6K/XzPhBfQI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(4143699003)(15056099003)(18002099003)(6133799003)(22082099003)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K2JTWCtoV3lzN0pRVzVvcE1YQnlrRFIzbWNXU3NqdE9kbnJwaFdQaFRRdEhl?=
 =?utf-8?B?THBOUCs1L080bEh1Tlk2SWlTTHpTN2NtdURaQUNlOWVFV2ZzaWtXU1BlWXc5?=
 =?utf-8?B?VnUvejQ2SDVzcGE3dy9iUW9BZG5NdTl1MldOTlFTN01KeEdZSlNyR3czU09V?=
 =?utf-8?B?OWFnNFcvMkZUR1ZFREJWdzh3Zy9HemF6SlhIcWQrVk43OFBWMlV2QjNCajNX?=
 =?utf-8?B?VTNHZmplMVFwYk9McGJuTDAyVUczWGdjaXlCVml2S1FPM3plTWh6Tk0rQVZ0?=
 =?utf-8?B?OEpjUGY3eHhEdDNBUFo1b2hjcHZiS2hBRjJHY1VwWFhIbk9LMW9TNDUzcDFX?=
 =?utf-8?B?Ykw1S2tyTkNzdlBkRzZVRXJUZnVFdENiZzN6Skl5STZCVk5WajV6MUl3S3BL?=
 =?utf-8?B?RWh3RWpES09SK05Ma2VRa2xZSUFBWllnN1dqUUtTRTFTWnY4a1lNZm9kek84?=
 =?utf-8?B?NDVyUDdiNEh6ajNCQjZYMHFpNGNUdnhwV0ZMYUFuS0R6S1lSTHFPM1lzQktU?=
 =?utf-8?B?YU9nSENuSmp3QVhpV28rYkpTUkZTc3F4YmIzTWNkZUtiTythUzdYMGYvK1VM?=
 =?utf-8?B?OUNBbDR6aWRNU2I0YVMzS2k5b1cxRzdRMVFDbUN3TkZMQWd6MktnK2xBbG1h?=
 =?utf-8?B?Nml1MmV3TjF3Yk9haTg3ZnRuZVJZbDRiS2F5N2RBdWd6NHk0eE16LzJkVGoy?=
 =?utf-8?B?WHI3MHBOM0hqcWNMVE96dDVVck9YOVFWYlBXckFxLytmc1VkdHVyb0VoTjRF?=
 =?utf-8?B?aXRBZDJOdXZ0ZWxnNnZzcFlWREF1L2hpNWhsSHFpTkhEcGRubTI3N2piNFhh?=
 =?utf-8?B?UVVMTnZ3Unk4TG9DQitsKzkrdllzNVdvNnU5RTlwaW4wUU9CSVZ1Y2tzYmM2?=
 =?utf-8?B?bldyRHJlOUllcVpRYXZrdXg3NmJpWUdJcENQdk5JRTdxVkdOeUpaM09uNUtE?=
 =?utf-8?B?c0lXK0Fxc0xSSXh2SWpsdTRoWFBsd0VuSS85OTUrbHVsYjM0K1VLZ0Y5QUZx?=
 =?utf-8?B?YXYya2xzVk56djY5L09kR0s3YXRLbUFYemtWQWhrU2N6OUdwdDVpb1hLSlk5?=
 =?utf-8?B?Zkk1Uk0zdkpJblZCOGJLQzgzanZwSjRpMXEwYWFmd3k3K3dxeUdTZDQ1NnRw?=
 =?utf-8?B?RDlwMFpMaEl1bnVScndXZnRNOHRuWHZjT1kxejlzRS9PZ0RaQUZwRUYxZTkv?=
 =?utf-8?B?N1VvWlRXU0w0REx4bnh3NzU3d3lUeUp2REIwUDNUUEJmTE1PN2p6R3JyODVI?=
 =?utf-8?B?ZG5WNHdrcTVKTHZHOTF1dUVzZnFQaFd6OEZGV1BBM29udHZqVmZ6cy9kSGZB?=
 =?utf-8?B?MjRmZ0FQUU05VnlCeUc1QXRRRXhuTDNKZ25SY1lKMEFOMDRMQ1NjbXYydDZ4?=
 =?utf-8?B?VmczeWZPSVU4SHc3dFpRWlppWkdMd3c1YXRhRmtqMllENnp1RDZUbkJ3VWZ1?=
 =?utf-8?B?QWE0WEJ4RkFLR3c1ejJ0RmVHQ1BWd0VLTzllRnJoeEJROTVoZWRaQmRBTjRp?=
 =?utf-8?B?dEpTemZTQkVHUkxCeGxLaHBGdHkwUHp0ZGdIMFkrVTMwY0FialVCaWdZVHZH?=
 =?utf-8?B?YXl1QUJUckd6VEJ3dnhleElwaVoyREptQTk2OXhES2lvMnU2K2EvcCtacEg5?=
 =?utf-8?B?djJLSjA5bCsvM1pVNDY1U2pBeTFxL3A0Y0RKZ1REVTBxMDU0a1NJMVFhdmpF?=
 =?utf-8?B?K25VSVVCT09YbnQyam5kdVVyeEtGK2kxaUR0OHpLSGJOZUJjNk16S0xxRVBa?=
 =?utf-8?B?Q3ljS2JmZVRYYUJVMzFndHE2bjNPcGVOSWI2UGJyM0Q5bG9OSW5HOWhXV2Rm?=
 =?utf-8?B?dGM1UXFZcmpQRE8xVXRBaXlyVTIyR1czS2hhd3lsSU41WDB4RTJvRE94WHJz?=
 =?utf-8?B?U3EwUVR4ZUxoMERDRmovMCs4eW8rNnNnNXZnNDBOZnNXN2crRlRXaG5ReXgx?=
 =?utf-8?B?SGM0M0cxYTRnbGNRQS8zNUtGdENKN1BzQmt3dk5zWjFySWhTMTF4L2F3Ync2?=
 =?utf-8?B?a1oxYlRHczVkV0toOTBwaU5OSzhyT01hdzZZcFU3Rlg0eW5QWk9sZ2JZbElN?=
 =?utf-8?B?ZlNQVE5qaWVJQ25qK2c0Y2plWExZKzVTZTYrb3hKRUhjZ2xtNURVdFhsU2Ur?=
 =?utf-8?B?K2U4dzdMVnFDcnljbDd5TGRBbHRCekNuc2JoMENiNG1Uak04UndlMVdSRW5B?=
 =?utf-8?B?K2ZEbWprdmhQaGtaV3Q3QUhLWll5SlpDcFFzUjVsV2ZDT1ExMTk1RmpwZkRx?=
 =?utf-8?B?K1U5ZWdQL2EzdTdoYk1FckdmanIxb0JYZFVCbmFPRjd0UTc4U0U1bld1VWM1?=
 =?utf-8?B?cmdrTEFSMC85RVRRWWxzaWxQVit6T091V3BDWmhuL1M1K3N1aDdJQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da7ae502-4e13-44cc-158d-08df4ed8d428
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:55:28.9958 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qw7NNfLd3YWIo2Yp+qF7fyUCnhufYaPYnRUbnYBcpDkr0Pm4lkJCK/GdsPT0nAWi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA5PPF6407DD448
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>> Meantime I fully respect the comment you made but I still disagree
>> with the tool placement point.
>> Which it is sad to say
>>
>> Thanks,
>> Brian
>>
>>>
>>> Thanks,
>>> Michal
> 
> It is not only the PS configuration (AXI, EMIO, etc.) but also what IP blocks you place in
> the Block Design. Extra UARTs, SPI, Ethernet, etc. are described in the XSA and result in a different
> device tree. Every new project based on the same board starts with a new Block Design.
It means you would like to also wire system device tree to also generate dts 
file for your configuration. What else would like to to use? SDT domain 
integration?

Thanks,
Michal

