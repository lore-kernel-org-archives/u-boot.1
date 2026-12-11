Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E2B606A6BA
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 22:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wmqac36P
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 120DC40C38;
	Fri, 11 Dec 2026 22:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o_NrKb6_EQVF; Fri, 11 Dec 2026 22:28:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DC81940B3B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797028128;
	b=jcA+oinfeAFunNcsYfxtikX7sOjt7QMOhSmdmkB4R7tKbLQ05czNwIs7a4r+OxVOoWto
	 cNrJP8PWfSPCBv6uIpQTihculcXSO0WMtDydvOkTeQTN9m4Kg0O5Zi9ki8lxmbxrqrnKl
	 7yeVPy3deiJiK4LmgBEStU941H51+OvC788yckPz2ZvwbrL+NGblR/maFCaRqRyG/hDpE
	 2poTcdHxJtZ9TyM4gZU0B3XUpCMD4xRkhFKcARoW/dlDvgmuAdCtafy9R9QL4k3+6j3qJ
	 qrJ45TaS/GVgm2tKImuC6JQLQdGrTlFKuFWGYIcsCZorpuO9rI1PPLOKFt+g+n9zlsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797028128;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-MC-Rep:
	 Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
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
	bh=BmfZp/HGL8hQpO55ZIw+dSSDeUci5iZqD2/Xm70g66M=;
	b=kwAiSxUdCzrofcSmQ2J1lfkvy0rYcfyM/BVOmAaPiGThPjU3C917uDfPCPLqRQITCheX
	 UwzfXea0o/Zz+PGF6ooqQ2JxMnPtbubnwT4ZDW7TmZ61jOai7PEvkuf5I2VvHblkSoBDz
	 /MDSl5m93Jom5KnORlyAxD30AH14quC5xcgiXhlmzHV0lBxQRpy62t4L7WyZ4i4Gzy6x4
	 03Pw6s7RX17Q/OiTofp0fVPupGsnEAOo9SrNvzvcH575xMhPz0P+s+fF9+UwWesDvSujT
	 K6pgAI7srWUDASYpstsksH8pzlh/u4welBtc01hM07K5XXgJjwiwrhvNRTliGQn4PiA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797028128;
	bh=BmfZp/HGL8hQpO55ZIw+dSSDeUci5iZqD2/Xm70g66M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wmqac36P1qEJpcG/K2K7l6JJ4eJbMXkqxtt+4pJG2EYpCJ5nbR/jOZY+D2z5v3h7A
	 LKEzL+RSigrzeDk3uYMAm0FLeKL/xvoy0MawPHK04C+wmwBy/6ChwWqvOfmkLr0EOJ
	 LYi6NNNeq1p/FLW2nVIxO7NgyxCYhjmcC/R0fQbUQLHfvJo2XN6bEGJearumfIO8PD
	 hXOgA3vRc1QGvJPjW0SgA696zDF2UhL3MDnlNgfpxuWI2dDBCn6c1Z7WEuqgWJ5Krw
	 ysDG2fybkyJMGDChvtp5SzWhWUzDew0XZ2C4ndt1Lqcn9Pq891Xn2qW3nNfpVtDEcb
	 vpMQHmpWYYbcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DC81940B3B;
	Fri, 11 Dec 2026 22:28:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 151E4111
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:28:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EEC0681087
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:28:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UG1dcCVNe7Qo for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 22:28:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C72C980D84
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=194.104.109.119
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.109.119;
 helo=de-smtp-delivery-119.mimecast.com;
 envelope-from=bstruempfel@data-modul.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=none (p=none dis=none)
 header.from=data-modul.com
Received: from de-smtp-delivery-119.mimecast.com
 (de-smtp-delivery-119.mimecast.com [194.104.109.119])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C72C980D84
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 22:28:38 +0000 (UTC)
X-MC-Rep: binary re single
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazon11021131.outbound.protection.outlook.com
 [52.101.65.131]) by relay.mimecast.com with ESMTP with STARTTLS with
 8BITMIME (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-34-oEE7LfshNguBp6xNt_IXCQ-2; Fri, 11 Dec 2026 22:27:21 +0000
X-MC-Unique: oEE7LfshNguBp6xNt_IXCQ-2
X-Mimecast-MFC-AGG-ID: oEE7LfshNguBp6xNt_IXCQ_1797028041
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24) by MRWPR01MB12470.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Fri, 11 Dec 2026 22:27:17 +0000
Received: from AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 ([fe80::561d:c9c2:9299:e2fe]) by
 AMBPR01MB12905.eurprd01.prod.exchangelabs.com ([fe80::561d:c9c2:9299:e2fe%5])
 with mapi id 15.21.0688.009; Fri, 11 Dec 2026 22:27:17 +0000
Date: Fri, 11 Dec 2026 23:27:15 +0100
From: =?utf-8?B?QsO2cmdlIFN0csO8bXBmZWw=?= <bstruempfel@data-modul.com>
To: Mattijs Korpershoek <mkorpershoek@kernel.org>
Cc: Peng Fan <peng.fan@nxp.com>, u-boot@lists.u-boot-project.org, 
 Lukasz Majewski <lukma@nabladev.com>, Marek Vasut <marek.vasut+usb@mailbox.org>,
 Tom Rini <trini@konsulko.com>, Ye Li <ye.li@nxp.com>, 
 Boerge Struempfel <boerge.struempfel@gmail.com>, Xu Yang <xu.yang_2@nxp.com>,
 Jason He <jason.he_1@nxp.com>
Subject: Re: [PATCH 3/3] usb: ci_udc: take a dequeued request away from the
 controller
Message-ID: <axx1TP-G3QBY_-4M@DATAMODULBOERGELINUX>
References: <20261203-bst-main-ci-udc-dequeue-flush-v1-0-7b3279b0a4f8@data-modul.com>
 <20261203-bst-main-ci-udc-dequeue-flush-v1-3-7b3279b0a4f8@data-modul.com>
 <179699475229.502074.711638820670882483.b4-review@b4>
In-Reply-To: <179699475229.502074.711638820670882483.b4-review@b4>
X-ClientProxiedBy: FR2P281CA0011.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a::21) To AMBPR01MB12905.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:723::24)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AMBPR01MB12905:EE_|MRWPR01MB12470:EE_
X-MS-PublicTrafficType: Email
client-request-id: 2cbfadc1-9d83-4c0f-ae3e-370c7fdb01f2
request-id: cc479558-4030-4944-80c7-08df57d5ea01
X-MS-Office365-Filtering-Correlation-Id: cc479558-4030-4944-80c7-08df57d5ea01
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|10070799003|7416014|1800799024|376014|55112099003|18002099003|22082099003|10067099003|56012099006|261022075727099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|4143699003|6133799003
X-Microsoft-Antispam-Message-Info: +RWZljmrj1qw/4LOC1CGtFUui3p1KwrOpe6qTB7hvrlP8NJjt2Xz8V+mEhcBb1/0tyX5+riT1moTXPG1O7mJgemyBrgFNm65JAw/0+L2dvg+u1SZ+LFiKiiV4h/FrCzJmBfYBoFw3V9acs5KLDQ2XKah1lKirR1Li/zF/+iSMICrXUFSIXAVmWKciViNtyrdnCDiAWeEGpCw6Wy762Jdo7k1odx+kXWi+x6fST1umGj55nE60dqmcUksip99Np6AavXZ6eNDQwhBW5RhrmTwCFKjS1hu8i9yZb2iBnsWTWXYS3yINYNzJMyxLyPSYVF2kTEH4dNbGy2mftvWXWOUDXVPg4IJ6TVgpr4DxY4UDW/17NlmsssNj45xJGQ5xrXLux5leuhnED6J1Q7Bo7sZhQULMzbOSOeK+4ppLIKyKCbAejEYLRpJvH0YmgFQ01NcqRnHyT+P6lsUGhpkVbc+FYMdN01aPsnvH8GfF/By7kuD7K6j+CKQrO12sXHJFdK6eFPPVBEt/dXrmh8H3L+5yz7kMAwDLtnH4gp0orSHvSFgbli5H5w8c0lj3ctDzc/N8CTsCRPZ9kPmOEBzfjqRtdIeh48B4I2WKujXdEkSixSY/ouhcf3pfMyJ9J+hVGzc0wgl4i6AKuI82JqaQ85RToSxE+st/WiQAZF0bPOeRnY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(10070799003)(7416014)(1800799024)(376014)(55112099003)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VEJGcklyN29qcjhDVTA3TFFUM01NdmNZRVZlZXNxSXc1a1RQcEtFcEtqZFdE?=
 =?utf-8?B?a3RzWnFsdmVGL05jRW5HNmUxbnUzZTZjcForWklURkdJOGRxamJWcmNiaVZG?=
 =?utf-8?B?SjdKazB3VnVLaXd1anBxa2FBSTV2bThVSVNTOWlVZUpYc1M2WENoanJWOHQ4?=
 =?utf-8?B?blRwc3Z6Wks0bkVEL21BM2IrNlQ3Sy9lM1lScDc5SlU2YUlrZjJwZ0svWHI2?=
 =?utf-8?B?YmppTHJaZTNYWlBEUlNsRFlTM1A0Y1pvUkJRUytDcllRZk5HNVZ6TWErZ2R5?=
 =?utf-8?B?blJEV3JNclJmRjhzZHZ5QmswU0doM1g2RkpoWUZCMnBvVEozZ1lFWlhvaTEr?=
 =?utf-8?B?b0JzRUorUE1LYldSSGxQODFxbGlQRHRSZ1dEVFBGVFBLUFByTW9ndDQ1S3Ez?=
 =?utf-8?B?Y1RRUnVlSzdrZWVPZVRmWmoydDJWZnEranpFYlRhbVNFRGFpZ1Z3OXRUR0cy?=
 =?utf-8?B?YWNiaXBFRVIrMTZKMDJJL0tmazVHNVloY0diK2RlbG1PZzVLVFRDUktRUVFa?=
 =?utf-8?B?aVdoc1IwNnJlaS9IbDZTLzRPSWswVXJFa1gxNGQyZUtGaWtjYlhkQjZqdndE?=
 =?utf-8?B?SnVMdktuazZNKy9aamx4YzM4VUF1UlRia0xmSldVQjNWeEZvQllSSmFtZUsz?=
 =?utf-8?B?c1VmR3ZHSlllcjRPREJyK1NDS29VVElGcHJSbmZGY24xVzV2YmN3Mko2Tyts?=
 =?utf-8?B?OTdhdVNaenprSGdvQ1BLTDA5YktqVUVpVXMyNmNWODlvRHFmWXd1T2NrZG5l?=
 =?utf-8?B?cllnQzF1aitzRE1mdHNzRmE2R0JRS2Q2WXRPc29FQzdCMDhweTZ3eVR4TGVR?=
 =?utf-8?B?NEczenI3aU1wVlZPdHBPZE5Jc1BoWjBNcjJ3UHRGMWlkazNvVmFJYXBPVkxF?=
 =?utf-8?B?WXl4M0ZjQm43VFRhV3RQdFFGdkxENWNrMmx1UEdCOWJuWGdyeW80THBKZ0M0?=
 =?utf-8?B?K1NOaU52N2I0aEtJSlZTNzlZMWw0OU5nWWQwYUorK05Ob2hrRHBqOTZ0QXZ4?=
 =?utf-8?B?a0Qxb2REaGZVRVZ2RmVMQWJvMkY5VjVCb0pvN0YzZU9mbEFyWStvUzRCTml0?=
 =?utf-8?B?S0dxbFRnZXQ0d1JSZHUvd0ZnSHZRWERjQ1dPaVhSWVlwQmN3TTRGMVUzZGpw?=
 =?utf-8?B?WWRLZitCSlpjaC84ejRWWDJ4bzdHVmFxbS9aSnpadUFwSStlK2Vqby9ZV09w?=
 =?utf-8?B?RTVMcTdLT21sMVpBdU9PekVCOXNJZ3VYRXRlb0dnZytCenQzR2tkOEtEUW5i?=
 =?utf-8?B?V05xOTUwcStZWE5iSk1PdnBSS25od2FCVUhaSjNLS2VSVkRsQmlNdkdQWWVI?=
 =?utf-8?B?eWRjdmlZdzNHN2EvUTUyN2I1bkQvR2Joajdta1hSQlROMmZHeGJ6dGxad1ph?=
 =?utf-8?B?QWVBRXRJV0hLMk9pR2hnYnBKblRCSEtwU21WY1JZVW9teFFnVFcwQ3ZlTTlT?=
 =?utf-8?B?TUpDU21sYlBhd01XQ1NTTk91WkdrNXd0cGJvZDRDMFZVSEdUbC9NdkZFVXZx?=
 =?utf-8?B?a3gwbjJYb1VkYW80aDdHakEzYzAxWlRqTytjdHJSdWpqMWJ3cm9rTERGRisr?=
 =?utf-8?B?YmpQU0hScTRXZ2R1YnJWZkFoVTVLWkhlYXVibHdZMjU2ZkJYZnd0VE9SVUYw?=
 =?utf-8?B?WFVMRUZ2Y1VRZ3VsZCtXbXRuaklySVJKZzB6c3VlTkgrWGtXTzVZSERNYVRa?=
 =?utf-8?B?MDliUlRSb2xaNmxhemNxS2t2ZHdpc0FWalNWNXJSN3ZuMUVZQmwvcDRSYWVn?=
 =?utf-8?B?blBTSEp0L2dHSytueXBueWxtYm5PazhxTUtiSDV1NXloWStRVFV1NjFRbnVa?=
 =?utf-8?B?cndsZnpTWnk4MGxpK2NJcXVORjJRMXdOWGNYVGRPMXBQSWo2MEtkbEZYSEVh?=
 =?utf-8?B?RkcxWndvcGhIeFZ2TS9CN2lXbFYzTGNpOTRSU25TUkZOeXVkS0wvYStSaFZy?=
 =?utf-8?B?OERTU0VHZTlTVDBTZml1TURHaVB3WHZ2aXFmaVFrUmJrc21xdnRnK1ZKQjF6?=
 =?utf-8?B?SmVSYXpNNDJoZ0ZVNjVhMHhSMW1WVCsvejk5Kzk4YWJTS2J0eHZTamZoQ2ZS?=
 =?utf-8?B?cmhYdFdLZEc0clhCZWQrWlhrb0RzeU1rcE9FL3kzWjlkbmU4TUZ1aFFtcnpO?=
 =?utf-8?B?TmVQWkxxallFbmF6QzAzMjNMOVVCaU9PUkNYb3AzejJ3NjQ3c2cxZDFtRHVK?=
 =?utf-8?B?L3VoeU84UU5HQ3VjV01CK25BTFdaei9lQVk3K09HcUYwbVpQeVlIOGN2ZXht?=
 =?utf-8?B?dHhsRzVyM0dkamhQSjZSd2NTcmNVUzlPMHNaNzl0UHVXNERFaFBjaDNyLzFX?=
 =?utf-8?B?bXBFMCtUcGxyKzMySE5wanJ0SWkrNlBPZEpCcDlQWWNCalY0eVNpRmlER3lm?=
 =?utf-8?Q?dyZyWX+s/pwZKIU6CL8ACnU7bK0Uh2x/12S4T93s5CPG6?=
X-MS-Exchange-AntiSpam-MessageData-1: Q75E9RfvLM0qrF8p2jShKqGk0e2yB2o8GLE=
X-Exchange-RoutingPolicyChecked: LHhMIMUb7Yor19aUHk4UwcpLh7kiDhsCw2qv9ctwdY+46y4z1SFavqM4UVOd5CKnDfM4BM5YhfIKb5fbz3xu2hgNVTEVn+0/HIgO3gc/Fv7BGMHpM7dp2eE3ex7nJhtvSDhiET97+ZV6s5o8CrGjGuuVqSVc+h66poTLHEHDV50iZZJBc6rE7jmA6aZhhRxNaIdTZEToNDFRy9dUK9bcFuIsE80Qd+xb4nGtoIGnTCz49A63jovjKt8a51LMe2Jfhg0ogWBS+WOznzvFnKVaWdx8uvEyNjOsVkCcxV7nvfBqmOK61axibBLc2ka/++b49qDLvQRZbrlPUzHdF9FoJw==
X-OriginatorOrg: data-modul.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc479558-4030-4944-80c7-08df57d5ea01
X-MS-Exchange-CrossTenant-AuthSource: AMBPR01MB12905.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:27:17.6616 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d72fb47f-f4be-4915-91c7-ebd53299157b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cpf780Lg40ScT7ocGxCs21Z+i5ly5gkycAY1vWIhCaoNxrhDc2JWszwa+aKzhDyxGaStKTJHWvLU20rkEEP6eGHE6nbn1xYjzEGm1e7FJrc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MRWPR01MB12470
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: a4A5bqDD6uWSNmFx9bddJF3jdca8BCjtv45Mh7gLsFA_1797028041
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Mattijs,

On Fri, Dec 11, 2026 at 02:12:32PM +0100, Mattijs Korpershoek wrote:
> Hi Boerge,
>=20
> Thank you for the patch.
>=20

Thank you for reviewing it.

> > ci_ep_dequeue() only removes the request from the software queue. If
> > it is the request the controller works on, its transfer stays primed,
> > and depending on whether and when the completion arrives:
> > - a completion can arrive after the request left the queue, and is
> >   then reported for the next request of the queue, whose buffer never
> >   received the data,
> > - the remaining requests of the endpoint are never submitted, because
> >   req_primed stays set,
> > - the extra dtds of a request larger than 16 KiB are never freed.
> >=20
> > Flush the endpoint when the dequeued request is the primed one, clear
> > its completion bit, free its extra dtds like handle_ep_complete() does,
> > and submit the next request of the queue. A flush that times out is
> > reported and the dequeue goes on, as the request has to leave the
> > queue either way.
> >=20
> > Fixes: 70eaeb03c1fc ("usb: gadget: ci_udc: implement usb_ep_ops dequeue=
 callback")
> > Signed-off-by: Boerge Struempfel <bstruempfel@data-modul.com>
> > ---
> >  drivers/usb/gadget/ci_udc.c | 31 +++++++++++++++++++++++++++++++
> >  1 file changed, 31 insertions(+)
> >
> > diff --git a/drivers/usb/gadget/ci_udc.c b/drivers/usb/gadget/ci_udc.c
> > index fc3e789b7584..beac7dc7371e 100644
> > --- a/drivers/usb/gadget/ci_udc.c
> > +++ b/drivers/usb/gadget/ci_udc.c
> > @@ -10,6 +10,7 @@
> >  #include <command.h>
> >  #include <config.h>
> >  #include <cpu_func.h>
> > +#include <log.h>
>=20
> Why log_() here? The rest of the file uses printf's. Can we either
> convert the file to use log_() everywhere (in a seperate commit) or use
> printf for error handling?
> This way, the code for the driver is consistent.

You are right. I'll switch to using printf in v2.

>=20
> The rest looks good,
> Thanks
> Mattijs
>=20

--=20
Best regards,
B=C3=B6rge Str=C3=BCmpfel



