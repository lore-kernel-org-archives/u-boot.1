Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A5A3606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KZtBL7xk;
	dkim=pass (1024-bit key, unprotected) header.d=ADALogics2.onmicrosoft.com header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-ADALogics2-onmicrosoft-com header.b=X0fmaX0W
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6FFE080E21;
	Wed, 16 Dec 2026 11:31:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mnjLd3J19pzP; Wed, 16 Dec 2026 11:31:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C93AB80CEE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420695;
	b=V5QAAeRhr/U3p/6GU1H5yDISS0aFGjsaL8OUILq7OM/e9nbm/msDWOopXuxIWm7RrQ26
	 A/d9PBEr8I1vKVIUKqDAZdlmzwfESokHOoNDRiVCKDQIWTkTi97qBC85+MQ82Ph0ZOK/7
	 GHvBTQmnue0+xUQ1kZAM2EOmHE8z5XxEJ/TEQOh5Lr6lJn1MNfWY6+0MwZ9yu5GsY2PnC
	 S3RvFFVv+1PE/NbSa+cX7T0lC9VikShmWlxPOJ+4m0ANZ/DS62HscROe9DD6/dzYgZNqd
	 w0R6YnslNfSl9QbQ80jEsoSNnEwLfl73QvS+pxZbda6Qh4ZvkZVJjKt4fLhlQ30v5Pg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420695;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=J9e27DOV2qY0Fh1bb0JyvFHn25cK4nQVYDkYzXab0C8=;
	b=o7ErZpr04Y2U6QMYuADUANwSdpYGdqojHGoLoQdfkmBNiIXJCG6nFvx4erQMJev2k4kl
	 TOSVVtzHUDskLCYkC2oLOzr/qCg1YSOtDoVC9HpuxJPGcRgxcqtp8XNLMu/U9nKhSrM7O
	 JO6lxwlQXTKfqWsHUpTaSjjVPTisvMKiFQ+nSBAaYPCyvTj893CF8hXqI5D9MqBOMZhJw
	 pYycfoApZSJ76oD+HsMvJhKhGWwsF5vIKaJ1OGLucEK/NvLx2sJtYxVrBxhX4mAyT5QMt
	 /TosLGSe7tMVfFC6YKuK4qHpA6HinlTP2eRfG4B4+XqL3QCWl+/HjBdYipOEIYWDI1w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420694;
	bh=J9e27DOV2qY0Fh1bb0JyvFHn25cK4nQVYDkYzXab0C8=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KZtBL7xkfJWssqVDq1L1+kNA4cLT5Yq9uCw490ovRQtSnpW6YwuEZFnVerJB8HzpR
	 wMmSyGBMJgmGsVvsTiOtetHpUqiE0dTcAfjL4Z8+6LDzdRpGpzaoQUXmegrR8HZfIR
	 vmfC31xAFlfW3WqHC1WaJiXRb6xv0/UT8ZpDTAOCwIngFm+DsTBj/wvVI0WXMMkI4r
	 6t55lwl5O6Mw0Mz+lM0Urg/CwLjXEwaeJx3p45VhjrpRrevazgftPoVLiP/CCJqkSW
	 bj1oAn/qNRnOjUXlQ97fW1P6MGMr85QFO1yFJbf4hIr4fRZoQ51jZGeAgg8De3jiDE
	 p/kksZF7rqzew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C93AB80CEE;
	Wed, 16 Dec 2026 11:31:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id F1ED31A6
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:19:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E154440DB1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:19:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gog3SmugROo2 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:19:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B72A540DFA
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c206::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c206::1;
 helo=cwxp265cu008.outbound.protection.outlook.com;
 envelope-from=stephan@adalogics.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=Adalogics.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=ADALogics2.onmicrosoft.com
 header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-ADALogics2-onmicrosoft-com header.b=X0fmaX0W
Received: from CWXP265CU008.outbound.protection.outlook.com
 (mail-ukwestazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c206::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B72A540DFA
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:19:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ADALogics2.onmicrosoft.com; s=selector2-ADALogics2-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=J9e27DOV2qY0Fh1bb0JyvFHn25cK4nQVYDkYzXab0C8=;
 b=X0fmaX0WvPXwodpt2gisp4Pl+wS7lyg7VM/7fsyBtZOH8zlZ8hY/jy0J9hVT7fLZbMyD+H3t5fDUcpR4MG3j7CYN7qvkZShfO8Z1U7Vl7JseT8mMG20E5yfWhEh5dwClNwWujaeqIticKsbg/WuKKtw0yuojh9N6Oh3ay+OMsYM=
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:da::18)
 by CW1P123MB7904.GBRP123.PROD.OUTLOOK.COM (2603:10a6:400:249::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 09:19:07 +0000
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31]) by LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 09:19:07 +0000
From: Stephan Lipp <Stephan@Adalogics.com>
To: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: David Korczynski <David@Adalogics.com>, Adam Korczynski
 <Adam@Adalogics.com>, Security-cvd <security-cvd@anthropic.com>,
 "lukma@nabladev.com" <lukma@nabladev.com>, "mkorpershoek@kernel.org"
 <mkorpershoek@kernel.org>, "marek.vasut+usb@mailbox.org"
 <marek.vasut+usb@mailbox.org>, "trini@konsulko.com" <trini@konsulko.com>
Subject: U-Boot: RNDIS gadget trusts host DataLength, unbounded memmove into
 .bss (ANT-2026-KBF66K68)
Thread-Topic: U-Boot: RNDIS gadget trusts host DataLength, unbounded memmove
 into .bss (ANT-2026-KBF66K68)
Thread-Index: AQHdjT5MvrtTksRyIEub6WIQO65yKw==
Date: Wed, 16 Dec 2026 09:19:06 +0000
Message-ID: <LNXP123MB207580762F27B38A4623DCB5B95E2@LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=Adalogics.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LNXP123MB2075:EE_|CW1P123MB7904:EE_
x-ms-office365-filtering-correlation-id: d9096779-6199-47e6-531d-08df5b55a2c2
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|10070799003|6049299003|376014|1800799024|23010399003|366016|261009221227099003|5023799004|8096899003|56012099006|261009223327099003|261009223027099003|261009220027099003|6133799003|4053099003|261009221727099003|38070700021|18002099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: +hGs19kaLOIwz5FztZZBv+ejTTsa6qDSMMM1uVL6/etE7IeDiDyYMe5ESJPl3VPmJj4RQl6RIO4J953LZLhNWdbNlOycmOR0t1FMzc0VK9JbyDDr5AAgPCBhb5qkgESV6cUK6TynvvRThCbBimqeAQzCjf+UogAkdFMNBHJfzSmpIwsDbZ+OS9ZSc0YM4CjfUFc7k08X+OEPf8oCvMJ675cgYFdJ+1b8+DS/5e4ikerbnIzzG2JtVngDqozfrT/aR4EJ4XxoC2dwwhcE+XCgIH/movytlwt2bFVZVnOvYT/2JZAIzbPARZnnUIgSmVMk+9Gbx8StgVwD5wnAneVihaRB2tiwt/+bQfPu50qYm5R6LY9wzaC7TkRBxwwS+RZiUpvhGMtb6vgS9fBCc4oR+iMPzLJXe39WN2C5hF7ZAlXf5HkQNu0s3i+/i2+nvjRP8nCW3ROgaem96kWYpsqFU7N3g7iCo41WSqifwZpEGU2cf0LeGqM5SsGoPOtPcu/c6norhynTPEpBWvMwf81WO/GTs0JI+2fxuygC0JGByNJCfBKsKtiwnCe/RgkDqtN9OlAcROPiSwSZP3XYQQwzsAHzhDig52yygYBcaF2xY7QjYFx9sGrayj1vdCcEo6gm
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(6049299003)(376014)(1800799024)(23010399003)(366016)(261009221227099003)(5023799004)(8096899003)(56012099006)(261009223327099003)(261009223027099003)(261009220027099003)(6133799003)(4053099003)(261009221727099003)(38070700021)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?Windows-1252?Q?2cDQclv/uv8oFeYjRWj1hSnpcm1VzCUZEVGk7Dszu9qMPbYxFf+RUMyv?=
 =?Windows-1252?Q?deZV/9A2aez5RtgC58ZcbJfFw2pYyab/0fF+cxbZgE449YYTrsQlMljx?=
 =?Windows-1252?Q?NnO8XroI69R/uZzs6TgFvfqua8B6hWzjSmnoRTygVeabHyHW9TCystYI?=
 =?Windows-1252?Q?20SaDA8hP7SzAraiVagzzymo1LSHfKwPVqr2rEVJG1s+Rj+R+DsmWERW?=
 =?Windows-1252?Q?9nmR0kTUf+4tJVWwHxgK47bSO9oR+4g/Q+E0I/SdjBDwn9ywmiY6bxca?=
 =?Windows-1252?Q?8IWO5yYpJ43F3jqAlqrWRKDIpKJrMqY3a7ijT/rNhhSlMu3KOLsTgWL+?=
 =?Windows-1252?Q?kknDqN233MZR8X+dkAw6CbjQpeGLStiAYuagYR18qn3ahKg+Omrn9Fm0?=
 =?Windows-1252?Q?oHlRAnvVQRmqIlxWD27hgg/PleIhk1XiJ4JVudVys8ZgiHnybT70/wb2?=
 =?Windows-1252?Q?uAaBlK2RVarYbJZ7wbJlA1EbDESWYQP4sbeTfeXJCAqFi/6QrsEWYFFd?=
 =?Windows-1252?Q?ECckFQj3jSb4lFuxN1Lx0eh/Fhl+odcHxrxJrjh8mqvDyTnu0sKqen4H?=
 =?Windows-1252?Q?VxKF0c/8yDSNC1L9OfrpGahimA0b9Wp9x9ogYuetUEOLOnQnkm9cbNuZ?=
 =?Windows-1252?Q?iVvWeYyk4Z+a8QbP80Jh8BGErb50gp36eLEPqK1DfK76jwiDBk/HMGwB?=
 =?Windows-1252?Q?iCW5UPG/TAEaA106+nEm6566ZlMq6tkGWf3ODxtUmAT3tNTrKghoweba?=
 =?Windows-1252?Q?pXGAwG+qCXrRXmssdtzEqrJune5jTRrT+txl1e6tKLdxXphjo78ppZdX?=
 =?Windows-1252?Q?a06z/DREL5A3FZKfp7Wv+7xw8YE4NFqr2/QqcWeWyNgJFSXmyH65iP0x?=
 =?Windows-1252?Q?VIC9iNE+zqtRxkBktkI9DDXUA/GL/fePCly2or0ZCucUA3p6tkGNmHIS?=
 =?Windows-1252?Q?/7wco64BwiaEW+jUHAo8CHB/0dfNfRPU+W3FOrD5bKAyCECQ14/OtLFX?=
 =?Windows-1252?Q?jNjhIT5ifrhqIelziMmkXpur2NxpTCIr8SK5HgUyaddqKnRQ9VRv9B4L?=
 =?Windows-1252?Q?FDBflg03wNVqhpJbK46U0OJLYJlHubBH2jBf07bLGzLxjyhS2keVo1OB?=
 =?Windows-1252?Q?UsMsdcz4fnMQ9kYTs0Io4uKakkQFrmCNJCwqPTUGazD6nBsnBBB8HzT/?=
 =?Windows-1252?Q?35gqBe/bbj+9DVcGZirG12cMSRCn7so5MMgTq2sNJV9tXzs+uqvIqdXN?=
 =?Windows-1252?Q?Ndm0eBkn9gv5FzzSdwXE+VuqJJPVnRdWmO2EZD+pKiNYk8oI10jjkPtL?=
 =?Windows-1252?Q?b1yplFv7ILOpE+lQxtat6pn0h/8tf8V8YjiM6CYOfd8KtLuZNiOzzrSY?=
 =?Windows-1252?Q?EuV//JvkkelX0UCmumMamZklNf3S6ATOSFmbKwLuG1DMJrsgc5QAaM6g?=
 =?Windows-1252?Q?exSmhPSUv65VEKwvDdtEsV/Ecsljuaor+fDo6RV/cX7ct3G32UH402EP?=
 =?Windows-1252?Q?OItzEY0BrQoDJ2SAZuqc32RqcV5OdqF7bazITySetHLMmNrH5q4AJNb8?=
 =?Windows-1252?Q?NBNe+dfMUXVxirs8jC4siol1TN/IWFimjNQtdb0DfC8yMhFwA2TqeT5a?=
 =?Windows-1252?Q?uax69jyEcODj+s/wuxSjVt+/fGoomjVQwiqDaxkrmheV1hSX2KlYJNGj?=
 =?Windows-1252?Q?P6mDYN5f+1Ca/durzg4+lpqr9ABWnas02ob324TeWwHUpOwWAfJHdMAY?=
 =?Windows-1252?Q?KOJ2ncrAuK9CTg1Zg9tzzOSpyitM7HiKgSHsLu4aQSipTOyv8u4mTppt?=
 =?Windows-1252?Q?41xNlmjkowpl5XCE+dBp5PQUQihaDfegNroFtkVX6vW7gNdBPJw6rWix?=
 =?Windows-1252?Q?GOoE13m7FpCfRE+E53/kPDYFIlpnZHeYfJZGUdhc1h/+rvGYQoBzGlyc?=
 =?Windows-1252?Q?ak/tMBjJ?=
x-ms-exchange-antispam-messagedata-1: qLncscZHdYW38g==
Content-Type: multipart/mixed;
 boundary="_004_LNXP123MB207580762F27B38A4623DCB5B95E2LNXP123MB2075GBRP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Adalogics.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: d9096779-6199-47e6-531d-08df5b55a2c2
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 09:19:06.9791 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4a262c48-49eb-487e-893b-c5902e6682ae
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 10C286DeW9Jtlqg2Yr2Win5SZzGEZQADOxLbrG7pYErptPpMVpF0wS41HFKBiT1/byULJwKxYWNp735KR2fH3w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P123MB7904
X-Mailman-Approved-At: Wed, 16 Dec 2026 11:31:20 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-4.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,ZIPFILE
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_004_LNXP123MB207580762F27B38A4623DCB5B95E2LNXP123MB2075GBRP_
Content-Type: multipart/alternative;
	boundary="_000_LNXP123MB207580762F27B38A4623DCB5B95E2LNXP123MB2075GBRP_"

--_000_LNXP123MB207580762F27B38A4623DCB5B95E2LNXP123MB2075GBRP_
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

Hello,

I want to report a buffer overflow in the USB RNDIS gadget: `rndis_rm_hdr()=
` takes `DataOffset`/`DataLength` straight from the host's RNDIS header and=
 does `memmove(buf, buf + offs, len)` with `len` unbounded, into a fixed 15=
36-byte `.bss` slot.

A self-contained reproducer is attached (`ANT-2026-KBF66K68-e2e.zip`), buil=
t at pinned commit `496cb67596cf83a0c75a9ccf138c6fb4069c730f` (current `mai=
n` HEAD).

This issue was found by Anthropic using Claude to study the security of ope=
n-source software; I am from Ada Logics and have validated it myself.

## Summary

`buf` is `req->buf =3D net_rx_packets[0]`, a 1536-byte `PKTSIZE_ALIGN` slot=
 in the static `.bss` array `net_pkt_buf[]`. `DataLength=3D0x8000` drives a=
 ~32 KB `memmove` over it: both write (dest) and read (src) ranges leave th=
e object, overflowing adjacent `net_pkt_buf[]` slots and `.bss` globals, in=
cluding function pointers like `udp_packet_handler`/`arp_packet_handler` us=
ed by later dispatch.

`offs` is an `int` derived from a host `u32` `DataOffset`; `offs >=3D lengt=
h` is a signed compare, so a large `DataOffset` makes `offs` negative and b=
ypasses it, adding control over placement to control over length.

## Location

- `rndis_rm_hdr` =97 unchecked `len`/`offs` feed the `memmove`: [`drivers/u=
sb/gadget/rndis.c` L1256-L1281](https://github.com/u-boot/u-boot/blob/496cb=
67596cf83a0c75a9ccf138c6fb4069c730f/drivers/usb/gadget/rndis.c#L1256-L1281)=
.
- `rx_complete` =97 supplies `req->buf =3D net_rx_packets[0]` and calls `rn=
dis_rm_hdr` before its own size check: [`drivers/usb/gadget/ether.c` L1505-=
L1533](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6f=
b4069c730f/drivers/usb/gadget/ether.c#L1505-L1533).

## Root Cause

```c
/* drivers/usb/gadget/rndis.c */
offs =3D get_unaligned_le32(tmp++) + 8;
if (offs >=3D length)               /* signed compare: huge DataOffset -> n=
egative offs bypasses this */
    return -EOVERFLOW;

len =3D get_unaligned_le32(tmp++);  /* host DataLength, used as-is below */
if (len + sizeof(struct rndis_packet_msg_type) !=3D length)
    debug(...);                   /* mismatch only logged, never rejected *=
/

memmove(buf, buf + offs, len);    /* len unbounded against buf's real size =
*/
```

```c
/* drivers/usb/gadget/ether.c, rx_complete() */
int length =3D rndis_rm_hdr(req->buf, req->actual);   /* memmove already ra=
n */
if (req->actual < ETH_HLEN || PKTSIZE_ALIGN < req->actual) {  /* checked to=
o late */
```

Neither check bounds the copy: the `debug()` branch never rejects, and `rx_=
complete()`'s size check runs only after `rndis_rm_hdr()` has already execu=
ted, against `req->actual` =97 independent of the host's `DataLength`.

## Impact

A malicious host controls both the size and (via signed `offs`) the placeme=
nt of a `memmove` into `.bss`, corrupting adjacent `net_pkt_buf[]` slots an=
d dispatched function pointers. On a bootloader with no ASLR or stack canar=
ies, that could give the host code execution; I have not built or run an ex=
ploit chain, so this is reasoned from the code, not demonstrated. `DataOffs=
et=3D0` gives a less-controlled overwrite than negative `offs`; I have not =
characterised that difference further. I leave the final severity to you.

## Reachability / Scope

Requires attacker-controlled USB host access to a device running the RNDIS =
gadget, built with `CONFIG_USB_ETH_RNDIS`. No in-tree defconfig enables it =
(a Kconfig choice against CDC, no default); 37 enable `CONFIG_USB_ETHER` in=
stead =97 so today this affects out-of-tree/vendor configs, not any board U=
-Boot ships, a mitigating factor worth confirming yourselves. Reproduced ag=
ainst upstream `main` at the pinned commit above; I have not tested any rel=
eased tag.

## Validated Evidence

Unit harness linking the real, unmodified `rndis.o` (built by U-Boot's own =
kbuild from `sandbox_defconfig` with `CONFIG_USB_ETH_RNDIS=3Dy` and ASan) a=
gainst a 1536-byte global sized like `net_rx_packets[0]`:

```console
[CONTROL] well-formed: DataOffset=3D36 (offs=3D44), DataLength=3D20, len=3D=
64
[CONTROL] rndis_rm_hdr returned 44 -- no overflow, as expected

[ATTACK] forged DataLength=3D0x8000 (32768), DataOffset=3D36 (offs=3D44), l=
en=3D64
=3D=3D10=3D=3DERROR: AddressSanitizer: global-buffer-overflow on address 0x=
647ecc028260
READ of size 32768 at 0x647ecc028260 thread T0
    #1 0x647ecbabb9f8 in rndis_rm_hdr /src/repo/drivers/usb/gadget/rndis.c:=
1280:2
0x647ecc028260 is located 0 bytes after global variable 'rx_slot' ... of si=
ze 1536
SUMMARY: AddressSanitizer: global-buffer-overflow .../rndis.c:1280:2 in rnd=
is_rm_hdr
=3D=3D10=3D=3DABORTING
```

ASan validates the `memmove` source first, hence the READ heading, but both=
 operands are out of bounds: write (dest =3D `buf`) overflows by 31232 byte=
s, read (src =3D `buf+44`) by 31276 bytes =97 the host-controlled-size out-=
of-bounds *write* is the primitive that matters. The control run returns cl=
eanly, isolating the overflow to the forged `DataLength`.

This is a unit test of the real `rndis_rm_hdr()`; sandbox has no USB device=
-controller emulation, so the full host-to-gadget path is argued from the c=
ode above, not reproduced end-to-end.

## Reproducer (attached: `ANT-2026-KBF66K68-e2e.zip`)

```console
unzip ANT-2026-KBF66K68-e2e.zip && cd ANT-2026-KBF66K68
docker build -t ant-2026-kbf66k68 reproducer/
docker run --rm ant-2026-kbf66k68
```

The container clones `u-boot/u-boot`, checks out the pinned commit, configu=
res `sandbox_defconfig` with `CONFIG_USB_ETH_RNDIS=3Dy`, compiles the real =
`rndis.o` with ASan, and links it against the harness above via `--gc-secti=
ons` (only `rndis_rm_hdr` is kept, nothing stubbed). Everything runs inside=
 the container.

## Credit, Disclosure and OSS Scanner

Found by Anthropic using Claude to study the security of open-source softwa=
re, validated manually by Ada Logics.

This disclosure follows Anthropic's coordinated vulnerability disclosure po=
licy (https://www.anthropic.com/coordinated-vulnerability-disclosure, 90-da=
y).

OSS Scanner is a service by Anthropic to scan open-source repositories for =
security vulnerabilities. Projects that join will receive thorough, periodi=
c security scans by our strongest models at no cost. Maintainers receive bu=
g reports including reproducers and proposed patches, triaged according to =
a threat model they specify.

Enrolling is self-serve, all a maintainer needs to do is open a PR at githu=
b.com/anthropics/oss-scanner.

red.anthropic.com/oss-scanner

Kind regards,
Stephan
ADA Logics Ltd is registered in England. No: 11624074.
Registered office: 266 Banbury Road, Post Box 292,
OX2 7DL, Oxford, Oxfordshire , United Kingdom

--_000_LNXP123MB207580762F27B38A4623DCB5B95E2LNXP123MB2075GBRP_
Content-Type: text/html; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DWindows-1=
252">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Hello,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
I want to report a buffer overflow in the USB RNDIS gadget: `rndis_rm_hdr()=
` takes `DataOffset`/`DataLength` straight from the host's RNDIS header and=
 does `memmove(buf, buf + offs, len)` with `len` unbounded, into a fixed 15=
36-byte `.bss` slot.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
A self-contained reproducer is attached (`ANT-2026-KBF66K68-e2e.zip`), buil=
t at pinned commit `496cb67596cf83a0c75a9ccf138c6fb4069c730f` (current `mai=
n` HEAD).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
This issue was found by Anthropic using Claude to study the security of ope=
n-source software; I am from Ada Logics and have validated it myself.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Summary</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
`buf` is `req-&gt;buf =3D net_rx_packets[0]`, a 1536-byte `PKTSIZE_ALIGN` s=
lot in the static `.bss` array `net_pkt_buf[]`. `DataLength=3D0x8000` drive=
s a ~32 KB `memmove` over it: both write (dest) and read (src) ranges leave=
 the object, overflowing adjacent `net_pkt_buf[]`
 slots and `.bss` globals, including function pointers like `udp_packet_han=
dler`/`arp_packet_handler` used by later dispatch.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
`offs` is an `int` derived from a host `u32` `DataOffset`; `offs &gt;=3D le=
ngth` is a signed compare, so a large `DataOffset` makes `offs` negative an=
d bypasses it, adding control over placement to control over length.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Location</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `rndis_rm_hdr` =97 unchecked `len`/`offs` feed the `memmove`: [`drivers/u=
sb/gadget/rndis.c` L1256-L1281](https://github.com/u-boot/u-boot/blob/496cb=
67596cf83a0c75a9ccf138c6fb4069c730f/drivers/usb/gadget/rndis.c#L1256-L1281)=
.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `rx_complete` =97 supplies `req-&gt;buf =3D net_rx_packets[0]` and calls =
`rndis_rm_hdr` before its own size check: [`drivers/usb/gadget/ether.c` L15=
05-L1533](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138=
c6fb4069c730f/drivers/usb/gadget/ether.c#L1505-L1533).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Root Cause</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```c</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
/* drivers/usb/gadget/rndis.c */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
offs =3D get_unaligned_le32(tmp++) + 8;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
if (offs &gt;=3D length) &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; /=
* signed compare: huge DataOffset -&gt; negative offs bypasses this */</div=
>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; return -EOVERFLOW;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
len =3D get_unaligned_le32(tmp++); &nbsp;/* host DataLength, used as-is bel=
ow */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
if (len + sizeof(struct rndis_packet_msg_type) !=3D length)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; debug(...); &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; =
&nbsp; &nbsp; /* mismatch only logged, never rejected */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
memmove(buf, buf + offs, len); &nbsp; &nbsp;/* len unbounded against buf's =
real size */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```c</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
/* drivers/usb/gadget/ether.c, rx_complete() */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
int length =3D rndis_rm_hdr(req-&gt;buf, req-&gt;actual); &nbsp; /* memmove=
 already ran */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
if (req-&gt;actual &lt; ETH_HLEN || PKTSIZE_ALIGN &lt; req-&gt;actual) { &n=
bsp;/* checked too late */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Neither check bounds the copy: the `debug()` branch never rejects, and `rx_=
complete()`'s size check runs only after `rndis_rm_hdr()` has already execu=
ted, against `req-&gt;actual` =97 independent of the host's `DataLength`.</=
div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Impact</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
A malicious host controls both the size and (via signed `offs`) the placeme=
nt of a `memmove` into `.bss`, corrupting adjacent `net_pkt_buf[]` slots an=
d dispatched function pointers. On a bootloader with no ASLR or stack canar=
ies, that could give the host code
 execution; I have not built or run an exploit chain, so this is reasoned f=
rom the code, not demonstrated. `DataOffset=3D0` gives a less-controlled ov=
erwrite than negative `offs`; I have not characterised that difference furt=
her. I leave the final severity to
 you.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Reachability / Scope</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Requires attacker-controlled USB host access to a device running the RNDIS =
gadget, built with `CONFIG_USB_ETH_RNDIS`. No in-tree defconfig enables it =
(a Kconfig choice against CDC, no default); 37 enable `CONFIG_USB_ETHER` in=
stead =97 so today this affects out-of-tree/vendor
 configs, not any board U-Boot ships, a mitigating factor worth confirming =
yourselves. Reproduced against upstream `main` at the pinned commit above; =
I have not tested any released tag.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Validated Evidence</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Unit harness linking the real, unmodified `rndis.o` (built by U-Boot's own =
kbuild from `sandbox_defconfig` with `CONFIG_USB_ETH_RNDIS=3Dy` and ASan) a=
gainst a 1536-byte global sized like `net_rx_packets[0]`:</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```console</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
[CONTROL] well-formed: DataOffset=3D36 (offs=3D44), DataLength=3D20, len=3D=
64</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
[CONTROL] rndis_rm_hdr returned 44 -- no overflow, as expected</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
[ATTACK] forged DataLength=3D0x8000 (32768), DataOffset=3D36 (offs=3D44), l=
en=3D64</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
=3D=3D10=3D=3DERROR: AddressSanitizer: global-buffer-overflow on address 0x=
647ecc028260</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
READ of size 32768 at 0x647ecc028260 thread T0</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; #1 0x647ecbabb9f8 in rndis_rm_hdr /src/repo/drivers/usb/gadge=
t/rndis.c:1280:2</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
0x647ecc028260 is located 0 bytes after global variable 'rx_slot' ... of si=
ze 1536</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
SUMMARY: AddressSanitizer: global-buffer-overflow .../rndis.c:1280:2 in rnd=
is_rm_hdr</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
=3D=3D10=3D=3DABORTING</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
ASan validates the `memmove` source first, hence the READ heading, but both=
 operands are out of bounds: write (dest =3D `buf`) overflows by 31232 byte=
s, read (src =3D `buf+44`) by 31276 bytes =97 the host-controlled-size out-=
of-bounds *write* is the primitive that
 matters. The control run returns cleanly, isolating the overflow to the fo=
rged `DataLength`.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
This is a unit test of the real `rndis_rm_hdr()`; sandbox has no USB device=
-controller emulation, so the full host-to-gadget path is argued from the c=
ode above, not reproduced end-to-end.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Reproducer (attached: `ANT-2026-KBF66K68-e2e.zip`)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```console</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
unzip ANT-2026-KBF66K68-e2e.zip &amp;&amp; cd ANT-2026-KBF66K68</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
docker build -t ant-2026-kbf66k68 reproducer/</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
docker run --rm ant-2026-kbf66k68</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
```</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
The container clones `u-boot/u-boot`, checks out the pinned commit, configu=
res `sandbox_defconfig` with `CONFIG_USB_ETH_RNDIS=3Dy`, compiles the real =
`rndis.o` with ASan, and links it against the harness above via `--gc-secti=
ons` (only `rndis_rm_hdr` is kept,
 nothing stubbed). Everything runs inside the container.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Credit, Disclosure and OSS Scanner</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Found by Anthropic using Claude to study the security of open-source softwa=
re, validated manually by Ada Logics.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
This disclosure follows Anthropic's coordinated vulnerability disclosure po=
licy (https://www.anthropic.com/coordinated-vulnerability-disclosure, 90-da=
y).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
OSS Scanner is a service by Anthropic to scan open-source repositories for =
security vulnerabilities. Projects that join will receive thorough, periodi=
c security scans by our strongest models at no cost. Maintainers receive bu=
g reports including reproducers
 and proposed patches, triaged according to a threat model they specify.</d=
iv>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Enrolling is self-serve, all a maintainer needs to do is open a PR at githu=
b.com/anthropics/oss-scanner.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
red.anthropic.com/oss-scanner</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Kind regards,</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Stephan</div>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0 Transitional//EN"><span style=
=3D"FONT-SIZE: 10pt; FONT-FAMILY: Arial; WIDTH: 483px; PADDING-BOTTOM: 20px=
; PADDING-TOP: 20px; font-size: 10px; color: gray" valign=3D"top" colspan=
=3D"2">ADA Logics Ltd is registered in England.
 No: 11624074.<br>
Registered office: 266 Banbury Road, Post Box 292, <br>
OX2 7DL, Oxford, Oxfordshire , United Kingdom</span>
</body>
</html>

--_000_LNXP123MB207580762F27B38A4623DCB5B95E2LNXP123MB2075GBRP_--

--_004_LNXP123MB207580762F27B38A4623DCB5B95E2LNXP123MB2075GBRP_
Content-Type: application/x-zip-compressed; name="ANT-2026-KBF66K68-e2e.zip"
Content-Description: ANT-2026-KBF66K68-e2e.zip
Content-Disposition: attachment; filename="ANT-2026-KBF66K68-e2e.zip";
	size=5053; creation-date="Wed, 16 Dec 2026 09:19:01 GMT";
	modification-date="Wed, 16 Dec 2026 09:19:06 GMT"
Content-Transfer-Encoding: base64

UEsDBBQAAAAIAAAAIQDJmEqHQQUAAOcKAAAnAAAAQU5ULTIwMjYtS0JGNjZLNjgvcmVwcm9kdWNl
ci9Eb2NrZXJmaWxlnVZtU9s4EP6eX7GTY1p6RXEIlLb03JuQGMgUEiYJfblez5Vl2dFgSz5JBtLS
/34r552Wzk3zIbZXu+t9efZZHw8H51BGpbTlYWu/0dyvBf230A2Oeu1+eDwc9MdBv+tLJYW0XFNm
xTWv/QYXQkoew3WZSZRGGQem8lxY8KEsjNWc5lCSSCnrzS6QUyHhNGh3YbvVbB2Q3RZpvnjSQF9d
ntAysxBpKtkEhIHPTvnzK1BapEJ6OTX4bndAIdHqC5eQC62VBipjyEtjQeIbIg6l4XGj1h6ewBj/
gnHYGZyf98b+/ssDFh08f4aX5MUebbLnz+hLxpLdvRfsIIn2mwcv2fO9ZlKZds7a/ZPwbTAc9QZ9
v9Ws1YaXfaCFJSm3mF5MLYdHj5YSIY2lWQZkCoRIRebPRHNXEy5jA3/XYP5jlDCurUgEQzcGUuFK
c8UhZQwiYZSEJOO3ELE1o2JqJ0ruLa4k5tfLe8NtWVilMrMUFVOeJTORuRHpmiM0FIwT7A8nGFwh
MqxrWYq4cpmJyJisuk3wZM3uxuWZyrJIITMRZpZxajgYldgbqjkptCpcVtw4tzkmMbPFKlWm5N8B
eDYvvCy7zhtmAhNrC3PoeVjDRiVTOl0eohWb5CqGp7ebVkunG9Ktrxsd+7ZS+7UOZVSm5Dun7m0/
kIpopq/td4dVIZex6ByITsC7ptpDK5c5Xo013u81HIIOZRM+G6RMSY4hg7AG1I2EjE653gE7QdxT
GAUX7WF7HGCJOLtSpQUctljIFOuwAfpv6NUoZwYipyl2y9KpcRjjzBJnNIVtQqJSZDGhOr03Mn+Y
CX2N8+mw70A6C2vRN5RMyqiB5fM2x9wzmnmaF6r2bjB80+0N1yRLV4vI70fs6uQUNL8mBdWIMEcY
VXmUTERaaswCZz5St/AUhv1ubwQpjV2LHRPMEV2lPAzaZxBrZCttvNJE3kzP0zIWpqHQ5Q2mUKnm
PFd6SgxNuJ2iE2kdz+EY0tQ0YDxB3qlaALHCge0PxjhGBYIGEObO/kJ1drDS6JLHwrpOOOmEasmN
AckxBMyI6FIa7GmjItj2COm1c3zWPhn5dZICSRCWCgmUJJrmOFCq4lsgg108w5zR8Rfu0zjWzilJ
klIiFytJXDfx6mRITHT5XK/KXVFLp+M/AOrTwWiMp4575nUNY56wqtjw2kMAe7LEwVmiuOEZpkWB
qJ0rEYL1rHB7OToKg/Fp2Ol2UMrlujAYficKZ+1bzd3938rz2Xjww2D+f3Iqi3+eV4oABRJA/Z/O
oH/cOwm3l5HfbQR8N/owCofvK8HR5fFxMHxSh8bc8y9E9mYBgq2va5j4Vr9XmIeRvHppxdk/gbxb
26ozw7KDtLGH0BlcfFiH65xmMiGvEKtAU+q4stJAxshg7sutbUJStkJfjBvAgMP6dK7EYIFR4LeM
F3YmD3UeTmIN286nktkUHK/gA7pczIzmCddcMm6euMnC7Q6lxKWDGzOGS3LkiMZM88htOMlRZmwZ
RTh5jVqV0NwPhuAVinnLx2okHujJZv2BvMt2NjNcNWTT6c96QxSgGAlfMZp5GOHCbNU1mT+kcrdC
JXy0408b9duq11ZEMrgYYw4jP+YWow1xOV8Zv3lII6VtqGTI3ceSv3s4q5kjkt2V8ejD+dHgrPdX
MAwv2uNTfxYNbqhq47WaVUzV/dJc12qd8y58rFdnZlLfqROGf5xNFDz2fR+K2ffh4qPQ9x8vuJ10
VhvhHtE7lcqF+wCoutRqIsxccR2K7gA3ZAxkd13vx7V7NTsP3uMi2/qz/qn2H1BLAwQUAAAACAAA
ACEAb87EM7wHAABmEwAAJgAAAEFOVC0yMDI2LUtCRjY2SzY4L3JlcHJvZHVjZXIvaGFybmVzcy5j
zVj9b+M2Ev09f8Vci24lR7Ycx3WDbB0g2eS6QbLJInFu724buLRE2Wok0aCofPTQ/71vKMmWnA8c
cHfACdhkRZFDzsx7b4bxO1vUoZssNrQQOpN5To7QwUKap6WkDy5FStPhxaQ76A9G3bOjv45GZ6O9
HhbxumMd38uczELS1cnhuUdFlqowjmIZUrHMjZYipZAn6dwv8pk/F+FcGl9nYZz3gn37e6rT6SLU
jssWHTX7TQaGZkWcGIq0Sq31ZZxlsHnTPVLKEOxKj3Ip6VgFd1JHcSJdeojNggQFWkRGhmzs6uL4
9Hr6+fDD2clk+un6Z1pIEUrtkXwUgUmeSJRnv7k+gk2R5UulDSXiSWpEIwv5q8pltYwtwrOEh5Vd
FxVZYGKVUZyRfpwGKl0m0kjHJecFpyWWaDi988PgR7eO4ARmQpmbOBPW0qyIIuz+K8zliTK/UpzD
p50fdkfd2ZORNE/UTCS8YW+W5whC/DvigrOysdwojbeTvx9+mJz/g5L4TlImzRTGlgKBMvnX/i05
n88m16f/PJkenp/+fEFja93DLrwhLOdxKNm90iKOFVgjyzszxem+3vLmGPDxrxd49hxuj04NH/Xi
ckL5QhfZHccoFTjA4bXIEDcta5e/wGNlZ2oZc8RSmRlqQ+E9xdZeEmd38GiFAwAqKVOV2HixvQLg
7bFVlSGlgcqAuwIQ4vnCGHZcdzFstEoSGCuzaT8ju4YeVJGEQFMW1iesDJRHKiM3TfP51HLipdSW
eF64HMwdeqTpNJG7A7wNh3S0zyaJPoFbYi4nsOHVL+cym5uFR8fCiMsoyqUp/1+PX14eNT6Vdqqx
espFkVYjJ2UkAYrPUn+2pz7NIlXbbQ1Wq0uLfws+AkAJjnUlc6nvpQ1E41CciUAVmWmmovHZsgJY
VBtZJGZEYWRe7qMwGzFpLNymPSInj+dM7jgzlhb+1rdxFiQFUPhTbsJY9RYHrSEdZ/PNsRCreWzr
21BGccZ69OlycjLdVID+Y798dor1VDvp4/HV9PzkglYPcrd+/I6lmoqct8Dh2tNXZts0Wz3MtqZZ
0AjoTFOV9Rb7dhME6gXawvIWpl8xA1bamj+lM5V4LZ68ik/FNuSjkZoVa4Ny9yoOqQOCe/ZbYgHi
vuc9LRieaZRHkYDiRkXCVH923v03ZKtX1hxmYTfKBfgLr8ciDDXXH1HPDoTWMcoLNO13hdJkESbo
QcdG+nA/pKUAf2Nj8WXjypvlDFctWctZGtcGu+XBuwrhiRL1QN2uRXIuUklBIrC3ithUoLQultZX
sxCGI7JWnxkqUKLKOgKh4zUvpQtBVLWKivA3EbDItXWU9TZn7cZ4PF/MVMHIthGqTpyXfKhUGJuV
TAlQqqmqEF9bMLu1CaMvHCL4ncTGJLILaYshwgUkyUG4w5l6JCP0vGT2496oOxrS+QlUfL2ZxQPI
a5XMaW/dWaLSw8HdwdTQvbv1ry3G8pLdHtM9vQPLoug9BnZ4wLmngwPac+vxavJg/W1n5DYW7a4/
DIbrVX9Yz87F07rGv1bgoStL8cRJKtNQheqZe9xkhBb9K2+YycB+w78QcjVVlYi2R5NaRV98mEbV
MXhmHaZUpjDlVGfyqO/VylINuW4Vojr41Ti84skvC9sba4Ze7dUbk/a8pqOvT9wZeE3fq4lIjJap
iDPGb5UDoA29JGqT36o8fl1t/LrYuNxlPFGfs8PGuON0OHgxcNBHJ0A/NeNI795tKPa2ncJL3I1I
YvH2trvKT02ZZ8sZcd8ffm9BxjuzK1YR66RZuZQG7LJxAU9N5HwzHj9vjTdLYNFsrcfjX7Jv6uBW
RqpD7dN3YUsrHVh/Jiteu6q4v2Qw2ALgS2Fwq3OzlPPToaOTCy5KHy4vJleX56zVDzJJugh9WtPK
ppnKrXv1OmpW7zFxJese1IUdb1zQbdczrkGNKKAdhlDn0kplfjCuoNO2WXYkWDfosxcLFnzjenRz
dVQVo9LwNk8Y02hYLwefUii6Y0sXfmwPAfhB392HjC+5fGB+WRbYxUZ/2yhPVh1qg5MFRPHTzfXE
9qjoNpZlD4tqgVQutaqvPKs6MpP8E0UcH+r+qLb2Ugfa7N8y1bjm1DhBSZNJVJ/Ib+Gl+x88z9H3
tYLAbRMA+40sj5FVh/M2Hg7dZnc6HkCMkJnxaPjc7H/nkGt99juVhHX8EdLrdxpi1fH5+lINlVDp
+Hw4v1PJBr9WJrXFbYujKyUeDV8NTnMB2yg0F8PvQgZFplZI8LjdkI9L3GBlWHKTZz/n3+FkAune
J0AxQzkC3SMtUqgnQ9is7yYJA1igMzBtkvQf99DDvkHLNSvBmZp+FrQNCtK8EDp8jYjlHuTsDn4c
oXrDU3vBCuWsmDtuN1HzOWKAHimN81SYgMEsEQh0SAV6u/BNgpbGXVYedCVn8RGz9ckG0mdv0QK/
QVHLx7TITdXnwcpmb6eyWu5RkOzl83/PpTKrt1zB5i2aj9ux9F7n1/8toUoPXiZVFCVFvsDNKETq
/k2i2aahpsp+mVEAXaMjbkh0hR17+akajUsGITrxYMF3xqhcGaKbY7XmvzOUbb2oL/YzboRrYcWV
JSmAhk0grFL3KtG/nE4+Xt5MVn/O4E4HGxVZ7cNfGmyvAoDFaGDQVPwJUEsDBBQAAAAIAAAAIQC/
ng+b3gQAAPcMAAAnAAAAQU5ULTIwMjYtS0JGNjZLNjgvcmVwcm9kdWNlcl9vdXRwdXQudHh0rVfb
bts4EH3XVwywD7GRyKIupiQDWsBt026QNCkcF9jdIDAoirS1lUWDlFunD/32HcqX2Gl3kdQVlNjh
DGfO3A6ZLMtgUda1KICr+bxsIMsyJ0opz2ncxw+ZhIzwuM9SzqUfJpzKPCI05XFIpON8zJd1swRe
sXoKn4U2paohID2/l0Dn9DQgQZ8kJCIpCcL0NIklCYIYbRPf9b+J1cL/tlUJfBL2g54fpl3HQVTD
67GLMupevnpL6SVNQNdFaSZ6PpkVutOFZY1oZ0zXwhhE7ejVxFSqGYDfD6mbPzQCppXKWQUdNFeL
ZoIaC8Y/icbckfsz+HA5vr34+3wyvLp4d41O3SMe5+71zfV4dHN1D19EVblS6bkoBvCGNexGSiOa
LKTQUfg1i6LuWSu4EvW0mWUBOYNK1BmNfhWE/UyBFs1S2wJHEbgu1AoUFkpW6ssZMANYBMEbURwb
/3A8Hr6+vAeMfIrO9uIjq4QQAp0wiGmyCf2HOfkVSciOfdCCT7LsfDS6GQ1gWBQa++uWYbOVX4Ue
bHrKzZdSCu1uUwnY9mytC2RFo1hwToIkoARYAwu+XcxZLBkmI1/gSiwlj6mQftEnYA5WcCSc0fnw
DSgJBh1Dmzxr64n1ZqYFK2BMHMDnN7LvKJUSyhrmYj5HnJAvy6pwq+rz3GuUqozXTq1nGjYVgZuX
tfE0TnM5F49f1stIDYuywnB141Vl7jHDaq/X88w2LRNLHqr+bmFS1o3QXCwapc0EgeDfGi2W3PTK
mg/SZBCugfuPwPM8lYkFftDGntHc02KhvEKXlmm8pcm9KSumovFazR4f+EFCBsHaYrBvMclZmwqG
v7yF4t6GOHBPmg58f70ltCWgecSFTyKfpwCdNt5VQic0cquyXq7cab20i7xnVI+eklXAULMLnVc2
vRc48yENwyBnjBYp/ghGJE8YMmYkbWgkKFgQR74oumun0b7TIGlxTibWwwRLo5tJC/pZQHD3EUD6
u4SlhQyDqAXSQkDvS6O9SnFWedgR2+xZpxw1953mRR6nIe9bv2lQxAF+2n6llBVSJjTnaUpShk6d
J61cGrAekIsABwT52wCT2D5bGv/MdMnySsDJhupPoBCytNSGSE+elDXyT6Dz6CHmlHR302SPCOf2
4/v3w9FfLxjyF/Tg0/51bmesQBObuLRa1gUOr53K6fRhyx0DrMQeZomWANniJe+BBUu8x1o4GoN/
NAb/ZzBkv+/31zMx3Mn0XqbQvocYbFVhK3rme2ghJEdbeC6G/8xk9H95eJ6Fn6nFXvPjKT8V2Psd
VQswe+s4VzgCom4M4EG3WFQlcoG9TrYj07WjsRlUSwIDeHxaiB+Qp0pWVbtZWmsRPFjwJEBmR55F
hqNAYkD1PwRbIBTZoN/iK2LZGpQMpW+1QFaZWR0tpghiJy1QetvgLfJHm6W/k87L4jvLwU6qy+ns
yWYZ7qRr1lvf27aW+zvp0oiNhuFq0e6WCUrfrVnyiVMrTR+lpb00K11YkttIqU2eKo2yRJo/WPs7
IcgYpa9V3eAZhB63TLhFxW1RtGYP+N+D+lQeVAWYlV7ggc9A5f/gJfMAW57bvci50N4Ralbtb5YC
pVc2w1hSPBQOw+K2RqM2hz8Q83xzhxu+uhmNL67fOed/XowzP4ycYa60vev+C1BLAQIUAxQAAAAI
AAAAIQDJmEqHQQUAAOcKAAAnAAAAAAAAAAAAAACkAQAAAABBTlQtMjAyNi1LQkY2Nks2OC9yZXBy
b2R1Y2VyL0RvY2tlcmZpbGVQSwECFAMUAAAACAAAACEAb87EM7wHAABmEwAAJgAAAAAAAAAAAAAA
pAGGBQAAQU5ULTIwMjYtS0JGNjZLNjgvcmVwcm9kdWNlci9oYXJuZXNzLmNQSwECFAMUAAAACAAA
ACEAv54Pm94EAAD3DAAAJwAAAAAAAAAAAAAApAGGDQAAQU5ULTIwMjYtS0JGNjZLNjgvcmVwcm9k
dWNlcl9vdXRwdXQudHh0UEsFBgAAAAADAAMA/gAAAKkSAAAAAA==

--_004_LNXP123MB207580762F27B38A4623DCB5B95E2LNXP123MB2075GBRP_--
