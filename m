Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BB5606A32C
	for <u-boot@archiver.kernel.org>; Wed,  2 Dec 2026 09:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bwRMoqSU;
	dkim=pass (2048-bit key, unprotected) header.d=softathome1.onmicrosoft.com header.i=@softathome1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-softathome1-onmicrosoft-com header.b=hhVrOS9f
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5868680F42;
	Wed,  2 Dec 2026 09:07:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RzPZsDSpyqTR; Wed,  2 Dec 2026 09:07:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5095680F32
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796202426;
	b=nmGunqbrjH+cpk2yRfa86qWHk294ruX9tiCck4PG300OFjemiqDvkMkoug48KkgfbTQs
	 PSxmHfdVwNCJjA/z9r7OTHJ5V221sIgm18/nWGTuHHoIqS0pjo1HROCNi6Q/fvCn4lmBa
	 tyIumF7nC1Tl23Nkjq07cDUvlA6x/8zXRzzJiQkXsEJNj97P+CI8TagYvpFVc7/TRt2N1
	 4BVu9CCPTvx9TX2EGH2LHnCHTlshi7DGTzoua39xUAirMpLIlTvMlrnqsiFzcB3smTksP
	 yp2U36NqNXIA7V22BbaSwd5cLmsaLsqVPqPTaQJ814NcYTJsf4ckyHBHMNTUhsWouYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796202426;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=heVfIBuKrv5o/YIJ7bfHB3NKuTr4UwisEAfguxkzBY8=;
	b=VtKtHf/o71WWrtAHMelUTcw53pIe09zgdonv9/Gvlx6cvt90R7ysrAf2FffpYq4JSrpr
	 z+V+jzY8lPDodgXHMt4sjDzwo3nAdDKRpocWLPrJR8NiUHfiJAHnpHmfbd2Qh0++3aZCT
	 YQB4J3q0E9D5W4krNz75eqmjsmmA/NXHNvxJW6cf6uHEjCZFot/mj+XB4A1oVgwJ86wLa
	 pmd+F0MxT2mvryJHy/HZ5PuRYAXGgkMKNvttHdj380gAbYLMtlTOWSL8XkCGi1ThbMMhK
	 zIZc+p/c5PtFhcL5ecE1PT6nNrf/UWejnK2FK4aOFe4YITT1JZHVSnkvA8hQ5B8WbOA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796202426;
	bh=heVfIBuKrv5o/YIJ7bfHB3NKuTr4UwisEAfguxkzBY8=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bwRMoqSUuUpqlkzfmxZc0CaYyDKt8yGHrLysrckuylPJN4KdxtaGjXS6LWZVlySXi
	 ymVc31TesXpk8TsIT65oadznL/H+YFnR/JdXsiMJXOpgmSZUFcs/gu5K1OHENWLOiJ
	 l6+ZmS/4jlqDqg1U1URf1RhLPZOqjsOOOQcIu7rxmORGSe/wXPORg3/i73/rov+ZgO
	 2wJq3ISucHQTRX0WFKh2CAG5/rwFWorRyhCaBmao3bP6HEpdCWpbKOHaD6VROmfD+z
	 YYG7XAWNkXEh1EWdT5GG6L3mbUdR/5CK6mlNjlY70Xs37lzY6BvAkaLtTDTLNEpCpT
	 wtRD5ONv/Uafw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5095680F32;
	Wed,  2 Dec 2026 09:07:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 28B86765
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 09:07:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0E7EC4061A
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 09:07:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0-lkzqy11BD0 for <u-boot@lists.u-boot-project.org>;
 Wed,  2 Dec 2026 09:07:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A806D4051A
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::4"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::4;
 helo=pr0p264cu014.outbound.protection.outlook.com;
 envelope-from=yan.wang@softathome.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=none (p=none dis=none)
 header.from=softathome.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=softathome1.onmicrosoft.com
 header.i=@softathome1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-softathome1-onmicrosoft-com header.b=hhVrOS9f
Received: from PR0P264CU014.outbound.protection.outlook.com
 (mail-francecentralazlp170120004.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A806D4051A
 for <u-boot@lists.u-boot-project.org>; Wed,  2 Dec 2026 09:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=softathome1.onmicrosoft.com; s=selector1-softathome1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=heVfIBuKrv5o/YIJ7bfHB3NKuTr4UwisEAfguxkzBY8=;
 b=hhVrOS9fbtMoZm6C65rnT/DGuD0K6MnYhbnIfr+ZvkjZ9a/lPThq6JSb/c7YwLa2/lLTM1Xn6V2H1v4ySHZU98/mAgzbQO0p0PXpXSqeFOMeyRPM6oaJniHUOKHQC6r16nOxKwh6tUB8l2xMgB+T0asuWOvrI1fog6K/x04H0pTd0PFaBh+wh2LDdqd+/iJoeMaBC4nFTWdP0qFdAjZXl1RIsT++sHOtDz23qiYMlcd85Voicx8HJmami0Ag7Wp4O7yMDVKRKGjwQAqSTbWuREI3sw1DWDRY0MSgyGma+yRD4rtzHJ4pbu2BGwb+VHaS6tTUXdPUMUlGkdca1kFpDw==
Received: from MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:ad::15)
 by MR1P264MB3218.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:3b::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:06:57 +0000
Received: from MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM
 ([fe80::e5af:87f2:7fef:7fdf]) by MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM
 ([fe80::e5af:87f2:7fef:7fdf%4]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 09:06:57 +0000
From: Yan WANG <yan.wang@softathome.com>
To: David Lechner <dlechner@baylibre.com>
CC: "sjg@chromium.org" <sjg@chromium.org>, "alpernebiyasak@gmail.com"
 <alpernebiyasak@gmail.com>, "trini@konsulko.com" <trini@konsulko.com>,
 "alchark@flipper.net" <alchark@flipper.net>, "Paul HENRYS (EXT)"
 <paul.henrys_ext@softathome.com>, Philippe REYNES
 <philippe.reynes@softathome.com>, "marex@nabladev.com" <marex@nabladev.com>,
 "raymondmaoca@gmail.com" <raymondmaoca@gmail.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Subject: RE: [PATCH v3 0/4 RESEND] binman: Add HSM signing support to pre-load
 entry type
Thread-Topic: [PATCH v3 0/4 RESEND] binman: Add HSM signing support to
 pre-load entry type
Thread-Index: AQHddnmJ3BI2StffEkWpX521j0xYYrdI1P2AgAAPkmKAABk8AIAAjcFE
Date: Wed, 2 Dec 2026 09:06:57 +0000
Message-ID: <MR0P264MB7389A21213D0E1068E748662E64C2@MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM>
References: <20261117095322.16813-1-yan.wang@softathome.com>
 <179616311327.3054856.12663532537975317174.b4-reply@b4>
 <MR0P264MB73893D74737596437291AECEE64D2@MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM>
 <354205ec-8dd8-4aab-b6cb-cc80adeff468@baylibre.com>
In-Reply-To: <354205ec-8dd8-4aab-b6cb-cc80adeff468@baylibre.com>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_1925f328-931c-4d86-9b48-4db24b002721_Enabled=True;
 MSIP_Label_1925f328-931c-4d86-9b48-4db24b002721_SiteId=aa10e044-e405-4c10-8353-36b4d0cce511;
 MSIP_Label_1925f328-931c-4d86-9b48-4db24b002721_SetDate=2026-12-02T09:06:46.968Z;
 MSIP_Label_1925f328-931c-4d86-9b48-4db24b002721_Name=All Employees
 (unrestricted); MSIP_Label_1925f328-931c-4d86-9b48-4db24b002721_ContentBits=1;
 MSIP_Label_1925f328-931c-4d86-9b48-4db24b002721_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=softathome.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MR0P264MB7389:EE_|MR1P264MB3218:EE_
x-ms-office365-filtering-correlation-id: 0a6c98db-69d6-4748-965e-08df50539e26
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10070799003|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021135927099003|261022075727099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261022115727099003|261022113327099003|38070700021;
x-microsoft-antispam-message-info: OLrkYfTAm7mK548TLnzdx1V1KsMaBTYznpe+nbQtit3f8tqRn8sCVkEflKMZHZLIhpCKz2MWkOfuMCo77Z2qx/wp/KHDNPaDmrCTK8FgDXBcedM1lP/4bm6zfcbGL/zi4M/d/JaPOtyVuv7laOOuE1FQyQpk7SZ5z7ENTq14vbVeT5Ip3oPNxpFEbg4MET64krsAg2P00A1w/fhXbFsF52+21AHhw4bbKJFmJn3ueD26sSlzpJ9ha5zn/BUdoPc49bIKPLi50+NeIoG9nOfpb425Wud4AfvX8YSspEFRAOlgwDCiAWJJbUy3fgOJzyNxRQVuXh6HCGPgf1Jeqo4IwpyU5uuGV6ItxDeXNb3rwbytX0OV4qI6vPyFsmd5VX0x4SfdhhR4Kgo9+6Q1ABUwFDlqZjM/QDJPUuGO55SvhPzpVfX97BKy1F8vTzzdOlp66glxKNGB5AP69GqH68NQB+6E7WGzkxcMfOPWbKRlGvoeEV4KK6enUootejqUfFQd/XjBbXgyH7+WgWuiaz+DcdnP4AZW8CmnGEYHF9Og1ZLuQG1XFj15v0vSwpJfVEpQtYwR78D5+QdbfCYsIFFABMn4HXL2++F776cH0ij5IvfAHyF6D7/1bExKi/9KEjTl7f6/IbuzHm/Ai72sO6gGVtsXluaBQ39ga+RXbvZbLglCJO02jgaLOLTNjh9YN5rX6oIv3PV5rPmO/MyW+BqB4fOzOtAwgCUNH95rh3TIltQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10070799003)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021135927099003)(261022075727099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022115727099003)(261022113327099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?Windows-1252?Q?dtLiA7itigP8ZRldrHXgq6llLWWZWe5Fu9X5Rsa9kL/rJoGGceCqJIMR?=
 =?Windows-1252?Q?zRftyxSA4ypEnfE7JsM70ZwWh1HcoHaxmY7kCsTLwc2aoR57WvHgo0AK?=
 =?Windows-1252?Q?rmEeZmpTj1kfd7Dz9yfEEFbtGVh+L13oTJrIVhMUyO4gSeyLgGzPKmdn?=
 =?Windows-1252?Q?A3hp26qrWJzHpmcLBcWUEOdOKm8V9u23HGZ5WbOeWpTMGJhb8E/VJqj0?=
 =?Windows-1252?Q?E6P1OR1LeNiBVwCdERg4q9FDtZSsYqOGXc5OZF73u6x0oTz+BeLlBmyD?=
 =?Windows-1252?Q?SP4eBdQSNK7EaNRK8OH8Dhs8IGcsaOHlkPXwQ0c4My0b6SWppkRiYHvZ?=
 =?Windows-1252?Q?ZjGf2BuVhnxcNoTTXvitmlaxO6ycHWGDb4PAHxXyHRiCzl+0nK4yx8X4?=
 =?Windows-1252?Q?LXKqlA0kDg+TZ0J+li/SQFAOC+4kMiHJSkMcDMYHd5PkLpuiQKR456Jv?=
 =?Windows-1252?Q?BMZchHTRsCk+/Y1WwluKHHhYiXcamP4z5lZRVLDBNmi9Q7VQBH/wMZjI?=
 =?Windows-1252?Q?YVUpgC+9IFJ6M2HvKDBhdjgUiHJ6IdbeAV+JhxO9q1YZnnQNg1IWOBys?=
 =?Windows-1252?Q?8DYJJWQLjBruMHkGknbS4xbPk9yQSuEtdvau3wOnbCRGng3iGByAc8PV?=
 =?Windows-1252?Q?4U4J6aufAVzv78txcuHQKOKpionmjOHF96peSlEsK97L4rlvZVT51T4S?=
 =?Windows-1252?Q?bAbzv5v9cRMNv/hwQYJ+4QhsPnuLURFQXeQ+YGJP9JB6cT9uHE4IkFHy?=
 =?Windows-1252?Q?Jo0Ovu6JsGTKJwIuFmMNr5nynWprkREdye4IFxW/m/skdJZOuDhLgvnq?=
 =?Windows-1252?Q?VSY8qqU6v3A5sZClXjXT6e4vaHAfjnAtStQ4Z+ag8nmZXVt2nAvL4WcD?=
 =?Windows-1252?Q?HG23oRAdAcwgslUl+f8z1xcKBlvEOHR1LGBFEdiGTG2iy7fU6Z4uAa9m?=
 =?Windows-1252?Q?8WTx3ZHOuBhkZ65vwSDO//bE/aITePHwi6cCjcjrfkFUqZfFV2DlfCJV?=
 =?Windows-1252?Q?NKBoKUj65nKQ8EYsJPMSfNAK1aKwxODdtRLMmWQu9DnhY+CmZ2OH2NBT?=
 =?Windows-1252?Q?72+21LOMaQ9TCkT1Mfo1v2TW1iurw6k4j3l3HzAFKvaEZRlGgxZdSUoU?=
 =?Windows-1252?Q?klIfP7k9TPZZF6Pk/vjcM8cG7GNMCQus0FaDApyZ8+6yUmF3mCqVSgK+?=
 =?Windows-1252?Q?8M56BqRZtJ/fp/B2dl+8cXu/qzPfHIY7YRklLeubuIy5umC1jKb6RykQ?=
 =?Windows-1252?Q?jBvM4Zbt6kJ/NEr+sV5IAwPystP4lRWuzkio2KbFZB0OFz8gCLUhVmzc?=
 =?Windows-1252?Q?grbwkZQqj/fTxQ9k2rJL7KjWKD3shdEsvktK/P1Sk50VMoB6yDK3E7fy?=
 =?Windows-1252?Q?+k9m/snSJF8QboziMqBJNo27ABDsI+oUtOI+6W9hEW8tgnRO5n5GORuz?=
 =?Windows-1252?Q?TnJDh6uat2stCY2MeZdwm/Ua6qHUT3ro0KCBwvc+YsWtK/RB9ATHqnCa?=
 =?Windows-1252?Q?5YmelLJC8A2+oBqdptwPtLtguigjZAe4E597rThLpwZHonY8iSrTFCW7?=
 =?Windows-1252?Q?Eaul27io+y2LaQoRpwvruMHijvzfCOtNamlS8lw6NgMrLkjEZYwVuFiS?=
 =?Windows-1252?Q?ZeAqcYLkWY0Qh4ZZn305Ag+2OkS72qRAyjgEWQifDpBzE7Km805BGeAy?=
 =?Windows-1252?Q?UJsQHu0P2PkeNj1tsfkS2I41+lyDpIMPws/ART4LAm2q7GXUBMngYsW3?=
 =?Windows-1252?Q?WR6nGs5BL3wOXtkoq3xAZMNEHnBMZ2eney5rOBBqKH4aGT7IAek3n4qW?=
 =?Windows-1252?Q?mDPXp04JtkkELlQcdK1QqpS4DZ8IWuhC+kmdOTw3jnjyodKFGsJrpXa9?=
 =?Windows-1252?Q?Blm+PaQSbK/hv8i3rbS7kQuLiFLJrWt8TvbroCSiUu+X1IR7d7hvKxvT?=
 =?Windows-1252?Q?QKNPakwk?=
x-ms-exchange-antispam-messagedata-1: 49H9MV5osX/v+Q==
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: softathome.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a6c98db-69d6-4748-965e-08df50539e26
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 09:06:57.4682 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: aa10e044-e405-4c10-8353-36b4d0cce511
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9v62AUJYMpo+HMaMy/glhzL5SmT123E7t7sZfOe3Fe8rGUkP2HAPyt9VZ/2qq97EWIjgEIgKXrwS7kUL7TWpug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MR1P264MB3218
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-0.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,LOTS_OF_MONEY,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1




________________________________________
De : David Lechner <dlechner@baylibre.com>
Envoy=E9 : mercredi 2 d=E9cembre 2026 01:37
=C0 : Yan WANG
Cc : sjg@chromium.org; alpernebiyasak@gmail.com; trini@konsulko.com; alchar=
k@flipper.net; Paul HENRYS (EXT); Philippe REYNES; marex@nabladev.com; raym=
ondmaoca@gmail.com; u-boot@lists.u-boot-project.org
Objet : Re: [PATCH v3 0/4 RESEND] binman: Add HSM signing support to pre-lo=
ad entry type


This Mail comes from Outside of SoftAtHome: Do not answer, click links or o=
pen attachments unless you recognize the sender and know the content is saf=
e.

> On 2026-11-17 10:53 +0100, yan wang wrote:
>> The pre-load entry type currently only supports signing with a key
>> file on disk. This series lets it sign through a Hardware Security
>> Module (HSM) using PKCS#11, so that the private key never has to
>> leave the token.
>
> I just noticed that we have another series that is adding signing support=
 via an
> OpenSSL engine [1]. There is an engine for PKCS#11. Could we use that ins=
tead of
> adding PKCS#11 signing through pkcs11-tool?
>
On 12/1/26 5:33 PM, Yan WANG wrote:
> Thanks for the pointer.

Please use text-only email to reply so it shows up on the mailing lists.
You can use git send-email or b4 if your regular email client can't do it.

Also, please don't top-post. Rather reply inline so there is context. And
trim anything that is no longer relevant.

>
> Both series solve the same problem. After reviewing Lorenz's v2 carefully=
,
> I think they complement rather than replace each other, but the choice
> matters for long-term maintenance.

This sounds like an LLM talking...

>
> The engine series is elegant: it reuses the existing openssl bintool and
> keeps the DTS interface minimal. For a straightforward RSA + PKCS#11 use
> case it works well.
>
> However it has three issues I'd flag:
>
>  1.
>     openssl dgst -engine is deprecated since OpenSSL 3.0. The test alread=
y
>     skips when libengine-pkcs11-openssl is not installed, which is a lega=
cy
>     package. The forward-compatible path in OpenSSL 3.x is the provider A=
PI,
>     which works differently. Building new features on the engine path mea=
ns
>     a future migration.

It can take a long time for people/build servers to migrate to the OpenSSL
3.0 before they can use the new providers, so we need to support engines fo=
r
a while longer. We already have fit,engine in U-Boot that uses this, so I
don't see this as a blocker.

>  2.
>     ECDSA is not covered. Our use case requires ecdsa256/384 support; the
>     engine series only checks RSAS[] for signature size.

Could you add support for that in a new patch once the other series is
accepted?

>  3.
>     PIN security: the pkcs11 engine retrieves the PIN from PKCS11_PIN or
>     from a pin-value=3D attribute embedded in the URI. Both are visible i=
n
>     the process environment or the key-name DT property. Our series passe=
s
>     the PIN exclusively via a dedicated environment variable
>     (BINMAN_PKCS11_PIN) to pkcs11-tool --pin env:VAR, so it never appears
>     on the command line or in the DTS.

fit,engine already has MKIMAGE_SIGN_PIN, so we should be able to make an
environment variable work for pkcs11 too.

>
>
> If the community prefers the OpenSSL path, I'd suggest targeting the
> provider API instead of the engine API =97 that would be a solid,
> future-proof foundation.
>
> What is the maintainer's preference?
>
>

If you want to build the features you need on providers rather than engines=
,
that is fine with me. I would still want to just stick with OpenSSL though
in any case rather than trying to support two tools that can do the same
thing.

Thanks for the guidance. I'll drop the pkcs11-tool series.
I can add ECDSA support once the openssl series is accepted.

-- This message and any attachments herein are, unless otherwise stated, co=
nfidential, intended solely for the addressees and are SoftAtHome=92s owner=
ship. Any unauthorized use, reproduction or dissemination is prohibited unl=
ess formaly agreed beforehand by the sender. If you are not the intended ad=
dressee of this message, please immediately delete it and all its attachmen=
ts from your computer system and notify the sender. SoftAtHome reserves the=
 right to monitor all email communications through its networks. Any views =
or opinions presented are solely those of its author and do not necessarily=
 represent those of SoftAtHome. The internet cannot guarantee the integrity=
 of this message. SoftAtHome not shall be liable for the message if altered=
, changed or falsified. While we take all reasonable precautions to ensure =
that viruses are not transmitted via emails, we recommend that you take you=
r own measures to prevent viruses from entering your computer system. SoftA=
tHome is a French Soci=E9t=E9 Anonyme with a Board of Directors, having a c=
apital of 6 450 699 Euros having its registered office located at 9-11 rue =
du d=E9barcad=E8re =96 92700 =96 Colombes =96 France =96 Tel + 33 (0)1 57 6=
6 88 88 =96 Fax + 33 (0)1 57 66 88 89 - RCS Nanterre B 500 440 813 =96 Intr=
a-Community VAT: FR 04500440813 -- Ce message et toutes les pi=E8ces jointe=
s qui y sont incluses sont, sauf indication contraire, confidentiels, desti=
n=E9s uniquement aux destinataires et sont la propri=E9t=E9 de SoftAtHome. =
Toute utilisation non autoris=E9e, reproduction ou diffusion est interdite,=
 sauf accord formel pr=E9alable de l'exp=E9diteur. Si vous n'=EAtes pas le =
destinataire pr=E9vu de ce message, veuillez le supprimer imm=E9diatement a=
insi que toutes ses pi=E8ces jointes de votre syst=E8me informatique et en =
informer l'exp=E9diteur. SoftAtHome se r=E9serve le droit de surveiller tou=
tes les communications par e-mail via ses r=E9seaux. Les opinions exprim=E9=
es dans ce message sont celles de leur auteur et ne repr=E9sentent pas n=E9=
cessairement celles de SoftAtHome. L=92Internet ne permettant pas d=92assur=
er l=92int=E9grit=E9 de ce message, SoftAtHome d=E9cline toute responsabili=
t=E9 =E0 ce titre, dans l=92hypoth=E8se o=F9 il aurait =E9t=E9 alt=E9r=E9, =
d=E9form=E9 ou falsifi=E9. Par ailleurs et malgr=E9 toutes les pr=E9caution=
s prises pour =E9viter la pr=E9sence de virus dans nos envois, nous vous re=
commandons de prendre, de votre c=F4t=E9, les mesures permettant d'assurer =
la non-introduction de virus dans votre syst=E8me informatique. SoftAtHome =
est une Soci=E9t=E9 Anonyme fran=E7aise =E0 Conseil d=92Administration ayan=
t un capital de 6 450 699 euros, dont le si=E8ge social est situ=E9 au 9-11=
 rue du d=E9barcad=E8re - 92700 - Colombes - France - Tel + 33 (0)1 57 66 8=
8 88 - Fax + 33 (0)1 57 66 88 89 RCS Nanterre B 500 440 813 - TVA intracomm=
unautaire : FR 04500440813
