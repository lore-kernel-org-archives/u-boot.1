Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B54F606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=x+c8zAbV;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GFNjZD12
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 39B7B406C9;
	Fri, 18 Dec 2026 09:19:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IbCiaxGA55qp; Fri, 18 Dec 2026 09:19:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5676040756
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797585592;
	b=aJGCjQNmsC76INOCSJ5uURChxSk2oguKjUsCH3obenpL4mmMeqRk1QVEYFKOfMRoajYv
	 4H4FNpo+Pbt9/5bHVFkXVLmH8IxxvzH+UhGJlT7U7Kcd/UtvbY01d43pvvoKLH9vSf9Pl
	 h6dSsIM8wZ+kObwiJlt5+7oJSj2Qs/fu8Mx46Xh/ixE6m5ThL0R370uCzTdSk/Lja6xOl
	 JD4pVhOl5yYDuOYgvsZnRpD3hWecVZIsyL3LcI3VmRPlR3ZMvce0IPGdAHOrA7r+1KXc8
	 PObQIqE91IO/IFHLt/45swxcFVL6VE67SlOMxHelykn7T79JL7ozVDlNBcZDI/cRuMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797585592;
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
	bh=UHf8sePqUVNMHuft4GNvzObk2VcRXsr6ImE6uGhRqNA=;
	b=j8lGnwRwQURcW1fRPKSEEkQgIGn0wsx+0R2UEAfjkg26mPHTuwj4JLO98TFMe3ACoa5g
	 KucDT54I6ULqT+mnNGuUXw/FZ64LYWkYi21C/nrGmHzm6tc/8st8YkPklWF5QoHiHbjwM
	 qEoubFKf7XcuJp29/MWdl6GF30cNIfSN53eU76Rt9TbwH9cShN8msYAiD+tSRbPENe5/R
	 PrH6XdHUxzQjFDu2+ggqOT71djCKt/CqyyzC3Zb4/eiIpUkBgkjjhg164pOXqVXnWlqFu
	 bAVBDWARIAHXSZX0dcz31XLghogkUhZiRqPYfJU7qJO8wlOFPpi+d4X28q8OqdUJO8w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797585592;
	bh=UHf8sePqUVNMHuft4GNvzObk2VcRXsr6ImE6uGhRqNA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=x+c8zAbVl2dIYqMahg9etS9QQopuImgFI58IpTQs1fEboHONjd+NY2Di8Z0cwGb/A
	 Cnls6RrBt5YLbS7YLsEVqIwyoUpGR0J6eJQdQH0UrtZEVvWL84E4BaM89PeRI1aojh
	 Iim02UJlVyiJINTKB+LSEPpdyMu7Br/omArNuHzqYMNsYzuRjEfUddzRx9GMfpXmHf
	 uLs1SNyIS0MDJda6GYWH2q/3bc8/twvimqJnc6+xmM+IkEVuoWvT6Y/lUJeA0gHlXk
	 eiF3DF55t57VyycfNAJ9pOaDIf46qbYzBe9oPhZYiYj138TJ4iUHi3fJAkIyIqx479
	 lOTcm3i6aZnCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5676040756;
	Fri, 18 Dec 2026 09:19:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id CAC84111
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:19:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BCFDB6069E
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:19:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lCcWcP2JW9rW for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:19:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B1EBA6061F
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c001::5"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c001::5;
 helo=byapr05cu005.outbound.protection.outlook.com;
 envelope-from=michal.simek@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=GFNjZD12
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazlp170100005.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c001::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B1EBA6061F
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=UHf8sePqUVNMHuft4GNvzObk2VcRXsr6ImE6uGhRqNA=;
 b=GFNjZD1237CEuKjRQ8SdVNSWXlLWOoeNniAHxOihZ5XoXK/diF5J9Yrm8iOK6wzfceGyCf4kjBovdtAQ7S4ceR+mifN4YYdcgqklihrZvTjnXarOBnAvCu70rCMfn2OqsoClCFIOrr07o47txXYUgK7KzmnnM7hfLiredx/X+9c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DS5PR12MB052986.namprd12.prod.outlook.com (2603:10b6:8:47e::11)
 by IA1PR12MB6042.namprd12.prod.outlook.com (2603:10b6:208:3d6::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 09:19:43 +0000
Received: from DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48]) by DS5PR12MB052986.namprd12.prod.outlook.com
 ([fe80::4e51:5777:a687:af48%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 09:19:43 +0000
Message-ID: <8743071a-73d2-4186-949e-64e01e90ff8a@amd.com>
Date: Fri, 18 Dec 2026 10:19:38 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] binman: etype: xilinx-bootgen: add Zynq-7000 support
To: David Lechner <dlechner@baylibre.com>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Cc: u-boot@lists.u-boot-project.org,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 =?UTF-8?Q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>, Tom Rini <trini@konsulko.com>,
 Quentin Schulz <quentin.schulz@cherry.de>
References: <20261211-zynq7000-signature-v1-0-bc41c11c41fa@bootlin.com>
 <20261211-zynq7000-signature-v1-3-bc41c11c41fa@bootlin.com>
 <179736405685.353028.16957627258210272013.b4-review@b4>
Content-Language: en-US
From: Michal Simek <michal.simek@amd.com>
In-Reply-To: <179736405685.353028.16957627258210272013.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY5PR17CA0028.namprd17.prod.outlook.com
 (2603:10b6:a03:167::26) To DS5PR12MB052986.namprd12.prod.outlook.com
 (2603:10b6:8:47e::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS5PR12MB052986:EE_|IA1PR12MB6042:EE_
X-MS-Office365-Filtering-Correlation-Id: 553e0d7d-efce-432c-850c-08df5ce80ce5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|4143699003|56012099006|22082099003|18002099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: JXVH7QiD3HpZv7buFn7cyos02SFu7b+28DsprAP4YANc65X7BfAz4AB9hzcugeUM0VO+LxjV8g/nZemH8FSUhQJOZmhdF997LW8UjIi0WlU6z1NK8QXxw7tujRtlengCoX6WYri14oYz8F7oH18wEVkvtHyeE4NAKy9rF1Xfn5WtqdWa61hr2LhAd/GYraRvOlsLn3XGkC9rb3Kx8QRHvuTqHGYv+/vznPtoQVDaPlDPhKYRnt1ncA3NxMRHYd92KvJaDMwXUxY0Ih2yzBixzXWJLSFhXwae8bAK3gTubJMNlybKHS/KCquN9/9gtm3EM5glI3dqHRFgHOW5VJfVkFOTcur2SfsmkQ922d+i2OKRURZ817zIz2EC3remdgg9eI0RElapZvRte1grE5PyKs5GlyzUOHO4TGLqunin/kfx/3HKYcLse/85oNY4L0A8XH0jt4ZRYBhccCu873OEigfLFHPqhRdghSgLQqra2Qiy2lpii0EEIYbl0HtCde+wsxa7dlwC2DcEv0+lNnAWrcbMDRSnT/pQtmbtHd0HFptoAZLpesgbQtyXll5m20JRtriDMfeizclM2XruuGkjMDugEeQ0woI4PIs4dyW8RaobJQmpk7aWOvL+euHg34Jtgzs6KYxHmVsmRxzJrJrWb7exZGn8Cfc69gBbaDBIMlE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS5PR12MB052986.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(4143699003)(56012099006)(22082099003)(18002099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WktKRkFPcERXTHY3RnNyQUFyb2IzUDkrcU5tRDFCVjZxbFBoZ3BvS0NWakhI?=
 =?utf-8?B?QTh6NXpVQU5BU3NRdm9Jd0syeXFRd1hnZWdjMWMwMm9YSE9ONEFZVyszNVE5?=
 =?utf-8?B?WFFCODFVdGhwQ2k0WnpGMWoybUFpTlNxcUtuUlZOUUdFbGlnY3I2WFdPMnhw?=
 =?utf-8?B?SVlSWjlXWmFlZ3JTSis2amZXWmJwa0ZUaHVOTEdCankxQ2NaK0FzdXllOGRC?=
 =?utf-8?B?U2p2bUpqNWtna3B0RFRudUxxUDhWUk9xczdiMDJJQVFVYjdHVXhIdWZYWTRQ?=
 =?utf-8?B?TGNTQ3VoODVDa3R4amM1L0lCd2FtNkpzUUpGa2srOGdJR1ZEZVgzMlVwanRT?=
 =?utf-8?B?c0tUT0FGUEwxWkhzeWl2Q1FZVDROZGg1eW81bHdrcnlkbUNtelEzcWgyRzYv?=
 =?utf-8?B?Z1NLSy9hdzF1Qm9RUmtEczUzKzVYWk9va1dzaHptMS9oNC9uOWVDV1pYMFNl?=
 =?utf-8?B?MVZQdFNDeUtMYno5THM3aTIxMDNvb1NxemFHUmRMRm1nUUxSckFZNFdQUzFm?=
 =?utf-8?B?am93dkY5eCtnUXJmd2gwc242dHZqRkFLbzUvL1R5S1M3UXhnT0l5MEh0WjJt?=
 =?utf-8?B?YTFnSTFXZG9iVXM4MXR4Z1Rla3FaS29VczBLSUNOVTAydDFLQW5tclpVbHRl?=
 =?utf-8?B?djhuRlhmSlpoSng2cloyWjNSTFRmcFBGa1ZRbG1tU3B0U1AxOGVjejZ6bElw?=
 =?utf-8?B?YUtneVFFR21RTzNZRnEyaS9BSGVMMm5UQkd3ejZleTkvWVJwc3dWODNFOXU4?=
 =?utf-8?B?K1RhbFdVaXoxSGozdFNjalFEaUhRTmZoNlZrRU1aN3M3b2pEdDBlOWdFbEp6?=
 =?utf-8?B?WmhMVlRWQXhYMVZyZjJqdlJ3RDZkT004Q0F4ZnFSRjFtWlRjTHhQOTBkcmp6?=
 =?utf-8?B?ODJzV1hNZ2xjbDE3Wk1LUnExVlNRNzBQVDh2YmtuZ1lvTW0xSjZIL2Y0VUxD?=
 =?utf-8?B?dFRibFVlL2lyVXVaV09WOFhpbzNxYVdoOXB5cGxpZXRadXhBdTZsdHJDRWZH?=
 =?utf-8?B?cXA1TVNzVmRRcGNYMW45a1Z0Skgrc3hOM3pyeUFJWWx1b3VhVE1OWDFvU2Nu?=
 =?utf-8?B?SW1MK0h4dXBVeG9MTDJRRUl2d2cyeGN0MWZXSlNJcldnUi9EUVpTUzd5WlpM?=
 =?utf-8?B?WGJvMkZWSFF2bDd5dmdlczVCRDZnZEtoekRjbndWUmNMTm5KNld2QUtEV2h1?=
 =?utf-8?B?aTJZSjZvMnhRWEVwTm1icDRHTzJ0VTlGVlg2eklsZ3VhekVkNDBuRjgraFFK?=
 =?utf-8?B?RzEzQnhxeDFTWHBUVWQ0NTgybFhaR1JLNTZmbWZZWkRYTHM3VmpGZ3dFTDF2?=
 =?utf-8?B?VFJrOW5KNFduYkNGa3BhWGt1OGYzeGNGVHZoTHRBTVpDeGZ2YTFKMDhQTFdn?=
 =?utf-8?B?TXFzNnFwYSt3ZkphNU8rWi9mWWNKdExxcHZsRGU5ZjhoV3BsR2UzbXVEVFp0?=
 =?utf-8?B?YkNNR3B2bklTVkV2U1BQeWdsdGFtdlNVVlU4UERYeityem5VdzQ2VXdqV3hT?=
 =?utf-8?B?dkpTczh4RVUvZkMzSDc0ZzMyVkxpY2E4TTdXVmhvOWhMdUF3bjM5WEtDQ0xp?=
 =?utf-8?B?UnRtQUFWTDRhSW1DUm9rajRGbkRETEF6Q2JXQXNHeU9YNEVmbi8zTWpkZWtC?=
 =?utf-8?B?NkkwVFEwK1ZOTW1VVDdwQUNvQlhCNWFpcVRzaG1Dc3oxU2kzNmxiaVNyQzJj?=
 =?utf-8?B?MDV0d2JTb3hSajc2MThYTTZTOWluSmp1UXVUd2sycU9UclVZeXFuUUkvNEkr?=
 =?utf-8?B?VTN0WllGRlZBb3pnZ0NJRkpOZmpVdXlCTEJDRW1iclErYXh5WUlxVktYdmtJ?=
 =?utf-8?B?NXd0TVNnRHlzaVAzaEpOYUlua3AvUVgvVmFMRXhzY1BjWmRnYktKTCtRbm1p?=
 =?utf-8?B?RDlxeHkzOFNSRDRjWmR0eHlobFBkS3Njc1laRFhLcC96aG5zVUxENUdSNjc0?=
 =?utf-8?B?MitvRFJPME5kREVyLzdFOFVxVFBiNXhpUG9YdEdhODBnYllxRE00VmhzYmt0?=
 =?utf-8?B?bkRKM3lXaTl1cDh4NnVUMFhTeWR1cmVQS3N3UDJnMm1udk5WUVNOSEtIMkhs?=
 =?utf-8?B?ZUd2OGovejhONk5DYURiNXR0WGsraHpNVGN1eVZFUzF3bjlCRUNCZFFPUHVy?=
 =?utf-8?B?NVhWRHp1MUU1WXVYWEhVSVhYWGFmY3FzeVhnSysyNHYvVjVBOGlxeGFwUDZ0?=
 =?utf-8?B?MjBvSDJmWWtQSkxlbEFYQ1grckM5RlR6NVdHSE9HdnpuZ3NNdllDcUczajds?=
 =?utf-8?B?V2swd08zQkNOYXhUWk53L0REWkVUUzhvVkxiT0o2ekYxY2VSZ2Z4M2pJZE5C?=
 =?utf-8?B?YjArVVUxbnRweUlkbVVBVGZINk44a3pkYkR3cldZbkxNbjdMRDllZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 553e0d7d-efce-432c-850c-08df5ce80ce5
X-MS-Exchange-CrossTenant-AuthSource: DS5PR12MB052986.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 09:19:42.9529 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mkbAECNJT6cJYoIR/IZgYQZIXRzUekQ6J+VdOiba5BL46lhnZ0+W0rX81G5E1lkS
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>       """
>>       def __init__(self, section, etype, node):
>>           super().__init__(section, etype, node)
>> +        self._arch = None
>>           self._auth_params = None
>>           self._entries = OrderedDict()
>>           self._filename = None
>> @@ -101,13 +127,13 @@ class Entry_xilinx_bootgen(Entry_section):
>>           self._ssk_key_name_hint = None
>>           self.align_default = None
>>           self.bootgen = None
>> -        self.required_props = ['pmufw-filename',
>> -                               'psk-key-name-hint',
>> +        self.required_props = ['psk-key-name-hint',
>>                                  'ssk-key-name-hint']
> 
> Isn't pmufw-filename still required for 'zynqmp'? We can assign it conditionally
> based on the selected architecture.
> 

pmufw is required for zynqmp by current SW stack. I didn't try to run 
system without it but it should just work without it but none is likely 
doing it. Simply you shouldn't use services from it.

Thanks,
Michal
