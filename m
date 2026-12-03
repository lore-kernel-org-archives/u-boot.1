Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E635B606A32D
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 13:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=NijjEzEY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B6DE761795;
	Thu,  3 Dec 2026 13:19:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f-w8dlwAYbCB; Thu,  3 Dec 2026 13:19:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 471C660FCA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796303985;
	b=e8nPCRLzfmob9cJgVNgOZhjsNOvthX9zzi8xeXHyAYExQIid6X8rKmbYUnGisSpSZieQ
	 sUJYOf5VnkC73CKnLE4C5QiAW0EnoRzwjNnwDyk91WCRll3jwZCDQCT9w43v5w0oYpbEf
	 VgPbvrVfXXDmcewT2DnjPIC/id+D9QUPgcr8Y4Qo62La4+QyET/nvC7Aa6n+zc4736L3/
	 JAuC85wgEg9x4/wBIWsbCIcc0m+JwGWLWTZ298uTSRz909djbakj4LJupAVgyR5Q3ctjz
	 7J6xu0Bwzcdfwr4v21DCKJItbOhu7/WvOgcCiAuWXmuxl9++pYt3ss0/DAV0FjGSSKQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796303985;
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
	bh=CeV9VSAmjpOWfcjruub6CV1pRahKNpEDhIbWgU9fBAY=;
	b=L4vnR/r6iGUlCNQxFTj4QyU9/MB/AIxubG/fXhcECy3jgHxNT87tRxdlmTFzkFqdlrkR
	 XUJg0I8nLuO81hXykl/iVZroKAdn1ekKc0NgItF+A7eRt7fR/XpFPH6PciC4ng9kP4jLi
	 CodoGCgw9jmuXlSmO/F27XUZVFrDgki7/ThCA9JrAYFlg+jbvr+Nam5y3DcX9Y0Vpe32e
	 48WwbNGhH1TMmmgfP6DN+834Eq2lhnPGVv8HQb38Y+XK2IwAOdUwcpeyFA5Kt0f6Ju+fJ
	 EefXgVH1wgioDEaMoASsfnD2a0djDkYLJD7+ci2arPDBYeUK4q8D8JSi39YygKpUEoQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796303985;
	bh=CeV9VSAmjpOWfcjruub6CV1pRahKNpEDhIbWgU9fBAY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NijjEzEYJnDCcBV0tMCkM/N4pIMM4u7POSN+u9t4zZ5iqX5V4b+KGTmkBb8G9PVHG
	 8+8lDqaAf0qdNSy60IYDsUcY0PIqgVn3bYBkJtSiKHJ1c+XHdWEizPEFemXA54f3yU
	 z1C+dDwkwS9/AJyj27M6VgVKKKeOZG3bHqYS/vvPcc2X47vbm5loj496vXgVDiuTwN
	 g4tydc9MxQ5Hzei8mcmiYNMrt3rPYFfLudmv+3vK+jr7VbStBuDCgW/tlAJJXKLydO
	 q2gKT43qS/yu+C7ocFPFgsvY+EuRU9Lr892ORQX5NxhSuJQv9TihSxSBPtIoTeSWTf
	 DKPFk8S9DFTtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 471C660FCA;
	Thu,  3 Dec 2026 13:19:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 26D01158
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:56:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0D77E860FA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:56:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 24KNTQAEE1z2 for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 08:56:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6350B860F7
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6350B860F7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 08:56:38 +0000 (UTC)
X-MC-Rep: binary re single
Received: from DUZPR83CU001.outbound.protection.outlook.com
 (mail-northeuropeazon11022126.outbound.protection.outlook.com
 [52.101.66.126]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-38-FOUieW3WNS-KLd_GtbStfg-1; Thu, 3 Dec 2026 08:55:25 +0000
X-MC-Unique: FOUieW3WNS-KLd_GtbStfg-1
X-Mimecast-MFC-AGG-ID: FOUieW3WNS-KLd_GtbStfg_1796288124
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by PA4PR01MB8923.eurprd01.prod.exchangelabs.com
 (2603:10a6:102:2a3::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 08:55:20 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Thu, 3 Dec 2026 08:55:20 +0000
From: Boerge Struempfel <bstruempfel@data-modul.com>
Date: Thu, 03 Dec 2026 09:54:29 +0100
Subject: [PATCH 3/3] usb: ci_udc: take a dequeued request away from the
 controller
Message-Id: <20261203-bst-main-ci-udc-dequeue-flush-v1-3-7b3279b0a4f8@data-modul.com>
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
X-ClientProxiedBy: FR0P281CA0098.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a9::8) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|PA4PR01MB8923:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ba54bb7-a7c6-4d22-dd01-08df511b28b8
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|10070799003|376014|7416014|22082099003|18002099003|55112099003|10067099003|56012099006|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003
X-Microsoft-Antispam-Message-Info: DVJHbpOlodckk/E9zBgOKWxh1MbMBqY6GipKu8QgheplCClVUpcXRJkxmWcaYcW1mJq3O1UEYk4U5bx+JoOjB9yXuVdo0OEovhH5EGTTXewsuRmptBzzFJt0vyF5S+UruwgNM07pe82FKWkCBEXdDwFmoOp2StUyFsb0Edqc7LCn1GA5DaCKz80VuPPUXB+zqXp2SFQWNAKxyK52b9ZkVvzcova44dHp6AbDn8JSuIFRLooiG70Vx5XodRm53/zlTQxVw1W0/kgB7yR4BHpnCt5zTn9V8cpfaz0tSFE4UZuuMLWhq13iqyIOhjVtPgGGRCmE5eui/b7yoptWEDekwFVUKe7/8RatCHasaNNut26bE3iNdcIgS4+Jz7ays/LtFdatK/ri9riRXseLr4EshBFgX1nQ4AFgnEg+r4TFz84Zi5/QcpZcE7zc+aEx6Yf5FkdVXL7TnDE3sJJxyakMG8Z2702hy4LY1CSdaHT+0O75pdjB1/wVlAD1dwBJH4AyAjBICVRKxx9u+1NGiBKTkm7dsPEvQOJzmLIj5NuMewBSFUMO729adaiZX1MdGuy96RjMssh6sumejrIjZHw1XC80AlKs+a2B19EhxUD8FVa2VnmmGdn3pqEnlu/i4uzfsC3+fZ64XnW7FGOYERpYxKqFU05s9/vKXxzo+B0h4cI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AMBPR01MB12905.eurprd01.prod.exchangelabs.com; PTR:;
 CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(10070799003)(376014)(7416014)(22082099003)(18002099003)(55112099003)(10067099003)(56012099006)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SHZ3eVVWQWVrVjF5L3BkWks1U01pQnl0bGl6UkQxMk0zWjlUQTNBbWcvMzNZ?=
 =?utf-8?B?WlBjVTZCbFFSN0tVS3BuWjljdzJ4Ujk5akZ0aUEvWCtsdEREczBNeXIwUnQw?=
 =?utf-8?B?Z3RYWTl4d2ZKQTBQV1c2ZS9mWkJpMGF4ZncyNG1WVTVjUitGdVlxOTZkamU5?=
 =?utf-8?B?MC90YUREZ25vKzkyUFlKWDZVbjR5dXhnWGkwSkN6QXdkYVUzR2pBem5TZGw5?=
 =?utf-8?B?bTQvNytiZmUrd2NLRDFRSVlJQUZudjU1dWZwanM3ZDNCejVMZllxdUtzc2s1?=
 =?utf-8?B?azhWNnQ0aHRWdm1PbmprZmRNbHhBRHRVMGozV0tZVFRFL0U2Tm5zTXFVZVBK?=
 =?utf-8?B?V1ZlTk5vVEpwNmsxTzFDM25hdzRQN2Y5UG5DTWRVenA0KzlVNkN4YkNnR0ND?=
 =?utf-8?B?OHRDMDJlb2Njb21GYW5yWFNCbWtGWlVsY0NnUTZ6MDNSTXlURTFMbkx2YmNH?=
 =?utf-8?B?a2YyZ2RRdXpXc0RwZ1B2c3I4UU95bHE2a2RmTE1rd3ZFdzVKN0ExRlNuMktw?=
 =?utf-8?B?ZmcwYkNkWjZ5d1dVdWhveXJpODIrS0ZqcTlOamJJbHc1N1dsWm00RDF5TXVD?=
 =?utf-8?B?dENJZW5pZWJSb2s4MlZrSTJlYXl6Rk5pRmZwUG90MjdhZ05mUy9mdTJlUFRS?=
 =?utf-8?B?NXN2cXhxTFpKQ1ZITmNLSU1wL2R0RktrdE4xcG5xWjM3Wmc2K2lnQ2VNUjRD?=
 =?utf-8?B?K2dxdDAraFpjdFY1NVFRdjk5N3pXL0RWUWZRZTJhYzRFV0JEdWV2K0xIMlE0?=
 =?utf-8?B?b0wxY3NYTExoK1E1TmVvY2kwRUw2Y0hJcnZXWWJBMzNoUjNIam5GeHh2UkFm?=
 =?utf-8?B?cnJVS0ZBM3dqcGJmTW5mRW5ueHFOd0FPMXVaTlp0eFZ4MVNaWGpJRWpneUND?=
 =?utf-8?B?bys5V1BVVndDQ2JDWHFFRWpFTFdYWkx3WVhzMnYyNmMyZUtpVExDVVVYenZh?=
 =?utf-8?B?ZTBZRUJUQVlaMC9pQjVVY3o3MDU4WXlNVE1mcXdpWWt1RnBDNFQyK3Q3VTNG?=
 =?utf-8?B?QjJhV0NPK21meXFmcXh5TEt6WFVSZlBSZUFUcnlHUWh3dkxNR0lha3BSN2Q4?=
 =?utf-8?B?UmtiYThSOFVNSzVKZFZmZzZKeUN6bjZJb0ZyaFpBU1B2WlNJN1UyTWRrdk5O?=
 =?utf-8?B?Q1dnS1BiSThpUDR0WjV5cXpIN3dPTmNBMGF6Mm5RZmlFRlJqbmZub1dURjQ1?=
 =?utf-8?B?cWg4RytrcEp2ZGtyVGdJVTIwNGs5N01tQ1E4S1RKbEthZDd1Z05uaUpuZm5y?=
 =?utf-8?B?dWtBM2NtSFJ3bUcvN2kwdlFtc1pxRFkwbjdQbGRxQVJhQ1UzWXVXR2prREU5?=
 =?utf-8?B?aWw2L0FlMUozdjNJME1wNWV3akFlMG0xUjRhYWxKMjkrQnY4eU9jd0R0ZEtv?=
 =?utf-8?B?UVB4YS9xQVZXK2VCekN0SlRhTkhVc3BlZGR4R0RKZk5CQUJodmxCaXFvN1Na?=
 =?utf-8?B?ZHhQWkYyei80UXhvVTBJRUVHL1Z1WlRPRTQzTm1TdXdldnppVmRFZWZaeWZ5?=
 =?utf-8?B?ZnMwa2NEZGdFQmg3UGxUV3ZCejdmSWk0V1R1ZzZPUENqSlBCK3BJcTVRWjFT?=
 =?utf-8?B?Y0w1TEtqYTJnd29wU1RLc2ZrSFFQeWdnRm5reHFCL3pzVDN4T0hlWWxwbnRq?=
 =?utf-8?B?T2NuSW1Ccm8zc25INk1KT09QcGl4Tmk1UTExUCs4RW84MUFuV1RjakZOTFR2?=
 =?utf-8?B?TUVNNkJpS3VDZlZGNU5tb1FrN2NIa2VoVFF1aWxvTDFHdFNZOUVqS2IxNVE0?=
 =?utf-8?B?QjhSU2ZoVkN0WU5wVVhrNGh3Ry9PUmJvem93a3FUalpnZ1JaaFo3RENDUjls?=
 =?utf-8?B?em44RW52d2ZWcTdJUTRRdlNhcjAzOHcvNkdQcit0eENsSmFaSVZ4cDRnaVQ4?=
 =?utf-8?B?ZDBmU3hTcDljbVpqaFRyYU92d0dqeWxqODRnT2xlMkhuZU4zY3VWdU5kc0Za?=
 =?utf-8?B?SU1STWRhcHIvSTcwVUliSFF6N1ZLVEFLektuak5JWXNldm5POGoyWmdxWmdk?=
 =?utf-8?B?NGdFcTZmY2pOUFQzZTdyTmV5TzN6ZVRXQ2VBSW5OQnZyS2RxRElkanJLYmZi?=
 =?utf-8?B?bzNFeDljU2dDMkdqZVRqUzNlcloxRHJMNnZJVzNsODlTMU12QjJJanJEOFZr?=
 =?utf-8?B?RWdobGNabjNvUS9kVG9zOXFtTHNxME56Y3hHTER5RmxWRFYvNGhqUEJ3Ynps?=
 =?utf-8?B?Y25EZEd2d2hFSEtPejM3cnMzZ2lvMVZLNnQvT28wK0xVdUdyQkZhZmM4dXZI?=
 =?utf-8?B?dkxTWVVPS2Q3YWNGWTlDUmRlRWFIK2tDKzFLSklESGt2QU84SWsveEZpeHRP?=
 =?utf-8?B?UUhNL3ZCOXpLUjZhOTg4NFlyTmdYMjVzTldQV1l2Y29tVm1ZQytqZFRXeEVn?=
 =?utf-8?Q?k6WsRRN9hizOWkxvqiWXZ/azLqq0AibK3yS1R3MveF8m9?=
X-MS-Exchange-AntiSpam-MessageData-1: C+Espi2k+USY6MVraFv4SvnSY6aJHAAG55M=
X-Exchange-RoutingPolicyChecked: Ud53CIUYQw2Q76ulz/fgb+fsASXgT/QFSNVIRBmRcRtAC1V0ZC9HjgxdUNkAYTjZis91NNGRwLfeO8NaFuAQM1qCpehZlmY8lVxjSKz/cN0XDrcGzzoEyDxEw6i1wa9NtgGy4uuE72Ca/xpZWPDpl5GPQnfp0bf6vUjOoRTaM1KbpCcbtue41e2IBzDlpd+MrvUB/OO6mUHPaSr5v5F/o4pb3Tmef0lxid1K5AEKjp03c/YTSUEEnM3jjOhzWEDjngb5ZNslQK0v0HRSpVhV8/bn3YT1c7SoNDloE8265kCWZb803UfCgRZZLcHG6m/EH9Njt3O2ZhkbizCXHDSB0Q==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ba54bb7-a7c6-4d22-dd01-08df511b28b8
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 08:55:19.9986 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7FOColJPFzIABfPO4ZLDjq7n00k6kG0boArct8VYJm8Br4OB9MMlY3sndj6Wa7gLUwxlR6Zu28VEWZXKh1M1TTdu+D6EFkF7234mj7R0Sa0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR01MB8923
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: hRC92UtE1DziOAzSvX5rNyPOWVQUHUKI_jbK7zBA-Bw_1796288124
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ci_ep_dequeue() only removes the request from the software queue. If
it is the request the controller works on, its transfer stays primed,
and depending on whether and when the completion arrives:
- a completion can arrive after the request left the queue, and is
  then reported for the next request of the queue, whose buffer never
  received the data,
- the remaining requests of the endpoint are never submitted, because
  req_primed stays set,
- the extra dtds of a request larger than 16 KiB are never freed.

Flush the endpoint when the dequeued request is the primed one, clear
its completion bit, free its extra dtds like handle_ep_complete() does,
and submit the next request of the queue. A flush that times out is
reported and the dequeue goes on, as the request has to leave the
queue either way.

Fixes: 70eaeb03c1fc ("usb: gadget: ci_udc: implement usb_ep_ops dequeue cal=
lback")
Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
---
 drivers/usb/gadget/ci_udc.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/usb/gadget/ci_udc.c b/drivers/usb/gadget/ci_udc.c
index fc3e789b758..beac7dc7371 100644
--- a/drivers/usb/gadget/ci_udc.c
+++ b/drivers/usb/gadget/ci_udc.c
@@ -10,6 +10,7 @@
 #include <command.h>
 #include <config.h>
 #include <cpu_func.h>
+#include <log.h>
 #include <net.h>
 #include <malloc.h>
 #include <wait_bit.h>
@@ -626,7 +627,11 @@ static void ci_ep_submit_next_request(struct ci_ep *ci=
_ep)
 static int ci_ep_dequeue(struct usb_ep *_ep, struct usb_request *_req)
 {
 =09struct ci_ep *ci_ep =3D container_of(_ep, struct ci_ep, ep);
+=09struct ci_udc *udc =3D (struct ci_udc *)controller.ctrl->hcor;
+=09struct ept_queue_item *item, *next_td;
 =09struct ci_req *ci_req;
+=09bool primed;
+=09int num, in, j, err;
=20
 =09list_for_each_entry(ci_req, &ci_ep->queue, queue) {
 =09=09if (&ci_req->req =3D=3D _req)
@@ -638,8 +643,34 @@ static int ci_ep_dequeue(struct usb_ep *_ep, struct us=
b_request *_req)
 =09=09return -EINVAL;
 =09}
=20
+=09primed =3D ci_ep->req_primed &&
+=09=09 ci_req =3D=3D list_first_entry(&ci_ep->queue, struct ci_req, queue)=
;
+=09if (primed) {
+=09=09num =3D ci_ep->desc->bEndpointAddress & USB_ENDPOINT_NUMBER_MASK;
+=09=09in =3D (ci_ep->desc->bEndpointAddress & USB_DIR_IN) !=3D 0;
+=09=09err =3D ep_flush(num, in);
+=09=09if (err)
+=09=09=09log_warning("ep%d %s: flush failed (%d)\n",
+=09=09=09=09    num, in ? "in" : "out", err);
+=09=09writel(in ? EPT_TX(num) : EPT_RX(num), &udc->epcomp);
+=09=09ci_ep->req_primed =3D false;
+
+=09=09/* The first dtd is the endpoint's own: free only the chained ones *=
/
+=09=09item =3D ci_get_qtd(num, in);
+=09=09next_td =3D (struct ept_queue_item *)(unsigned long)item->next;
+=09=09for (j =3D 1; j < ci_req->dtd_count; j++) {
+=09=09=09item =3D next_td;
+=09=09=09next_td =3D (struct ept_queue_item *)(unsigned long)
+=09=09=09=09item->next;
+=09=09=09free(item);
+=09=09}
+=09}
+
 =09list_del_init(&ci_req->queue);
=20
+=09if (primed && !list_empty(&ci_ep->queue))
+=09=09ci_ep_submit_next_request(ci_ep);
+
 =09if (ci_req->req.status =3D=3D -EINPROGRESS) {
 =09=09ci_req->req.status =3D -ECONNRESET;
 =09=09if (ci_req->req.complete)

--=20
2.56.1


