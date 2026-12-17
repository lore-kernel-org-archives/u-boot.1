Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB66B606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vRYTsWip;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=I3CcijCh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7386760F07;
	Thu, 17 Dec 2026 18:58:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yhFR0ztakR5a; Thu, 17 Dec 2026 18:58:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8C547606FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533890;
	b=W3Nn3ni4BbtAvw4xIl64nHgrICRG4uxrj4nBV0h4edSoJDLN0QS+YdEW2iy0G+wStZr3
	 7KEoucXzHI5h23TKJST/WBTthbtFT9kCQQWf1HZh+8mLy34ToVCBZbBWIwE6nml9hsdxX
	 JPrAGG1NFSiV6Ib1AQofUlfHkrFGBe76rbXppLszYgtg8ykSypCr/1cHKV00zXMp7uyVu
	 QhrSusN3JZ96Z8zR/qQXrbpR2eFyX5rbs20r2Uz1r/3K3d5RZumFPo1P70gQ4PF1pK8qu
	 iT+HJcyuCB6SVM7mFPiNgl1uwWHcMAPsMUFn/N0NSI4InY/1tqZsghbgsZPp0R//CQg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533890;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:X-Change-ID:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mEPfk6X7hrNFABxJkWZ/nZU2ueAovrT6rcz2klyCTPw=;
	b=djQS79CjB8t7r6kWoLKrHOCS9fwpykdXF6MsFdySBM+l2MG7Givd6MsLu909hR2bcdNE
	 e4G3I0MQ1ECFsD6jMDnXJrdYqjF+DrkHv32Ox1ZLzn4hr0FBplInywI05sROgM+pJtczO
	 FVGTq2FoL0+ihSQs3qycuRc85YZZ6ZsiHrd70AIjI0L3BZ5AxpclmxY4ac8O7s93vFD+7
	 KipGdNM7t8GzsY7RzZbtqoJ6ISHMOwKd66YxDLv7EkAwwaVEuCsgcIvuB/7MenIqV83Wb
	 aUAY5gwNyWeq76hKDXNSRRV/R+Qr39su0qJFhG7i2UVIM7rJj2JwPfDWk0qY/TupgIA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533890;
	bh=mEPfk6X7hrNFABxJkWZ/nZU2ueAovrT6rcz2klyCTPw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=vRYTsWip+9rV4AIe9LrwstNAxGHUwtzzlQ4nH4mdwc/3R9oIaIyvFTPwhbIHWS0NL
	 rmgG7bvnj7zrFoO4D6cWconGzRQhmzlnlPSB1KcNyux77CaxsjgQ8F7qxTmFDnBXE9
	 svMUzrPVSD6OTVj/BfMtHvO7jV9/8NE59c5VSC0fR3oXCFLMashWuB8Yal4hJ2H0WE
	 nt4qlYsjbx2kG/Akw8N3PID4peiwq51OizH/0Qj3UW2sLc/sC5IDzDbirCqYtQaj8Q
	 IogO3Z7vgqvyaIKOLaEQrHcJVrmqBV1/eMVwt9JylIHAi+Ja3wDYdeRS2Z78Ls3fY/
	 FUK78rXbv4BWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8C547606FF;
	Thu, 17 Dec 2026 18:58:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B072F1BF
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 968B28223C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id krNxSYvaFt7t for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:58:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9AA378223A
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:d101::"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:111:f403:d101::;
 helo=bn8pr05cu002.outbound.protection.outlook.com;
 envelope-from=andres.cera@hotmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256
 header.s=selector1 header.b=I3CcijCh
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azolkn190110000.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:d101::])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9AA378223A
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mEPfk6X7hrNFABxJkWZ/nZU2ueAovrT6rcz2klyCTPw=;
 b=I3CcijChuRY48V+GP28DGiQ0yUfw2rYuwKpY9BPRXb2yodi2fmDusBMcM0S2Jwn9YYfiYfK4HGLN1hI4NCnEpA0uCPHoMrBgbIMYdiON4SZR1sTTLdxekB5XAaF2QvjJM8rtVJh1UzaCvxze4CKoS4swNtYZMJB3BZMJqgXROusZEiPXIa4mGHVaTeNEmYpIGKyPmnQRGxghvjcRr8AfrqsI8Bf62JUJdSZ40CefvXlz71moY0Bl9NW+qXMkt6VAuQupcioqOBMnBDYDL9Xhbix0gVQYrd/mr7memONLeuuTPc2Rt3rHc7I16lA0GTWUHDGw9ACxum3RHvAlO0RVAg==
Received: from BL0PR07MB4132.namprd07.prod.outlook.com (2603:10b6:207:4e::18)
 by SA1PR07MB11896.namprd07.prod.outlook.com (2603:10b6:806:4bf::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 18:58:04 +0000
Received: from BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa]) by BL0PR07MB4132.namprd07.prod.outlook.com
 ([fe80::5e1d:b6c6:8df0:42aa%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 18:58:02 +0000
From: Andres Cera <Andres.cera@hotmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Marek Vasut <marek.vasut+usb@mailbox.org>, Tom Rini <trini@konsulko.com>,
 Peng Fan <peng.fan@nxp.com>, Eugen Hristev <ehristev@kernel.org>,
 Jonas Karlman <jonas@kwiboo.se>, Quentin Schulz <u-boot@0leil.net>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Subject: [PATCH v2 0/5] usb: tcpm: Fix USB PD negotiation issues and restore
 early PD on ROCK 5B+
Date: Thu, 17 Dec 2026 13:57:53 -0500
Message-ID: <BL0PR07MB4132D83AE2D5E20D921034B3FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
X-Change-ID: 20261216-fix-tcpm-pd-loss-main-66b1e8c5171f
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LV3P220CA0076.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:408:2c5::20) To BL0PR07MB4132.namprd07.prod.outlook.com
 (2603:10b6:207:4e::18)
X-Microsoft-Original-Message-ID: <20261217185758.4192041-1-Andres.cera@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL0PR07MB4132:EE_|SA1PR07MB11896:EE_
X-MS-Office365-Filtering-Correlation-Id: d9d5e323-f952-4146-f43f-08df5c6faca1
X-Microsoft-Antispam: BCL:0;
 ARA:14566002|41001999006|24021099003|25010399006|12121999013|6090799003|25031999004|260925184616899003|5062599005|4140399003|19110799012|15080799012|23021999003|5072599009|8060799015|12091999003|52005399003|40105399003|56899033|440099028|3412199025;
X-Microsoft-Antispam-Message-Info: =?utf-8?B?WVVvTlhvN3pWR0xBcUhYbGhxOW9mNkdnNkFhZkhXYVlsL1h2VGQvQ1MrdnZP?=
 =?utf-8?B?dTdKT01lYlZWQUxndkZtbjZBc3U2ZmRlU1FuSW9aQUxPQjNPUGVReUFkQ080?=
 =?utf-8?B?QkxYYkhBMXFYUnJrWE0xYmNOQkRqdlhiSXgvbU5QUFJWNk5ZK2RWeHdIT2RQ?=
 =?utf-8?B?TzF5d044VVc1RzlVcEFNb2FKM0hDQ0tiR3l1MTBUVnhhV3hVRERSeUZOUjl5?=
 =?utf-8?B?V2lsZ0REY0E1UG81NWhGTS9XZDROU0VkNytWWWlEdHZScUJsaEJPYTBBVTZQ?=
 =?utf-8?B?RnZ4VkgxazFRWTlmaTFKc3BTdC84ZGRhYWdlK0p6Rmt5bzdNRmxnOVRPUGox?=
 =?utf-8?B?UzlkL1ljQTZORmgzK0xFOVR4dlhmaHFsZjVnYzZiRENMcTQ1TCtMM2tucFRw?=
 =?utf-8?B?elFKTFhaZVMzMzltR1IvbUo2M1Nody8xaUNNdkxOMWNURGNMSUFPOGpCNnly?=
 =?utf-8?B?WFg4YVQ0NlowemwzMENCNUdkWlZaZ1g3a2o1RVRqd0d0SDJsTWZKS2tYZUoy?=
 =?utf-8?B?a2tFZmJWNitKeFBUTEhXSytTRUJQTDl1SGVOWlZSTU84NzdYZ1hYUFlOK2k1?=
 =?utf-8?B?QkdSRlpxL3NUV0hpL2l1WlZ1VU83TFdabk9OWWFoalJTNk03TDk2OHEvUVgx?=
 =?utf-8?B?aDgxcmp0Rk5hTjFZckd5QWU1cVE1RTZOK01YdjA2RERBTUdsbXpQbmVOQW5w?=
 =?utf-8?B?ZjZCdUhlTkNpdTkxQUVvUERPc3FwaXNINUpKUnVhZy9keU1KU3VyeDJGSGc1?=
 =?utf-8?B?cjNBUXd4d2R5UGI5bGw3UFl4eWJqR3p3QlBmWFRScGh2TDdQZC9USm1SRXhT?=
 =?utf-8?B?RFlvdmhLRE1FRUNHbGMvOUV5QVVZTWc4bVN3TmhTS3lHdHhlY3puLzJybzdV?=
 =?utf-8?B?WEZNekhNTnBhRmNDQ2ovcXVYazBuT2FBTDlOWnlZVWN3YzNCQzVQb3V5Mmk0?=
 =?utf-8?B?ZVppV25mWms2MG01aDMwelJSdTg1QlFyV2ZIT1ZNcGM5MEs2MXlpZzYwSEl4?=
 =?utf-8?B?MzVHdlVhenlrMllRRklJY2pOZi9JcFBrVHQ3UDRjUlVnUTRULzNQclRNUVg3?=
 =?utf-8?B?M0xBWFVKbTloU3JNekRrbVlVdlJ1VXE1bjJIeVpZOWFTRDZnL3krdEd5ZlBi?=
 =?utf-8?B?OGZoRmtSbkZoY09ZRS9rK3hIb0RiMzh0Q2tlY1Vabzc4Z1hzdUNuWVNYUkVT?=
 =?utf-8?B?VUJsdkhmL2RlT25QMllGcCtPclVZV1JYNFkvVlRaMDQ1a0IyemRyN3cxN3g3?=
 =?utf-8?B?dDVBSWtuQnQ2M3hvQlE3NVRxeTdJVFBxbzlCckFFQ3JLbWtyKzRTVDNid3dU?=
 =?utf-8?B?MkJRamJBTnVteWpyYjdKRTdXUTBjODRKUjJiOWpiTnRkZHFmTEsvVkx2MW11?=
 =?utf-8?B?MEFyRUwrZ0tUWktsb3o5czJoR1NtbTdEUFllSFVHZVdsNkQ0b2I2RzZWTWNN?=
 =?utf-8?B?cFB2bkljOWpNZUxtc3EzN0hxRHpCakZpZjlIaURRK0E5bStneGlHc1Nxc2ZU?=
 =?utf-8?Q?pR0Ej9YIyWyVgK1Diarv8yHawbR?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aEpoL1ZIMDM4RldXd2RyRXRFRlgwdzJ5aTd2Q2MraEJDdjRsU0NYQWJHUllK?=
 =?utf-8?B?K1NvQjNoSC9rTkdYeEZxMUNzQUFrUURjaEY3YmNBWlc5amRmU2FIbnhRYk90?=
 =?utf-8?B?S1pSMjRjVGZKVEtXRjlsSk9za1lIWUlmNnFPWjU4dVg5UWlZWllGdXUvL0RL?=
 =?utf-8?B?eHNsOEZUUTY5QmwvSFZvb0l0cldrYkNtWjlHanJCVGNHS2ZDUmRzL09wRE1w?=
 =?utf-8?B?TkRqOG1sWjg3L3B4KytTUjFIVzY2QWxLSDUyekpZNTF6MFc1SVVCM214QjlJ?=
 =?utf-8?B?cWZseXkyTXZnV0E0RkZNcGxOZ3dTbWdQUldtMVFjeWEzSmc1TlR6UFFENjd1?=
 =?utf-8?B?SlFFWW5jbWdIbE4rS3NrM1RDdUR2MnUxbktFUThvWk9NdTBlaXZqNEpXTm5z?=
 =?utf-8?B?b0M2eHV6U1gvb1JZVGs2ZDdMYjUyNnI4TFpUQmNBMnVhRXlJVDAvQ1FPWjVT?=
 =?utf-8?B?OEdnczhIam8rTXJxK2ZXd1pLMlNEMkQ5M29NbVB1TitiOGFmODlHdlBqb1Uy?=
 =?utf-8?B?SzZHZU1OYkR5YktqMTVaR1dZTGlodHVTRmE0dWk5T2FoVkNrUVVnSUdubXNn?=
 =?utf-8?B?RVNsc3pyaFVRNk8rS3kvajJvcUNqMW8rMW5IZ2tRLzh1eFRYYkpLT1FyRTha?=
 =?utf-8?B?cWV1YnBLelJOQkFmSE1EdURUdTdRQWJPMFlPdy9pSkZxS1dnVWNnT05TYzEy?=
 =?utf-8?B?M2daZkRsK0NzWE5pbFg1WGpRTFV0d2dzZ21hWWtobC9rVWk2Rmo5V2c0REV0?=
 =?utf-8?B?YUVjczdkWURqeDU5RFgxMEw2dUJYcmNJVE9LVmRYcEpIazdpUDN2U3ZJTm95?=
 =?utf-8?B?UkNIWkVHZ1V1NHJBSkkzc0pJN0tGVHJickNjWXR3SzUybTRRMk0yTm0wdzZr?=
 =?utf-8?B?SDhYdFZ2SDBCc2lLSEV3bkxWeVRHVFNRUHBWOS9vdVJjRkdiN2EzbzVoRmla?=
 =?utf-8?B?amp1Vm5pRDdPZmRKTEI2T0FXZTJJM2M3eDd3SnN1b3lHSUFtK1Rxc2FhRGp1?=
 =?utf-8?B?U3QwVkpPRC9KdUlZU0RSSDNpaTArVmNzUkVTbTJsckd3WmViSTJwblhYOEJy?=
 =?utf-8?B?M3V2SGo1TDB6dSsrUEpxNnp1bExSYS83Y2ZaOGlqVTZIRUgxYkZnSHFIRHpY?=
 =?utf-8?B?YzF3TWtIZW0yek9ZU1RYa2toMm5oYUtYVUJWQjNHOWpCamVlY1BCSXpXS2dC?=
 =?utf-8?B?Q2d4T2V2L0JHQ1ZPcGZUZlgya2RkTDdFeW8vemtYcldwZVRlL2ZOaVgwTlNR?=
 =?utf-8?B?YktkMDhJOXFsWVhkN0VaMXp3YVNZMDNSRXIxUURsL1MrNmNsNXBhM3RXRWtF?=
 =?utf-8?B?alVITmlkc3ZXdXdrMjhlRDBrc284b3AxdXFsTGVNK1BYR1pRaUV5eHUxYmRN?=
 =?utf-8?B?cHNra1hqL2hTTGROOS9KSXVhdzl6WU0ycTF5Y3ZyZjcyVEEzR05NdXFuazdF?=
 =?utf-8?B?YVBTS01SeUhIblJUT3FJRVFzQTV3UE5kNTIzKzBqSDVPQklzUnFXYnRDV0FO?=
 =?utf-8?B?UGk3Wk4rZ0hJT3lqcXQ5Mi8rMWRNdSsrZ1hRNmZuREdmOUFkSzlWQThOcldr?=
 =?utf-8?B?Wm1lc0ZKWGFCalc2R1pWYW5rT3NwMjZYRlBCcVMzMHZzMDYwVUFlL3NLTHBa?=
 =?utf-8?B?RU5RSEh3STg3b2Z3SUNONVBVRmZ2Ymlzc1VMTmoxT0t3VEZ0Y1NDaGxlVTE0?=
 =?utf-8?B?aEpQd3NLUjBxT1dmLzN2ZjV3S2lvazhZeW1KM2U5NTc5ckdjS1g4T0Irczgx?=
 =?utf-8?B?YlVDWGdKVUhZSVFXTm1UNi8rMkMwbE5CZ2V0cFVzcmVhd3Q4WkVubldaVUZ4?=
 =?utf-8?B?K3lLY0FxczRzYXJja0dodHlVbzVNUFZzZHViQjZnMWZwa21tck9LbTE1Ujhx?=
 =?utf-8?Q?0Shgrnd+YKgsN?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-13ed7.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: d9d5e323-f952-4146-f43f-08df5c6faca1
X-MS-Exchange-CrossTenant-AuthSource: BL0PR07MB4132.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:58:02.4704 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR07MB11896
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes four USB Power Delivery (PD) issues in U-Boot's
shared drivers and restores early PD negotiation on the ROCK 5B+.

Patches 1, 2 and 4 fix the FUSB302 driver. Patch 3 fixes the common
Type-C Port Manager (TCPM) state machine. These issues can affect
other boards using the same code paths. I tested the series on a
ROCK 5B+ powered solely through its front USB-C port, where a PD
Hard Reset can interrupt power to the board.

When VBUS stays on across reset, the sink can send Soft_Reset and
receive Accept and Source_Capabilities close together. Patches 1 and
2 keep the acknowledged offer in the FIFO and drain it even if the
interrupt bits coalesce. Patch 3 keeps a queued reply from starting
a nested transmit while the first one is still pending.

Patch 4 came out of investigating an intermittent restart that I
still saw with patches 1-3 applied. The sink abandoned a Request
and sent a Hard Reset. On the bench I reproduced that sequence when
the FUSB302 reported an open CC pin during PD traffic. Recheck the
level once the line is quiet instead of acting on that sample.

Only patch 5 is board-specific. The ROCK 5B+ inherits a dual power
role with a sink preference. TCPM only requests automatic probing
for a port configured as a sink, so that preference alone does not
start PD negotiation at boot.

Patch 5 sets the power role to sink in the ROCK 5B+ U-Boot device
tree so the board can negotiate power before handoff to Linux. It
keeps the dual USB data role and leaves the OS device tree unchanged.
Please take the driver fixes first: enabling the sink path alone
exposed the message loss on every warm reset in the comparison below.

This series supersedes v1. Please apply it in place of v1, not on
top of it.

Changes in v2:
  - Patches 1-3 unchanged.
  - Add the CC recheck and the ROCK 5B+ U-Boot override.
  - Add control runs, the CC reproduction and untraced handoff tests.

v1 Message-ID:
<BL0PR07MB4132C1A0A1BF2CB89289D386FB5D2@BL0PR07MB4132.namprd07.prod.outlook.com>

Testing
-------

One ROCK 5B+, one charger and cable, front power only. The charger
stayed on across resets. An extra restart means another DDR banner
before the U-Boot prompt. The first comparisons used serial tracing.

Armbian v2026.04, already configured as a sink:

As reported in v1, two of eight early front-powered boots restarted
before handoff. Those boots did not record the CC level, so I cannot
attribute them to the same cause. In a separate traced control, 15
charger power cycles and 15 hand plug-ins all reached the prompt.

Warm resets from the U-Boot prompt:

  Configuration                              Extra restarts
  No fixes                                      30/30
  Peng Fan's 78d5f8cb only                       15/15
  78d5f8cb plus patches 1-2                       1/15
  78d5f8cb plus patches 1-3                       0/60

All 60 runs with patches 1-3 negotiated 9 V. In a separate set of
10 system-initiated warm reboots with the same fixes, one restarted
before handoff. The trace showed SNK_UNATTACHED 645 us after Request
completion, then HARD_RESET_SEND. It did not record STATUS0.

Upstream v2027.01-rc4:

  Configuration                              Extra restarts
  Stock dual power role, no PD events              0/15
  Sink override only                              15/15
  Sink override plus patches 1-3                    0/15

The stock run did not exercise early PD negotiation. With patches
1-3 and the override, all 15 runs negotiated 9 V.

With the sink override and patches 1-3, I then buffered CC samples
until the end of negotiation. All 30 resets with PD 3.0 replies and
all 30 with PD 2.0 replies reached 9 V. In each group two resets
went back to SNK_ATTACH_WAIT after Soft_Reset. Ignoring busy samples
avoided that extra attachment check in 30 PD 2.0 runs.

To reproduce the CC issue, I delayed the first poll after Request
by 243 us and stopped at HARD_RESET_SEND before transmitting it.
The FUSB302 readings were real, not injected. These are separate
diagnostic runs, not an estimate of the failure rate.

  Sink with patches 1-3         22/23 at 9 V, one reset decision
  Ignore busy samples only      23/23 at 9 V
  Recheck as in patch 4         23/23 at 9 V

The control also entered SNK_UNATTACHED 645 us after Request
completion. With the same eight STATUS0 readings, including 0xd0
during the Request, patch 4 kept the connection and reached 9 V.

The host model passed all four focused cases with patch 4: a
transient open, a quiet disconnect, and a disconnect during activity
with and without a second interrupt. Physical removal was not tested.

Finally, I tested all five patches on v2027.01-rc4 with no PD trace,
added delay or reset inhibition. At the U-Boot prompt, all 10 resets
reported 9 V and 2.23 A. In a separate 10 warm reboots initiated from
Linux, U-Boot handed off to Linux on the first attempt in all 10.

Signed-off-by: Andres Cera <Andres.cera@hotmail.com>
---
Andres Cera (5):
      usb: tcpm: fusb302: Preserve queued data on RX re-enable
      usb: tcpm: fusb302: Service RX by FIFO status
      usb: tcpm: Do not run the state machine from within itself
      usb: tcpm: fusb302: Recheck the CC level after PD activity
      arm: dts: rockchip: Restore early PD negotiation on ROCK 5B+

 arch/arm/dts/rk3588-rock-5b-plus-u-boot.dtsi |  7 ++++
 drivers/usb/tcpm/fusb302.c                   | 58 ++++++++++++++++++----------
 drivers/usb/tcpm/tcpm.c                      |  7 ++--
 3 files changed, 48 insertions(+), 24 deletions(-)

base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
change-id: 20261216-fix-tcpm-pd-loss-main-66b1e8c5171f

-- 
2.56.1

