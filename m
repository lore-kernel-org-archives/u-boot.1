Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9504E606A32D
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 04:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MYJz7xRv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5A729606F1;
	Sat, 19 Dec 2026 04:59:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6w3_g4-M-ljL; Sat, 19 Dec 2026 04:59:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 37854606C1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797656392;
	b=Be9DJZ/xLiCDHC6jOStTv9J85/WFdbVTmVrLDmrkMUdQ/aW/1gQQJwTa9/39co2Ajakc
	 tocj2GPd2uOr7g77w0wrvaUSBGlsv6AFlWupxYynYEImZGaqSFhnNrEErnS+VABwSOiss
	 XAs3PXHyv7q5dkm7xva4kAm2Iy31DvXicISwXU5gyR+Xd+Sg8FDibmaMuvw+rCsmwStTS
	 +FDDQQMY8G0RibQtiu/ni3VDJuc+18G02lSqRceW8jmebzOrzx6tsJjRPo74u8poe1LoX
	 BdJoRwZPlPVLqJgiPS0M1K3axjIRKWfHqd1kFJa99yTaQdoc8K38Pk5+DCKJUZTNSHw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797656392;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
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
	bh=1+DFQyKwC6c1oBitzBAoeUHD4nGbwYcMkH08oiFDYjw=;
	b=QQbSwwgbIMchROUqeEmKTIUgGYcTQAqoFnPNI7xgghKYKh1YLW2KmAzo40m7aGQvkXHn
	 GliZfzNq0ZbkmldI6sNTWmFci4vC/Hm5m6Ds9ezXvhuig4lQNitGiExFzP1NsJDqFBnIE
	 vINWraJzJbCdJ8E4NzQOsgVYwTQuJfbeazLdEf2rP/iZxDUuadOb9RL7xQ0ErnG+HJysf
	 eQ2Ljlq0O5X6s6WzfbrAxNN3U/jq5dN/u+qXV9bTgkGWEn3g0WJqCpGmJF7AfqiCquEW4
	 iwM/kdujFQJ1pm6qqDAerAfq5XmRsWQf7hS0FshFdnbrsxyKydIy1DiWQhC+5BPFVvA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797656392;
	bh=1+DFQyKwC6c1oBitzBAoeUHD4nGbwYcMkH08oiFDYjw=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MYJz7xRvHmFYkmUYcxTgw5Bh4eNV+OtKuTfpXR47RzdZ/JVJv0It8v9USCsGNssB7
	 0bkLF1T9ECrukdk7DHHrB7DWGd95tGVvcEr+vKWEFwCpfV64l/XhHiARuW7LotgDZ4
	 fkYqUB7lJan/N6QOZj0VPp7OI8kKmMQ+FUvFjodyO0yWjS0hBf0K+wF3NRIR8g9HZf
	 Nom1WTC4toSrRzx/KVy9M0vUzsypU1DUqzlp7qeajSK0zQfpygJZm1R3SdvpAjADLV
	 Up+cpJcJ9vumoX3nIQsae3Lnq1HddULA+PFqas03y9pUp3kP6Zvpen0N0Mnx02caoh
	 yznrFyuouecoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 37854606C1;
	Sat, 19 Dec 2026 04:59:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id DC61130A
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:59:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CD52782358
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:59:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8gJmBLD5sr-2 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 04:59:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 857A082355
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2406:e500:4440:2::724"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2406:e500:4440:2::724;
 helo=chn02-bjs-obe.outbound.protection.partner.outlook.cn;
 envelope-from=joshua.yeong@starfivetech.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=starfivetech.com
Received: from CHN02-BJS-obe.outbound.protection.partner.outlook.cn
 (mail-bjschn02on20724.outbound.protection.partner.outlook.cn
 [IPv6:2406:e500:4440:2::724])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 857A082355
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 04:59:45 +0000 (UTC)
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0789.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1b::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.19; Sat, 19 Dec
 2026 04:59:34 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%5])
 with mapi id 15.21.0688.018; Sat, 19 Dec 2026 04:59:34 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: Tom Rini <trini@konsulko.com>
CC: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
Subject: RE: [PATCH] serial: ns16550: Support the DesignWare fractional baud
 divisor
Thread-Topic: [PATCH] serial: ns16550: Support the DesignWare fractional baud
 divisor
Thread-Index: AQHdh7THdmPfLF4kEEmHhTTHnbJHLLdjipoAgABQ0GA=
Date: Sat, 19 Dec 2026 04:59:34 +0000
Message-ID: <BJXPR01MB0535845091ED8FE6800F0EA3F95B2@BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn>
References: <20261209081023.3177481-1-joshua.yeong@starfivetech.com>
 <20261219000800.GA1927891@bill-the-cat>
In-Reply-To: <20261219000800.GA1927891@bill-the-cat>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BJXPR01MB0535:EE_|BJXPR01MB0789:EE_
x-ms-office365-filtering-correlation-id: 45ca816a-4589-4388-2a1d-08df5d8ce006
x-ms-exchange-senderadcheck: 1
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|4143699003|261009223027099003|6133799003|38070700021|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261022075727099003|261021121427099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: 2CQx/yEdtgMGS7zEarOIEC9JqPa9h7de96vl6qc3+oj7AQzwqoZRk1Ql4TXFkNF48ycxewyfmf+LdAjjQ3HmySGFqp6XQZRFXBu9YxhuWLE5al3mUhbLnaH/TDb9UhR4RFJd3TKj9Zwl/z1fZk2rnt4DIIqrYZ7au0qOgcXpmxHBgmiB7FFd/RRxTWo18rRfccVNVZE/JXRyxXvIHtceavxAvlybqVYirRABiPQD+wNLv1BzuCZ/oa/SOvVgdC9E5LkAeygHcg3q7lQGOWj9vmNYvRLK8CnjPdHsir/xUSYK/2GumKLatu2dg5E9WuP/FWFeMVNve+0Ulhwp8dEQP6K1TLlc91zYm82+0aaamT6uMt5MvhnKpcf/SgRP4nliEEQqjyTseMQbgz6Vbd28QT6aH9uuOOU31GgHtYNnCbqvyFk5PnIcODTD6iLiqS4cSg2HHGpEYuZEINdTXJ0aztNMLohU5ziQi8rajzdgYZWL5HrZINi2C1XJqxTf7tulOJ9B+6uCNemET+hlIQ+k7ZFo6Rbq4ypMmmH3hyeBfUYUXcSJxC7vfTRW+BaMd06U
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn; PTR:;
 CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(4143699003)(261009223027099003)(6133799003)(38070700021)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261022075727099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Yq7swqrmmXc57js9ptdQXkAn1aPQkcHm/55I4JTdmKGuShKRW1cVsiNOwBHn?=
 =?us-ascii?Q?jeCfMG5D9WSVFiHi47FRcplGHe9c747Hr0oI4dbS9gsb3z86XaaindhjcnB/?=
 =?us-ascii?Q?2COIypcCP7MF0IYoe1TI7vSjr9sh/rRyhRhfAECNDbpCPPEDFHzsg3Jh/eMv?=
 =?us-ascii?Q?vr58qjkYU960VqaXPXtbGVXMBwzVWCrGr5buW/emsvp6T3GoYQwE++BJmohx?=
 =?us-ascii?Q?JfF8CKeL011vtNf5GaxLd8+GTM4ap2d7En1KfhpwqDDUiy30EEqyV4qtbNjC?=
 =?us-ascii?Q?aZlIWd3cl2SUrKZesDHir46Z8JiADcp/Mjk8Jts4UekVfcYlRR3g+tYjCy4x?=
 =?us-ascii?Q?3dWCdvyH/VfwUS5QTomAp17KVJDlvvkKnQT/sGZ2ebKpVE4N1fQtPg6KJw6j?=
 =?us-ascii?Q?wT7DL2a4PdYudBOMp140nHmbOQNp1mnVFFrE/mOBp1Z/DizTnsYatyJ4Q0J+?=
 =?us-ascii?Q?qLCsc99MQEC6bCykglGPvKkALTc9iF4k5wMBfaBPLadL+KFZGOig1ibUAdbf?=
 =?us-ascii?Q?8vNzSEk8s8JqDslCmd3pMjtS628BZo6gUk/Q6hz+ZnQvDvQ8y7++gFqjfn0W?=
 =?us-ascii?Q?Z1A6XjlHFF+wRQkuf9gblj8eVbQ3a139XNMYj2Fyah4HyMD/uQt1X25hVTdR?=
 =?us-ascii?Q?+j1zt3Uw3MpbT/Ch+AQ5uSyi9SCLRppoUrXSHun08i/XnaAf7R9aCFi9pSRd?=
 =?us-ascii?Q?mx2ckzKmzCAzQjV0WKDJGbgEKgJpTfdWeAI1sJ4+OZlhuZCfhkk8jUcQA2+Q?=
 =?us-ascii?Q?XTlgoppcpsnmdm7Uhn3HYzagnKs4db8bLyTVVMxs4DQ9Dj9Uq0l7sqtvssc9?=
 =?us-ascii?Q?93kAxmx1w8abZIfmd+Ms2nQ7v/Xb1LOMyHJcHq4fObV67cE7V6dXZ25PhyxZ?=
 =?us-ascii?Q?HlqilxzyyhtoGzrXGSGcENTd/mHP275RMMNsapcEzpDCi0+bhQXifKxiq3sg?=
 =?us-ascii?Q?DIroaPdm4one8AO8wsOPvre0XjWGGF2zzWczYdNMRLK47KQN1pQmD6wFFDyK?=
 =?us-ascii?Q?bSdxO/ZRv6hjQF5w/h8vrHy5tYkHFnmWq2dWfztyf1N/afDZ4CLh12QVrSO2?=
 =?us-ascii?Q?rjeRFtQtR8J/c7e1iRvm9NdWBMAXEmt/Ma2R8f0Pw9G3+v8MAW/d0J5vtryI?=
 =?us-ascii?Q?UvdaSKKwwMXDf8ntmStFZ4bK47DxQ7O5m1g7kn7wGHlXBVklM5EvvaGMgMT5?=
 =?us-ascii?Q?pxG3eeY4QL/pPHZ9xGhWArffrRFB2i6/c3bnK5oPdaTYlgMoH4ELlaa+RrNv?=
 =?us-ascii?Q?BATQi6oOycUP40L+ltgn3NKJj8D+z7RX0nLXgbMpfa+zBI6+OJFof/xzuOwL?=
 =?us-ascii?Q?QyjWCG9L9IFJ2JblIdWs/C1dB4qHAnR3a2I8H2oVTiVkFVtLDdqJb29IBDnI?=
 =?us-ascii?Q?VdLgTEP9LCvF+F0WkNw6MtGqwcJ7IKNnc7AhIS6qAw/1xbsvlxyFc0FEYH+G?=
 =?us-ascii?Q?Sr92+1N4Audqs79ZAB9ZYYBC2O3lm26i3e0yVUs4ino5/cF7rSmxz7g9LzQo?=
 =?us-ascii?Q?mcFwZgqc1y6JR9qmvqj2sfTTW+6SCPVrj4YLi5YC9EbWD+txou4uaMCALfXb?=
 =?us-ascii?Q?MvdgEKX7ngmvdp6Snk5k7tZiXgu599ukYvdw5kKOIXbHs5CuNZjohbiXelBB?=
 =?us-ascii?Q?mdUQsIHpsComYgGsd2Uf9b17Bi4nlHjuvOhUIEgG9mUHO4IHmA99j2BrMhHb?=
 =?us-ascii?Q?fK9/2tYGTI55pTdNvsO5oDxNtSSghlKZkYJxeiW4vkXm8I0V7a73LS4lHjTv?=
 =?us-ascii?Q?zrFpGxRfTMIYxEUbMmPvE3f4WypM/Wo=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-Network-Message-Id: 45ca816a-4589-4388-2a1d-08df5d8ce006
X-MS-Exchange-CrossTenant-originalarrivaltime: 19 Dec 2026 04:59:34.4607 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: E8wAy9x2DixAdz1e65pHk+BVOX249ULy4EvE5i5otMZZoMkortbFS3LGrELdOhoYCZWR2L+GyuYbWZ4SOxwwDz2CYbmQ/KoKVd1d4VJ4Xjk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0789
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

On Fri, Dec 18, 2026 at 06:08:00PM -0600, Tom Rini <trini@konsulko.com> wro=
te:
> On Wed, Dec 09, 2026 at 04:10:23PM +0800, Joshua Yeong wrote:
>
> > The DesignWare APB UART can add a fractional part to the baud=20
> > divisor through its Divisor Latch Fraction (DLF) register. Without=20
> > it, a clock that is not a multiple of 16 x baudrate gives a baud=20
> > error: at 25 MHz,
> > 115200 baud needs a divisor of 13.56, and the nearest integer=20
> > divisor is 3.1% off.
> >=20
> > Detect DLF at probe the way Linux's 8250_dwlib does, by writing=20
> > all-ones and reading back the implemented width, and use it to=20
> > program the fractional part. UARTs without DLF read back 0 and keep=20
> > the integer divisor.
> >=20
> > Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
> > ---
> >  drivers/serial/ns16550.c | 87 +++++++++++++++++++++++++++++++++++++++-
> >  include/ns16550.h        |  4 ++
> >  2 files changed, 89 insertions(+), 2 deletions(-)
>
> This still needs to be re-thought as it leads to non-trivial size=20
> growth in SPL for a lot of platforms and at least one no longer links,=20
> as well due to size growth.

I can rework to add config to support fractional baud divisor and default w=
ould be off.
I assumed the existing product with memory limitation would not be affected=
.
How does that sound?

Joshua

>
> --
> Tom
