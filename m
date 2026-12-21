Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD3C606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 10:01:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=m2+rl74K;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=gw5dr+I4;
	dkim=pass (1024-bit key, unprotected) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=SG0Vi65Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A741C4062B;
	Mon, 21 Dec 2026 10:01:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mk9m9-A54EeN; Mon, 21 Dec 2026 10:01:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9D4C740624
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797847310;
	b=cH2jQhV0cpqUbjDXP/nro0+/sqM3lpR034E7ppIMIz8OrtN3vIAXs2JNtTukiMu8Wf/1
	 jUOSQsU8Wl9P2nt7TqwaKfvfb+GomdFn3Ca5K+/A74A8dUxRsWDFi/iPMR4bhEsHklOwY
	 GbkXJIxa5rMyoQeEc29TfsxMmHTxto5e6pbppimbDb2uUAxrgOVmHqDYbW3N42WIAY8j9
	 mg4rh6Fw2oHtw2XLZ2OihB91BTvUnlhXym4RoxmDY9OzY8+y6xhJFIpyZFrfXxnxk2XIF
	 JbsJWH8kGbr+5D/LkcQsvPbLb0HIW8t1UPs9OCd9svXLHkgf8f8ECfkfGWvQLNP35eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797847310;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=zhkiW2JZPvmCob4sb2+PHIoCjMtQMWpcEe3uyB3Yx1w=;
	b=oeRlnhWStB0i/g1m0CMnNnb/lSXFVYyZtf+2PwyaOO4H5wO6K3WdIJSJ+iVdFgQxRnrb
	 hTEZe2D82oxU8jPUV6vP3C9dBPm5DJW/iGASbUIjzUcRg6Iu64ZgzpOII3AHwZkFwfFAP
	 vze70d+ZiHN2MjHsLzuJiC21vfKQBcnux04tFL7+j3uYWz3uDm5F1qoV8t3iAqJtLqFdh
	 LgWSVEqtcHXyBC689+F0n/ALVcfNDdNyfvcTHSUStCvczCSd+k1r3EhLKiv9MRusby1as
	 M3qibv2jTqm2yzyovXeGPegKIvkQ0ekCYxn5Dy5VDmoRJxNFauUlmNHKX+muSv09kZg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=gw5dr+I4;
	dkim=pass header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=SG0Vi65Q;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797847310;
	bh=zhkiW2JZPvmCob4sb2+PHIoCjMtQMWpcEe3uyB3Yx1w=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=m2+rl74KYVm7M+cUgKk9QNb6bnt9A4YSECflBB5jaTg7JQSTLLl3W/ncTBSp7//BY
	 NZqM0GBQmhCRmsJW3Y3g78YYhA11KxleKrxkHNW2wS36H5lCxxP3RWrwNfmyWm+Kgp
	 SKWXlOZVCC1ZUdEvtarTC7R0yqyXqO2hGPhKyQwo6bdPu0wQ2TcTYh3/BqeCggAeGR
	 Hvz7iwurQEf609/xGmxwOoUixs3G43LCpfJTzIQEOWSPCw3uSDGHsGDVWeYF7DovxN
	 SLzVMYUR4PjnJ3Y9J2f230StoR46uwP3Tr0bdw6mlIEhoaiDrgsyCMQa71EXVFJdEp
	 lyjWxxq1zxoTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D4C740624;
	Mon, 21 Dec 2026 10:01:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4FCB7DA6
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:55:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3F9CC40520
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:55:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WDhw3Rx35sJB for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 08:55:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 076E54051D
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:18f0:1e00:4::6"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:18f0:1e00:4::6;
 helo=smtp14.infineon.com; envelope-from=takahiro.kuwano@infineon.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=infineon.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=infineon.com
 header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=gw5dr+I4;
 dkim=pass (1024-bit key,
 unprotected) header.d=infineon.onmicrosoft.com
 header.i=@infineon.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-infineon-onmicrosoft-com header.b=SG0Vi65Q
Received: from smtp14.infineon.com (smtp14.infineon.com
 [IPv6:2a00:18f0:1e00:4::6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 076E54051D
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 08:55:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
 t=1797843340; x=1829379340;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=zhkiW2JZPvmCob4sb2+PHIoCjMtQMWpcEe3uyB3Yx1w=;
 b=gw5dr+I4ae420ShAzFxrx4oVKrwAOaUekR9wjzGFLrrqrwxrkH4cPpTf
 Qz5IAdrX8PGempZHXK0+8D8WRSBfSPOyMdv55zuIJhAEH1SovndIrBC4f
 WjhKW9TdGboj9A9VFweStg0GBvuzSZTZk8TaX08/eL93+yxqmsa2Lg+mx M=;
X-CSE-ConnectionGUID: +2fzMMVXRZy39fvDso0p3A==
X-CSE-MsgGUID: +tlhhgT2SUuHrfUsY36NOw==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="161503614"
X-IronPort-AV: E=Sophos;i="6.29,118,1794870000"; d="scan'208";a="161503614"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE819.infineon.com) ([172.23.29.45])
 by smtp14.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 09:55:38 +0100
Received: from MUCSE832.infineon.com (172.23.7.104) by MUCSE819.infineon.com
 (172.23.29.45) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Mon, 21 Dec
 2026 09:55:37 +0100
Received: from DMUCS0010.ifxdmz.net (10.32.24.68) by MUCSE832.infineon.com
 (172.23.7.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Mon, 21 Dec 2026 09:55:37 +0100
Received: from AM0PR07CU002.outbound.protection.outlook.com (40.93.65.70) by
 ifxsmtp-edge.infineon.com (10.32.8.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 09:55:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zhkiW2JZPvmCob4sb2+PHIoCjMtQMWpcEe3uyB3Yx1w=;
 b=SG0Vi65QPLgH5jEpQfmWgRpHK0OebHZACwT3OUSh4Ij9LgOEhF37iUgRogSMx5N5nOA2AU11nc6jImx9RR7LYmKiXWwMSWJCFGLthJ8nOfk7Ap5xtdbd1329Nc8ZEeZbjo8SFClYB5Vyc13+5GGgcXy9Ejj8d2FVTNKYVTYE8mw=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by AS8PR03MB10151.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 21 Dec 2026 08:55:35 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 08:55:35 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <bastien.curutchet@bootlin.com>, <u-boot@lists.u-boot-project.org>
CC: <thomas.petazzoni@bootlin.com>, <vigneshr@ti.com>, <trini@konsulko.com>,
 <aristo.chen@canonical.com>, <chengminglin@mxic.com.tw>,
 <linchengming884@gmail.com>, <alvinzhou@mxic.com.tw>,
 <Tudor.Ambarus@microchip.com>, <Cyrille.Pitchen@microchip.com>,
 <miquel.raynal@bootlin.com>
Subject: RE: [PATCH 0/5] mtd: spi-nor: add generic flash support
Thread-Topic: [PATCH 0/5] mtd: spi-nor: add generic flash support
Thread-Index: AQHdgnXfAPmcBLPBx0m/25Vxq8tgF7dhiR0AgADjQNCABN9doA==
Date: Mon, 21 Dec 2026 08:55:35 +0000
Message-ID: <MA9PR03MB672438E91529D2CED17F199C6893592@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261202-spi-nor-sfdp-v1-0-7da74b91566d@bootlin.com>
 <e9fe73d5-7403-4dcc-9125-bf76004dedfa@bootlin.com>
 <MA9PR03MB672438F1E8D8DACD531E706AEE935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
In-Reply-To: <MA9PR03MB672438F1E8D8DACD531E706AEE935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|AS8PR03MB10151:EE_
x-ms-publictraffictype: Email
client-request-id: 8e75559d-3504-40ee-89c2-e9c97b8fca71
request-id: cd1322c7-3682-4ec0-60cf-08df5f402d8f
x-ms-office365-filtering-correlation-id: cd1322c7-3682-4ec0-60cf-08df5f402d8f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|7416014|10067099003|3023799007|6133799003|261028144727099003|261021121427099003|261022075727099003|261022105027099003|261026140227099003|261102123227099003|11063799006|56012099006|38070700021|4143699003|22082099003|18002099003;
x-microsoft-antispam-message-info: php1eMkutxi4f2eP57XjRFZxggjMU9+b2sSNIFTSLItqJNIr3gZIE2bYAIAfY4Dsrduea1pPjjBKHHQMNxyCwEStXqgXuIlwLNwpE0zyIaC73lTi6gmlOyksLVN1zW5bSJ8DvFtU66tiE4UodTSIeXsEJNOc+Kr/cmovzzJyVaqpYDEFve3IBapra0rYulLaXbXvXqO8FpCRXxRrrSim7e/FmEBbwmUKaWKiDk1n2F5au24Gnk6GAS00Hp9KleNyH/3c4I1gNtqYf70wQbG98o6bwVtTLEgvaZJZq9K0Yu6CMmKC4PB/r0VoOH3PrGYHFqIKZ81eQDswB1G5tIWmffBjAPJoFRR2+YosSJD6seVGPLoX1qqxt5ZI4Q2MVhV4Nfugk3Y3bDaf8as4z0PmJrabOkH9jOzOkto1i4YG1/SGQhnWgyO80LRJHod/luaATLwKsyKcfK+cpoA4mI5gbcpVzV+n+xDotA91m5MjG1bJLxOuKkpOnuq3q2wigvW2Zzoe+ZwFG6q+VeQL6YCHa6UM14kCUuMEW0dDwH9AdsfqQrfrNz/q9gGCFUHGUEPUJGqg0jQVMQ1sObUkxm8sPV4nWEUWAyuimNmpdXSP6D2d2LHGd7lFi+hYx55MqsbrhLea3yMczoNFEqwWIzyeD8Zy12jOnbtCTGDukwvSROpdQ/kCKDpBl6dQjtjzxnDJ4qytGaTYAcODrPpIa64nUnAH8GHbQze6+mMGUDKprOQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10067099003)(3023799007)(6133799003)(261028144727099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026140227099003)(261102123227099003)(11063799006)(56012099006)(38070700021)(4143699003)(22082099003)(18002099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?M3hKc0cwL0ZXQWlFbG13VnYvcmpZZ0hLV054eEhYWmh6ZUpqZjNzT3JzdU9L?=
 =?utf-8?B?QmdVV2pqWVJHRVJnck4velFLcTRwWDBOWnVZMGozRVh0c3ZSYUtmbnk5SEkx?=
 =?utf-8?B?bE9DRHdSQ0luVW9BRzdjU1Zua2p0dE1VVEtOZzhZSmNnYWhOSjlxbjNtTFhO?=
 =?utf-8?B?NFZObDE5UU9RYzlPc1h4Tjl4M0NaNGpGdFk3Rk15MXdCR05yZkw1UTRRNDdK?=
 =?utf-8?B?b01ZUmxXbzBpcWtFd3A2K09lbENiWFhXOEF3d3RuNTM2M1FqVlZnUm03UjY2?=
 =?utf-8?B?VEJxQjNhL3hxL1hTajRGdENFODFBYlhWL1pCOGxHeENrZHQ2M3FLZTVhREtp?=
 =?utf-8?B?UHBLcExRZGNNOTB0cWEvWG5hMSs1dmZ4RkdhS0EvMDIvZ3VZZ1hkVTF6dm11?=
 =?utf-8?B?enFuYTd2UVNWalIvKy9NdEZVbzNPWm1kNDJCd1ZoWWlvRDFFRnl3WjRXb25l?=
 =?utf-8?B?MFMzUlhETHZiUE4vcnBLY1RWVXVkUnY5WlFwSjlRZEFHOEZNQitLQ0p4TEs1?=
 =?utf-8?B?U1pVUXB5RlZENC8ydFRzMzFyV3hOZjRHQ1E3N3NJbzNpeGRsM1VFazNnNnFH?=
 =?utf-8?B?cWc3TXAvT09nZXRtM2RGS2djNVd0M1daVHZHWmx5VC95aEZyUXc3M3dTQXRW?=
 =?utf-8?B?N2pVSmVrMTBXNENhWVI2VkN5Z1VQRFRqeWpSUUtBeGhwbzkxQUoxVy9OUm1s?=
 =?utf-8?B?bVVNZ2VHaTh4TldJd2NDREZQdE1KZEMxdEhZTkpKTzJYbnNLbWdheXRGTmFn?=
 =?utf-8?B?azFrQStXb1VFd3dXYm5Fbll4YU4yRk1SRGtRQkltQ2x2N1J3UHBmT2UreXpP?=
 =?utf-8?B?aDc4b0k3VVFYMzc3UmRybXBJdkc1NmJJbFJrUlQzeGY4UEJvME1SL2JZZ09a?=
 =?utf-8?B?a254eXVTREpWVGFaMzhCMGVHdFNTcGZOYmk2NzhtTVFFajlMZzR3Nm1xbWEx?=
 =?utf-8?B?ZElhMjh4cm5GcUFWRndqckFlTk1jWHF6UGFUZnM5eDN4a3VyaG5Ya3U0NGJH?=
 =?utf-8?B?alBNVUhhRXFZTjAyN281L2Fmb3MvVERtcmEyL2pKcDFvUlZ2QjFUZ0orcDIz?=
 =?utf-8?B?WGtjMHltQmNELzBIa1I5d1B4Tit4RnVJbVlqQ2k3dWo0S2d5dlZ3M0pXYlhL?=
 =?utf-8?B?RzN1aVpscC83a0lqRldHUUI2ZFkwMDZDTFp4aUVIMzRoMW9MWHI1cnRMTzFR?=
 =?utf-8?B?c21VTXpPMHN0bU5nR01LNWxHMEJHakU2Qi9SVmVVcUZXRVFqSDVSWDk4NEZr?=
 =?utf-8?B?NWI2elVkVGk2c1hSM1JVZzhDZjB3Q2Zvdlo3TzNBVThna29UZzFHUjl1a090?=
 =?utf-8?B?UDRzTGlXTUlpY1dIMzBUbTNSSDU1Z0tlQzZSZllOdDBYMEpiUmpiSmVUeDUx?=
 =?utf-8?B?eEJ4VzRRU2dHQkc1TDd0bFIxSDg3Sk1sOGl4clRYb0xXVG5LOUZXR3p0NE0r?=
 =?utf-8?B?MDI4UUplMmVkaVFCMlY5RWQvWGFsOHNBWFJjemhUSVFNc0lQVzBlQzZycVFu?=
 =?utf-8?B?ZkFpMHdQUlBSRExaU1FyWmQ4Y3FQYmlRc2ttaG1yK3d5eTVUL0hvMkJreWZ6?=
 =?utf-8?B?UjNqTE45OTBuZ2c0Q1lOd2RBYjdMaThtUlRkbUoxZ3R2ckZTUFNRd0c1OFZj?=
 =?utf-8?B?ZytBN0lhQXVSVXdwNTROWTdIdVIxU2FMTWNZVW1CYUhMSklwU3MwK0dWU3ho?=
 =?utf-8?B?TTdrdkp3Nmdtam1ZanNoZDZiZEZXdTE2WklvalBCOVhkbkw5Y1o4ZEp5T0Vo?=
 =?utf-8?B?V1BSb1kwbW5oaTFaak5uTDFHb1lEbWtJd1pCR2JUZzFhYWhIL2xRTVZsSURO?=
 =?utf-8?B?MVZ5OXBybStKSkRlY25uL09ybFlYUVcwOVUyRER4bmdVdU1Va3pabmZ0cXNT?=
 =?utf-8?B?TjQ0eW1yamlYenZCdHN1emJhS3JsUmNYeGo0NEJXNkVoclRqMEcxWUNKS2E2?=
 =?utf-8?B?aElwZ1BmQ1dkV0JTV0gyS1VMYWxVU1pnRUF4cEZ2Nm5jdmc5UjZ0ZG1oakJp?=
 =?utf-8?B?UnQwTElldU96RDdJb0NGaUp3Vlp2bERld29ET21iWU5DSGtnRjRRRGM4dVhW?=
 =?utf-8?B?QjZNSktmZk4wV3A4MFNxcUFCZUZ5MnRuMzZ1RzRsWnFqZmJhMHgrcDVDWldQ?=
 =?utf-8?B?V1g3ei9IQjg1UENOWE9WVzZYcmJIZXZqQ2tvRXc3REN6cXFUU2NBZ1RsL1ZN?=
 =?utf-8?B?OW1iTlFPalpTa3p2c3orVWdzYk5pM1VRTzV0aHhuYXR4Uk9GMVRrbk80dTV3?=
 =?utf-8?B?L0kySHNKTDRINVZ3Yk13eTVtK3BENWpTdFFCcXJEa2FFbTlVUWZkT1NTWWRO?=
 =?utf-8?B?dndPcitWT1ZnR1RIWHNNb1Npa2dKaGZBNFBHVWNMUUpwdG9NaHl6UT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MP5iIxttpQ4CEBGX+MGO+oYABMgYR8gux9dQZKpIHYT92sZ8Lx0E5p6G1AaXUshObS4rCZSzDh0JuUCX01SYc0D1vHuTYHH+7vn//dxT3dyO9pchMYCQcqX/R1jZZvfDiX6Jn2qvnVRB5dPNZI5T4Ny40YRrSmMAB8MeRtn54LhsiPB5prYnWQXzfJvBDq4IAGqyDv1/kK3OgyAk9t1d2gh/9AZryuDd02iJpXrLJEBD91QDijPjVyILZkjdv+ltv1eaHzKUl68i92cAieZJJaUq2NyhEXaVCruzWsG7UeINh+RPv6TLKelM03rNSDHBAsp3Q8xkCO+DqfbrGOkizg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd1322c7-3682-4ec0-60cf-08df5f402d8f
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 08:55:35.6238 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: LQowHhNODkV/1TI024GmtMGXNspETca0eao5dysyYeXCM+uxAZMgOskyhqGQ+IxEjtojlpPa1lmHdJtceIFV3yLncdc3fyX0imL9dpv6FTk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB10151
X-OriginatorOrg: infineon.com
X-Mailman-Approved-At: Mon, 21 Dec 2026 10:01:21 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBIaSBCYXN0aWVuLA0KPiANCj4gPiBIaSBhbGwsDQo+ID4NCj4gPiBPbiAxMi8yLzI2IDQ6NTcg
UE0sIEJhc3RpZW4gQ3VydXRjaGV0IHdyb3RlOg0KPiA+ID4gU0ZEUCBwcm92aWRlcyBlbm91Z2gg
aW5mb3JtYXRpb24gdG8gc3VjY2Vzc2Z1bGx5IGluaXRpYWxpemUgYSBOT1ItZmxhc2gNCj4gPiA+
IGNoaXAuIFlldCBpZiB0aGUgSkVERUMgSUQgb2YgYSBOT1ItZmxhc2ggaXNuJ3QgbGlzdGVkIGlu
IG9uZSBvZiB0aGUNCj4gPiA+IG1hbnVmYWN0dXJlciB0YWJsZXMsIGl0cyBpbml0aWFsaXphdGlv
biBmYWlscywgZXZlbiBpZiBpdCBjb250YWlucyBTRkRQDQo+ID4gPiB0YWJsZXMuDQo+ID4gPg0K
PiA+ID4gQWRkIGEgImdlbmVyaWMgZmxhc2giIHRvIGJlIHVzZWQgYXMgYSBmYWxsYmFjayB3aGVu
IHRoZSBKRURFQyBJRCBpc24ndA0KPiA+ID4gcmVjb2duaXplZC4gVGhlIGluaXRpYWxpemF0aW9u
IHRoZW4gcmVsaWVzIG9ubHkgb24gdGhlIFNGRFAgcGFyc2luZy4NCj4gPiA+DQo+ID4gPiBBbHNv
IGFkZCBzdXBwb3J0IGZvciBwYXJzaW5nIHRoZSBvcHRpb25hbCA0LUJ5dGVzIEFkZHJlc3MgSW5z
dHJ1Y3Rpb24NCj4gPiA+IFRhYmxlIHRvIGJlIGFibGUgdG8gc3VwcG9ydCBnZW5lcmljIGZsYXNo
IGJpZ2dlciB0aGFuIDE2IE1pQi4NCj4gPiA+DQo+ID4gPiBQYXRjaCAxIHRvIDMgcHJlcGFyZSB0
aGUgaW50cm9kdWN0aW9uIG9mIHRoZSBnZW5lcmljIGZsYXNoIHN1cHBvcnQuDQo+ID4gPiBQYXRj
aCA0IGFkZHMgdGhlIGdlbmVyaWMgZmxhc2ggc3VwcG9ydA0KPiA+ID4gUGF0Y2ggNSBhZGRzIDRC
QUlUIHN1cHBvcnQNCj4gPiA+DQo+ID4gR2VudGxlIHBpbmcgaGVyZSA6KQ0KPiA+DQo+ID4gSGFz
IGFueW9uZSBoYWQgYSBjaGFuY2UgdG8gdGFrZSBhIGxvb2sgYXQgdGhpcz8NCj4gPg0KPiBTb3Jy
eSwgbm90IHlldCwgYnV0IEknbGwgdGFrZSBzb21lIHRpbWUgdG8gbG9vayBpbnRvIHRoaXMuDQo+
IA0KPiBUaGUgaWRlYSBvZiBnZW5lcmljIGZsYXNoIG11c3QgYmUgaW1wbGVtZW50ZWQgdG8gcHJl
dmVudCB0aGUgSUQNCj4gdGFibGUgZm9ybSBncm93aW5nIHRvbyBsYXJnZS4NCj4gDQoNCkkndmUg
dGVzdGVkIHdpdGggYSBjb3VwbGUgb2YgU3BhbnNpb24gY2hpcHMgd2l0aG91dCBlbmFibGluZyBD
T05GSUdfU1BBTlNJT04NCmFuZCBjb25maXJtZWQgdGhhdCB0aGV5IHdvcmsgZmluZS4gSSd2ZSBs
ZWZ0IG9uZSBxdWVzdGlvbiBvbiAjMyBwYXRjaC4NCg0KVGVzdGVkLWJ5OiBUYWthaGlybyBLdXdh
bm8gPHRha2FoaXJvLmt1d2Fub0BpbmZpbmVvbi5jb20+DQoNCg0KDQoNCg==
