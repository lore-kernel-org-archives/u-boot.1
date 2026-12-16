Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB484606A334
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 21:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZZ2XalFY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 804AE60B5D;
	Wed, 16 Dec 2026 21:53:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WB9oq7vSt3SH; Wed, 16 Dec 2026 21:53:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7C99F60B4C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797457982;
	b=CBx36tDCPncoRQ9ktkZjjlwVPBPYzDcQeIdEXKSvQYD71+0dn/Mt+4uli6L+laAyC9M1
	 TuHx405vRs4cnixRlDhBKOORjfnqt8o3TU76AcrSl6ge7u1B+viUQlCdMvpf8frcIXkD2
	 OwNKcDTFaeP1MPCOi8btOPt4+HVgVljZHoP9KR8F+PCIz4FGoPywId2xO5JKfo5rGC8VI
	 3FAebwSrpA6/4PH+XOMJJVXLM+2Gj2D7RY3dZ3cUovRM0B47Ybnk1jars40TdbCbEgvgl
	 npKwOAwiNLYfbfO+iNCK8MdnGfkHFZwVKDgKtqxLNCBJ3Kdn6td9v6mSRxds5hjGXYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797457982;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=2299oCexMOXLeUEC4r1Hv40nNIpvsywNMSFDe90b7R4=;
	b=ZVuXXMEtdEK+KrGpAf+vVSEFfnSL8b1FkgmG4k/iNeJhmqaLVYsAab4GosqUJlWJRHch
	 29YoX8COhzgd2xitLe8k/6a6r5gnM3weXAZ/opqmkSKLiSy5BHXhG3RVySMoHtW3JHH1+
	 fl4PfXTWaRGZ2AhXyS4SF6uHcyho0i1hdUj5yqs1CXpOOyH5c05clZffPhVJGxMY210sC
	 wGLnDnJVmT4q/9uCrornAxxAKLurig4uf1FBQX7Uj0q9Za9yikRaha3qg+og7AUreQW/S
	 mScfiYw1yxoBuqd3R1aL0Zywdo3Ij7+CbC9j0jWCUFzw2Qf6dqIe6sVJDIMeQcyEFRw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797457982;
	bh=2299oCexMOXLeUEC4r1Hv40nNIpvsywNMSFDe90b7R4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZZ2XalFYarExMJFLmia7d+oMmhLaZo2oNnH0VMyQUJH9/6TksTVAGXhOZYIS8i3ye
	 8zDeN9fI0Sl2uKAmu1xsoWSDBcTGhSZTsm56w51zFuuG+VrBI/yF0r8zIgOmtyrY09
	 9G3LFipWI+5UY//0+OHZdpTZnFH+MhMCphQey9g4mStpSiZoRV3sF82s4zzN0XAojF
	 FXmGpI3zEXykaedtKxJQFFPRHFwPpV9eesSB9e1BNHGcFFG6qLDcRol0glU5G3KuXU
	 d/7IfDaA23mi3bW2Haj4qeWvXn1iuo7yFfDLTeaAyX7T8l8rI2QBIIPHSekaDiA7jv
	 FbgjmMPi/1g2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C99F60B4C;
	Wed, 16 Dec 2026 21:53:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FBBE75E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:53:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 05CD840F99
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:53:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iCY4Sq7JY1k5 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 21:53:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9F7BB40F6F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=194.104.111.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.111.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.111.119])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9F7BB40F6F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 21:52:58 +0000 (UTC)
Received: from AS8PR04CU009.outbound.protection.outlook.com
 (mail-westeuropeazon11021115.outbound.protection.outlook.com
 [52.101.70.115]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-72-MNxiJzTUNCKmsKlIHSoRCQ-1; Wed, 16 Dec 2026 21:52:55 +0000
X-MC-Unique: MNxiJzTUNCKmsKlIHSoRCQ-1
X-Mimecast-MFC-AGG-ID: MNxiJzTUNCKmsKlIHSoRCQ_1797457975
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by AS1PR01MB9516.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Wed, 16 Dec 2026 21:52:52 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Wed, 16 Dec 2026 21:52:52 +0000
Date: Wed, 16 Dec 2026 22:52:49 +0100
From: =?utf-8?B?QsO2cmdlIFN0csO8bXBmZWw=?= <bstruempfel@data-modul.com>
To: Tom Rini <trini@konsulko.com>
Cc: "NXP i.MX U-Boot Team" <uboot-imx@nxp.com>, 
 u-boot@lists.u-boot-project.org, Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Raffaele RECALCATI <raffaele.recalcati@bticino.it>, 
 Stefano Babic <sbabic@nabladev.com>, Fabio Estevam <festevam@gmail.com>, 
 Utkarsh Gupta <utkarsh.gupta@nxp.com>,
 Stefan Bigler <stefan.bigler@securiton.ch>, 
 Heiko Schocher <hs@nabladev.com>, 
 =?utf-8?B?QsO2cmdlIFN0csO8bXBmZWw=?= <boerge.struempfel@gmail.com>
Subject: Re: [PATCH] configs: imx6dl_mamoj: disable SPL_CRYPTO
Message-ID: <ayMGhypCCMhkwPJL@DATAMODULBOERGELINUX>
References: <20261216-bst-main-mamoj-spl-crypto-v1-1-0f1c8823dc76@data-modul.com>
 <20261216160812.GW3263933@bill-the-cat>
In-Reply-To: <20261216160812.GW3263933@bill-the-cat>
X-ClientProxiedBy: ZRAP278CA0010.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:10::20) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|AS1PR01MB9516:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0e504b8a-4b0b-41db-9f97-6f106f701df1
request-id: 1dbb5875-2698-4a68-72cf-08df5bbeef60
X-MS-Office365-Filtering-Correlation-Id: 1dbb5875-2698-4a68-72cf-08df5bbeef60
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|366016|23010399003|7416014|376014|56012099006|5023799004|4143699003|18002099003|22082099003|55112099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261009223027099003|261022075727099003|261026121527099003|10067099003
X-Microsoft-Antispam-Message-Info: Sz4ZfgxYaDAaXrz3DoGpd5Mtue6U8e1v7q24Ae21RdAt8cUQF63SYuttcJKS+BX/+dR3wS3vkKCWvppRLkeDPcTG/93JjcHXVu/RO1pCAtJBCpzGGfT3F7yDyln9BrL+slXv75vsJC6icXxKpu3w3Kft/3lvl4X9rMz8tP7cIVtIJlgI9fTIlxGQLTACoO27e/Yd47s2Oj+SDxaTx1CGgAf453/y4oBZHzLU7JLQY2DskHdOYvXKqZI8egMus2hmSOlRMbnPxCQdHI1fsr0PdtCtKN+U+u2k11O+T+tmrAmpmdIS+Ht8vBtptjfUafESYI9RksoeRGBTIJS6B1iERqtN76JnZmiJvjwMhCegKPCQH2X5Ol+thOa6/sJsskbvYhkUjmzPt8OLy3Xvn1Bs8FeJ8WSA0eVW0IJyNkIlw6UkiBaJALRzbVnXSNiNU1123Wl7l7eAcCiAy66EAscUWrfWLQpvZZb0HhQun3Xblf/oQeBCeJdq+oX30ZgxeJx4WVCT/CV4YBgf3DrkuiWrOm4/d36doJxKX1XTXJtnWPPB9rIFgIb3u6bQlK1qsIrjB4EqEDxrPNukkYLst7isA03S7aXPGbLhT0oW1o9WG6aRenCfTwOhALFzS++1M7Iq
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(366016)(23010399003)(7416014)(376014)(56012099006)(5023799004)(4143699003)(18002099003)(22082099003)(55112099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261009223027099003)(261022075727099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M21SOGlwNG9kbVVZUXJDTHBLZzgzNFBiZnlYQ1NWR1Q2MEJZWGcyMTdQK2J1?=
 =?utf-8?B?ckFKV1VxaHZpOXoyQ1Z0a3JZMTdUVFVlNnI1WFJoS2NNK1UyTHM3WFdsNzEr?=
 =?utf-8?B?SmYvaU8xeU0vcTk5VkJmT2NUVUlRTG1QQzAyaWpmVzRrVWN0MW1ldzNMeXZQ?=
 =?utf-8?B?TE9YMERkVmZReDhoaHZRTVdVWDFGOVloQ2xxZm9aOExzYTBSSzBTenZkWXBq?=
 =?utf-8?B?MUU0dnJHUndCdlh6OWMrMTAvV1ZxcDZ2ekFJMTF5VWkySXNCbStQNndHc1pN?=
 =?utf-8?B?ckxBVzRZeVVLb2tWWTJVVTBLcUxMdGZNREEyUXpwMGRsL1RQcTZpT3hITWNv?=
 =?utf-8?B?aGpGQ0YzakRoQmEzdThublk2djZzcmNnVEVZL1E3SFJNcmxsc0RhblFSOEZ0?=
 =?utf-8?B?bWVBcXNHOWpDWE5WaHBDVCsyWU05VkJxUEN3em9keHhrZkVOcU9YaUVrN2Nt?=
 =?utf-8?B?L21YUDdha2tYMGY4YWpHbVZyZjZkd1JFa3hkMlhuSmEvTGhNN1JkY3NCUm9H?=
 =?utf-8?B?Qi9QekFWckZpaHl6WHFKMVdjMUh1TktlUmFxTUNuZldBSk92clZGTnBYM3RI?=
 =?utf-8?B?MHFoV0NqdUpEZWpCODZSb0RUSWx0YVRvT08vYUJvNkRNY2o3K1c0dlk2cWVp?=
 =?utf-8?B?S1NhQ3IxMGRpeUJNNGJNUW9tUVUrV05JNTRsWi9QeEcxcEtVQlpqMlo5OGs5?=
 =?utf-8?B?cytDa25vT1VCMG95WjBlZHFEMmVWZjFPb21KNkppbnJBbElDTU83YXF6d0hY?=
 =?utf-8?B?bHU0ZVFYS2RXdDRESDNtclMybVRYUmNtSUt0dFQ4b05URmRreTZ0N0lWVXNG?=
 =?utf-8?B?M25lUHQ0WnZ5bEJOa3g4TElhZ2dYOHRGTW00bXNzVUlJeVZaUXpIbTExZ2c3?=
 =?utf-8?B?ZXdaR0x0eTRZenhRemx0VmRqTHV1NW9ZTXZuQ3BIZXZLM0FERWxXc3ZYcnN5?=
 =?utf-8?B?U2JmYWJvVEVhZFBaN0lsWTdlaGRQWkpTUEtZMUlyRW5GS25vSDJBUnJSMmE3?=
 =?utf-8?B?T1VBQ2ZKYjlyVTJtei9FL2pGNi9ESTBHTnFPd1kwb2JwZDl6TTRCb3hvc1M2?=
 =?utf-8?B?SHZDNjJERjJOWXUzaElmSGdISjRpbi8rUngxTWN5Tk9rZkZLVU9YM016OERs?=
 =?utf-8?B?b0VWQ3BXK01PcVQxbGd3bDBNODd1M3J3NjdEWmpJOWhBazg2WFdxZUpDN3NY?=
 =?utf-8?B?NHdEOW5XNjhPdVBlcG03M1hSYXB3RXlzNzN2UEZXZm9tMnRhaElJNStuUlk2?=
 =?utf-8?B?ajBiaHpFdjFMSmtBWWpUcVFRT1hWaHhZaHRsclBFZS9McVI5eXNVY2dmUHdz?=
 =?utf-8?B?ZTFxTnM3YVNVbXREZFNPT3ovT2I5Z2VFMlF0NENDZ0dUWFNhdU1wYmZMV01S?=
 =?utf-8?B?R3c2Y08xRFByditkQ1FGcVhqd1VIdndsbUhydjVPNXlvT3JiRVNqSnIzL1Iy?=
 =?utf-8?B?dHBDcm5FbGp0SmVsZmpSRXBKdG1KMDQrWnFEMGgrRE0rUnBuUHUyZHl6ODdP?=
 =?utf-8?B?aTZGVGRJVWxURlhyZTdEYWNGTnRuY015dkIyeXFJUXFObjJjNWdUbDFYem81?=
 =?utf-8?B?ZHdUV1c1UFBob0I5OVgyZU5uZUhQejRhY3JHTXI0bTdka0JoTnlYL01VanlI?=
 =?utf-8?B?dkdYa0owVkU2L2svQ01ONDJuVldseEkwV04ycGpyOGhFcmJjNlBQVXZod24w?=
 =?utf-8?B?RW9XV2hPUmF0MlZ4OVZVSXVCNWIxOUgrS1F5L3RDaXBaN3FrNVljWnJWY0Vq?=
 =?utf-8?B?RWo0YWJLeXpJNE1oMlhnNGJFcFp2S2ZLMlFheFZwUjh5NVliWi9NT1UyRWk2?=
 =?utf-8?B?S3NxT3plNy9VMXdUamtwUHNVUm42bWlSTDIyakRZOGpIQzNsSDZ2MG1Pdng0?=
 =?utf-8?B?M1NrUXMxK0xhaGpMcGhhMTVYNVY2eTIvelJIK1cvdFhSRmFwNXJwa2hGZlli?=
 =?utf-8?B?RHoxNUlZQUttYUh0OGxLcEJScWw1R0s1R1N1aGFHL0ltZFdrYUd5MXFuYldh?=
 =?utf-8?B?VExyM0c4OWhGamNTTitRVmdROVNqQjY1MjViQkxFVnplZ3lIdUw1S29zYTJ4?=
 =?utf-8?B?NktEc0xDMlR6dHFmV3ZDSmhySzhjSkYrNFQyN1dqSi9kZFJraHBYMWN3Mk9x?=
 =?utf-8?B?NHIwTXM0eUpTMTNqTU1XQUQ1R0p3aWJmR2MyelNBUURlRDRydytyLzBjalIx?=
 =?utf-8?B?VXpNZEsyMTZsa2dTQmJXNlFsMHovUGFuUWVjejdocldiaVJYV25EVTlqanB5?=
 =?utf-8?B?YlBKaHpWSWtaNGQzMXppUWhFWDJTM1RtZE5uenZ4WUd1em9ZK1BpZFBRMWRp?=
 =?utf-8?B?TU43YUNLcjI1ZVBhK2dLOFdCZlNweXFrM0JtdGpOeWVKNnQrZzAxMlAybWJz?=
 =?utf-8?Q?tVF0VyqgdlQ/qWfACUSCakad2NEmTXOmL/GvxJBvZICDA?=
X-MS-Exchange-AntiSpam-MessageData-1: kotvHJ72PFPxL8sNr+59F3rTto1ayBZ4iqY=
X-Exchange-RoutingPolicyChecked: kKdwVtHEVY/7DGiuHedCJE4/qoYqO4K74IDpR7mhUE8bh/nQ43I3kKg2TsZYIHHOFIyHeS7S8jhDBKPWaf/fDxUGTHJ4ucRffoNs0ILK27EWJ1maKS+HWLF5r4JpMvsu/2Snjy2QRq89C1FZgZAoCpLs7lgfhC6FaCVmzXoYJ1xZSesuIYVtrrKRNaOLYxvYYSB7NAVynmt5kPZkm9UwkqIapB89wwDiy2/D82uGuVUCoFKiyu1AigFkKF1pgPfZ4ud0XSKTCZB4SsSZ2Nvk/sjyE6WvY8mkgKWCp7J9XqceV1Cs+qLIPuaQ44lv5RG/fXQjelVwIpVN4y2ED3A2jg==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1dbb5875-2698-4a68-72cf-08df5bbeef60
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:52:52.8774 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SQIkJdPPdIVNayedq1BQfmS+Db/kB9A0h2BKR+YIHyFnr1elEIz6tik9nyrZY9A5NT94HUsEuX0hMY60DPF3KWoQ2gyNTd42R6wC7DLscJ8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR01MB9516
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: JYOdtNOy7xD8Yew59Ss_Aa-lDzyigd2dA2pZCc-YLEU_1797457975
X-Mimecast-Originator: data-modul.com
Content-Type: text/plain; charset=UTF-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tom,

On Wed, Dec 16, 2026 at 10:08:12AM -0600, Tom Rini wrote:
> On Wed, Dec 16, 2026 at 04:19:29PM +0100, Boerge Struempfel wrote:
>> FSL_CAAM implies SPL_CRYPTO, which links the CAAM job ring driver into
>> the SPL. Nothing uses it there: the SPL device tree has no CAAM node,
>> and the job ring is only set up by arch_misc_init() and the dek_blob
>> command, both in U-Boot proper. Disabling it saves 4992 bytes of SPL
>> and leaves U-Boot proper unchanged.
>
> Based on the analysis, shouldn't this be a more broad fix? Or are there
> use cases for this on other platforms?

There are a few. Besides SPL hashing with hardware SHA, which the imply
was added for, several i.MX8M boards probe the CAAM job ring in SPL,
CHAIN_OF_TRUST uses the RSA driver there, and SPL_FSL_CAAM_RNG builds
the CAAM RNG driver into the SPL. I found no other SPL users of
drivers/crypto that relied on the imply.

So I sent a series that lets these users select SPL_CRYPTO themselves
and drops the imply from FSL_CAAM [1]. With it, this patch would no
longer be needed.

The catch is that this turns the default around: instead of every board
getting SPL_CRYPTO and the ones that do not need it turning it off,
every user now has to select it, so we have to be sure we found them
all. A missed user in code fails to link, but a driver that is only
bound through the device tree would quietly be missing, which build
tests cannot catch. I could only look for such users in the code. The
cover letter has the details. If you would rather keep the imply, this
patch alone solves the problem on imx6dl_mamoj.

[1] https://lore.kernel.org/r/20261216-bst-main-spl-crypto-for-sha-hw-accel=
-v1-0-7e05b30f6bc4@data-modul.com

--=20
Best regards,
Boerge Struempfel


