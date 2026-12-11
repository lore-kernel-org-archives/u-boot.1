Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDEE606A31A
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 02:39:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RDVLG6hh;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=B78/bdgD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 69836606C6;
	Fri, 11 Dec 2026 02:39:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0q1ejsBY_-Pf; Fri, 11 Dec 2026 02:39:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5FC6360671
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796956750;
	b=EeWP1SGpZRy+uw8+0mPadTgY1kZ3OlUVnQ2EOai0UaE0VR2bW7nQ2PYQNMikXo1JLETt
	 Y+E8VeqYJ8yxAiqtM5Cj6/UDVrn5wndHoIOpE3GgeUtvaFKYvArNxHXUd3M9wIP3IFfth
	 BxT3ogokNwyXTQ46oMKNWgIiJSPq+R1VfHfkBawOLQTtK8mXWosCmXEo3ZXnQEGs+P92W
	 KO7iZApJ8+UqEpQYEyNzYjYCCB8fTRY8oR/F76IZTNyBhSWKA2GBMq3BVpcPJ4dAVBBvR
	 o64gUPinNMjN22GNYn7dlq7OU+ASobKKZUNGu3Otg9yWpDdCJsVDuPKKUNFwTgHqw+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796956750;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:MIME-Version:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MbcSuGplxWM8ZQprzBHD4hZ6WMtXrg9E52ipO6wyMvQ=;
	b=FM08HrQqF+YK2GJZ9LIJj266AdSfpEjAs/s0zOaGx7XradcSMAcJspPVIIX4zfGNuofx
	 isDP8UJh9GM03Svxx2m9m9C9NnBwhO9hgMlQaPVBe4PskqweuxVprFEQrR1gk1g8iYwN0
	 3qnKJUlPjVb8etRdVZleWWx0jfDsG+pT+4DDsP+FDZzNED3M73Um2PzGd5jHMmmIMTiXx
	 ufNbwjlYI+AHgzYAxTb4A9779oEzNYH5HLAud3p8SLEpgNwDe9iPNZ++gZh6G5AEt8hdr
	 UpVcHqQWg9zGAhR17Pgep+8JudBXo2zt7aw+pfdfCnp1ATQikq4K7G0hs2d/38KFlOQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796956750;
	bh=MbcSuGplxWM8ZQprzBHD4hZ6WMtXrg9E52ipO6wyMvQ=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RDVLG6hhhMh2JzMEzzSt9gFgjdjcDEy1wd1S5Y6APibcHNNLeVHx6xwWlnBGVWg1m
	 S5/zixvTOWmlxQKpuqTS9iGcx/2HZvl3QaiOgZPyRFV6RMvNetWzsvv3nKdQlF7VWE
	 lg87fr4eogh7x83u42pVC6ZAyAtyb3gtBg5vuiHxeDGHuU8NIsMK4JSUL39uKpLhg1
	 SQhLrNHas5q4WaMoVsO9Yj354iIeHGhXEEoMJFU9wPvp4cLOHF3gTrMegKd4JbFqWq
	 +xUqZjw6Oi5qpVkKUeWjQc4MuSq59Byznt+hVEJeM5IhtGUi5+fr+bjd5DSkBY5e54
	 WB1AxqbOq180g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FC6360671;
	Fri, 11 Dec 2026 02:39:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AFB00372
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:39:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 95D8D400EC
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:39:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BoPuLf-ffyyK for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 02:39:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0F1F740074
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=ji.luo@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=B78/bdgD
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0F1F740074
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 02:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MbcSuGplxWM8ZQprzBHD4hZ6WMtXrg9E52ipO6wyMvQ=;
 b=B78/bdgD/0qxOxLfnBUp1znFjHTUrY7LIth8CE5H46ITghN5NuTuMRkqhjolEL6Bo1/+2litECCalzRpzs37kvgXdG4C6fpv1myBZZBWf/S2tb1t5XqnA4edwp6ISmkY6Yt87xSOdJaeoiyeSkkvx8REWNkMbzJbAD78sh4bQ1t6mdEtIfsCxtipZCEeyuDl2vIZe+h6L5LaiZQQotss4RlZ52QrS0zr51lHgkr19I1HCHG9/ziVeQJogGHruzuox+IXCdP5qNyumI3Eh50QwHVssC1oNK9QhI14pEI10lcwBFiFTHqstUnFesBZ87/3LvrxpKjJG+n9hFPczd8xzQ==
Received: from GV2PR04MB584179.eurprd04.prod.outlook.com
 (2603:10a6:150:398::17) by MI9PR04MB129350.eurprd04.prod.outlook.com with
 HTTP via P2P; Fri, 11 Dec 2026 02:39:01 +0000
Received: from GV2PR04MB584179.eurprd04.prod.outlook.com
 ([fe80::18bf:5476:c78d:d5d3]) by GV2PR04MB584179.eurprd04.prod.outlook.com
 ([fe80::18bf:5476:c78d:d5d3%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 02:39:01 +0000
From: Ji Luo <ji.luo@nxp.com>
To: Tom Rini <trini@konsulko.com>
CC: "ayoub.zaki@embetrix.com" <ayoub.zaki@embetrix.com>,
 "ilias.apalodimas@linaro.org" <ilias.apalodimas@linaro.org>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 "mkorpershoek@kernel.org" <mkorpershoek@kernel.org>, "sjg@chromium.org"
 <sjg@chromium.org>, "marek.vasut+renesas@mailbox.org"
 <marek.vasut+renesas@mailbox.org>, "pbrobinson@gmail.com"
 <pbrobinson@gmail.com>, "dlechner@baylibre.com" <dlechner@baylibre.com>,
 "hs@nabladev.com" <hs@nabladev.com>, "xypron.glpk@gmx.de"
 <xypron.glpk@gmx.de>, "heiko@sntech.de" <heiko@sntech.de>,
 "raymondmaoca@gmail.com" <raymondmaoca@gmail.com>, Xuegang Liu
 <xuegang.liu@nxp.com>, Ye Li <ye.li@nxp.com>, Elven Wang
 <elven.wang@nxp.com>, Maximus Sun <maximus.sun@nxp.com>
Subject: RE: [EXT] Re: [RFC PATCH 0/4] crypto: add FIPS 204 ML-DSA verification
Thread-Topic: [EXT] Re: [RFC PATCH 0/4] crypto: add FIPS 204 ML-DSA
 verification
Thread-Index: Ad2GusopD+NcMSmMSx2BB97nGeAHagAdQbOAAFVZbZA=
Date: Fri, 11 Dec 2026 02:39:01 +0000
Message-ID: <GV2PR04MB584179B40548C200285C6001DA88532@GV2PR04MB584179.eurprd04.prod.outlook.com>
References: <GV2PR04MB584179A52FB5AB12D8BEAF4F4988562@GV2PR04MB584179.eurprd04.prod.outlook.com>
 <20261208161853.GP3176972@bill-the-cat>
In-Reply-To: <20261208161853.GP3176972@bill-the-cat>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-10T09:02:42.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: GV2PR04MB584179:EE_|MI9PR04MB129350:EE_
x-ms-publictraffictype: Email
client-request-id: 6753096f-f394-4670-be3b-8b9bcf06d64c
request-id: 933e69a2-f43e-4f03-2672-08df572fea25
x-ms-office365-filtering-correlation-id: 933e69a2-f43e-4f03-2672-08df572fea25
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|42112799006|19092799006|376014|7416014|6049299003|366016|23010399003|56012099006|4143699003|11063799006|18002099003|4053099003|22082099003|261022075727099003|261028144727099003|261026140227099003|10067099003|261009223027099003|38070700021|261026121527099003|261022105027099003;
x-microsoft-antispam-message-info: 1zW1oXCj7lQnonZlUPfOTRiQsFygj6OfGsCM7HkS1OIKYdinXjb2dHbk8pKuZMiEDz/oTEWf29nt47bIhHixlH0tLCyBlP6Qj/X9zER4rhzImeFtr5TIAhaZ1e9tay3nFTSRGfKdBpXqmOgj0WEtmLennCQbk4w1d6RgVRDYcjF7acZ074RGyc0MyCtB4LOua2sgoyRIRYQ4WqwzUsYcK/wUYpUZPxl5+hpUCS7+02h2Ir9Rnv33ujIXIEmosCL8ch9DZNKLnUHYljgoq9tNeJOS4owcNbz5MW6wgKjAdiJm9eWxsVMR8DonFMyisFfpmdAtvHLurk11IxlXpkfMs/rjRYJvKntaWGRH6EAx91VUdch6eloITBREFVZKcE4DPy4MYepYK8QA3JH3WevDNvZUHukuaqU7bjAR57GV8h0y2O/IIIR/60yy/dZKyU7Zxpx+AplohHq63ruyYb9/Gbz0KethtBRVB6AgO7ET7ZveoWTk4MGX/xC/p+fTJzQosUpMJCBpVQLzvZ/9G/VvTyAjfMMxsk3am56v5IOM78FZAHPH7Z/3zAnkU72RE/WvvB8NrSgc8IEwW/T8I+BWT7a/LtWDsTXW7uIcWRmKDQ1gBui5mIM1upCipOBsivouKbJotqa08011v/aUrSkwgEmS6Sf+w0Zgc6WCt5EEsgk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(42112799006)(19092799006)(376014)(7416014)(6049299003)(366016)(23010399003)(56012099006)(4143699003)(11063799006)(18002099003)(4053099003)(22082099003)(261022075727099003)(261028144727099003)(261026140227099003)(10067099003)(261009223027099003)(38070700021)(261026121527099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?iferZLCM9D++5JvRwjvNQyQF2fBfV9KqUcTmiKC+Wg7Ke4wvR3wl15ESDiys?=
 =?us-ascii?Q?spjwgVR0h6ktea3FyvLfTiaTUxH+LbRzzReFus2PLW7gQan4DtkqXcARcjdT?=
 =?us-ascii?Q?rQPf26FJbJ99xMxTwyyFyof7k/mmmlRZkXRsEPIjCV/NVL/9fkZ0h1bYerzX?=
 =?us-ascii?Q?6Y1sR4wFBN9enkAsfLaAVp4EdP+qp9WrZcWGNCHwfp53CBTRwTj6dQ1trO+D?=
 =?us-ascii?Q?n2VLbl9sutuVr2G1MGhR9nKPKgYYAQ6tXGX0Del/CB3YRUo8B+zmeBik7o0X?=
 =?us-ascii?Q?8RZVZEorNI3ifBwTLwRNT4WGwem2P4SznJKKw3leD2HRtcoU8gfxo2+9hC8b?=
 =?us-ascii?Q?Iz0496TZEDkDCw8o5D3IYa5rvoxtgMdy1QBmCJxD7UUAMrCyAvY4gsLziu4D?=
 =?us-ascii?Q?sRoyBxDvoFBu/SFsnl6xc6BmWzedkS+FCzVGPSTaKy5syuTQNw242GkqJgCR?=
 =?us-ascii?Q?/hRU1Fvx682WoWA8D/y80CTBBbzD9JSlw4CH5nfmeDywPmFQ7FogS6rsYL3Z?=
 =?us-ascii?Q?A6MN4K9X1Pfn0K/Ppg1KRH3avQyicTNkEdYp79svnfFLVpgRS6YoLsnIj6pR?=
 =?us-ascii?Q?XwUWpPMVXgWXAmfVA0/ymejRnP26ghBxKB4gZkyosNq7tKbI2Zw0H+D10TAQ?=
 =?us-ascii?Q?VTiiNZLtboeAAmlLF5Xnfkov9IfrKM9Sdsj/nuDmCc9UH/SwATGQ3kYwAH34?=
 =?us-ascii?Q?oVPdgnuNL3FMMpRHtfrg7xSzgBPqh4dJelErMayjpN1AyrmKx3cENwJN+f/y?=
 =?us-ascii?Q?3n73XRCXeFzynnEUMc24Uhl+FVH/m2Dt8fdqLICsakJMHNMMfD7N5Rx7nwuN?=
 =?us-ascii?Q?7l7gRyjWGYrxL1noh4tN+XbjR/ZHycopOtfwyHxfArvXv0Lo+CyNV7C0UE3T?=
 =?us-ascii?Q?rZoAjVP/C6VQNU+ToVj08M5nK0NGviEEshkYL1CfBk1nA/2fvTNumfWc1o8t?=
 =?us-ascii?Q?EJH4955FQDUH70TyA8ksGMZqKENRnPf6EmOVoxUCj1hzwqxB9HJDho/2p7oU?=
 =?us-ascii?Q?cA0zAJ6pJh97vaGs6YDO3HdANwfI0N3FIVvZHA6Qv1lQZ3qkNxfxguqDMYIm?=
 =?us-ascii?Q?torvagPYOW4xtE684vZKoXZQIdJe9sd9mhyikMWH95HN2RPXV7poFzo7lxrj?=
 =?us-ascii?Q?Nf5o6zhmXjY5idn39e39ZShT0ii84xrXFGDyWzRuY08MnGSEiQoXRS8PFVDe?=
 =?us-ascii?Q?JeHVsWNGqOZ643BMfzlj4wOXJvCypy6kuWHe9gaT7ZH0Zr4FyL/sjNbgO6LF?=
 =?us-ascii?Q?ngd/YHiQ/n2nrU+LH3mtWxEm7zBnnXWJDJvAWXyriFO9dS1Q2LcnN9ymFJ1b?=
 =?us-ascii?Q?cIE9R9Dq12WKFAj93ci6Y5CvHZtgLV37HTXwT/Zb+Zmqs0Xxs+PSwcVSBz9J?=
 =?us-ascii?Q?9DsGNyBsMP8/km9H8oXoWvKwzAp7UUYYKc5mJavywJPhCFOZlE538FR+UjZU?=
 =?us-ascii?Q?tDoy+cfEXIX+6clUGFumzSMiA+v9SU/crI+5TkLbr1YLdptauUTzP96z7jis?=
 =?us-ascii?Q?NHWXk5bEfNnLq0Y4Hljw/lsCN3OWYkIRM8vwR4MJerhjpcnflq7CvLe3HIuI?=
 =?us-ascii?Q?ms61koTGBlnlyFWwqFGVFqlEYCtd0JNtNDjwz/8GBJb7KjoKd95yMReUqLsf?=
 =?us-ascii?Q?duPkuQS7LGQYr9ivp3X73dE/PFJX+tx+xKc2M3ll+SqReolEXz8g8WbLOjmL?=
 =?us-ascii?Q?jy0QiIcWTdEIsUhtOafoCa3tE6Y=3D?=
Content-Type: multipart/signed; protocol="application/x-pkcs7-signature";
 micalg=SHA1; boundary="----=_NextPart_000_0D9D_01DD895B.D435D570"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB584179.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 933e69a2-f43e-4f03-2672-08df572fea25
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 02:39:01.2903 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: TeM8QCoTOS7h9Y2DnMCLabs8LwTM6vAV1o49R+ObJbhBn81YgSc0C7vOolrSpCP9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR04MB129350
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_SPF_HELO,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	T_SPF_PERMERROR autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_NextPart_000_0D9D_01DD895B.D435D570
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

Thanks Tom!

Do you think if we can have an ETA for the target?

BRs,
Ji Luo

> -----Original Message-----
> From: Tom Rini <trini@konsulko.com>
> Sent: Wednesday, December 9, 2026 12:19 AM
> To: Ji Luo <ji.luo@nxp.com>
> Cc: ayoub.zaki@embetrix.com; ilias.apalodimas@linaro.org; u-boot@lists.u-
> boot-project.org; mkorpershoek@kernel.org; sjg@chromium.org;
> marek.vasut+renesas@mailbox.org; pbrobinson@gmail.com;
> dlechner@baylibre.com; hs@nabladev.com; xypron.glpk@gmx.de;
> heiko@sntech.de; raymondmaoca@gmail.com; Xuegang Liu
> <xuegang.liu@nxp.com>; Ye Li <ye.li@nxp.com>; Elven Wang
> <elven.wang@nxp.com>; Maximus Sun <maximus.sun@nxp.com>
> Subject: [EXT] Re: [RFC PATCH 0/4] crypto: add FIPS 204 ML-DSA
verification
> 
> On Tue, Dec 08, 2026 at 02:38:44AM +0000, Ji Luo wrote:
> 
> > Hi Ayoub,
> >
> > I'd like to revisit this RFC in light of recent reports of advances in
> > AI-assisted cryptanalysis and the NSA's guidance urging U.S. National
> > Security Systems to accelerate their transition to post-quantum
> > cryptography:
> > https://www.frontier-enterprise.com/nsa-advises-immediate-transition-t
> > o-pqc/ . This seems like a good time to revisit ML-DSA implementation
> > in U-Boot.
> >
> > Has there been any progress on the series, or is the plan still to
> > wait for Mbed TLS support before deciding on the backend?
> >
> > Thank you!
> >
> > BRs,
> > Ji Luo
> >
> > MPU Software Android Team
> > NXP Semiconductor,lnc.
> 
> The general plan is to be able to move forward with Mbed TLS (which I
think
> is generally viable now?), and some additional resources to help move in
that
> direction would be much appreciated by all.
> 
> --
> Tom

------=_NextPart_000_0D9D_01DD895B.D435D570
Content-Type: application/pkcs7-signature;
	name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
	filename="smime.p7s"

MIAGCSqGSIb3DQEHAqCAMIACAQExCzAJBgUrDgMCGgUAMIAGCSqGSIb3DQEHAQAAoIImtzCCBaIw
ggOKoAMCAQICCE4Rpu+H69FRMA0GCSqGSIb3DQEBCwUAMGUxIjAgBgNVBAMMGU5YUCBJbnRlcm5h
bCBQb2xpY3kgQ0EgRzIxCzAJBgNVBAsMAklUMREwDwYDVQQKDAhOWFAgQi5WLjESMBAGA1UEBwwJ
RWluZGhvdmVuMQswCQYDVQQGEwJOTDAeFw0yMzA0MjEwNjQzNDVaFw0yODA0MTkwNjQzNDVaMIG2
MRwwGgYDVQQDDBNOWFAgRW50ZXJwcmlzZSBDQSA1MQswCQYDVQQLDAJJVDERMA8GA1UECgwITlhQ
IEIuVi4xEjAQBgNVBAcMCUVpbmRob3ZlbjEWMBQGA1UECAwNTm9vcmQtQnJhYmFudDETMBEGCgmS
JomT8ixkARkWA3diaTETMBEGCgmSJomT8ixkARkWA254cDETMBEGCgmSJomT8ixkARkWA2NvbTEL
MAkGA1UEBhMCTkwwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDAWrnSkYP60A8wj4AO
kATDjnbdgLv6waFfyXE/hvatdWz2YYtb1YSRi5/wXW+Pz8rsTmSj7iusI+FcLP8WEaMVLn4sEIQY
NI8KJUCz21tsIArYs0hMKEUFeCq3mxTJfPqzdj9CExJBlZ5vWS4er8eJI8U8kZrt4CoY7De0FdJh
35Pi5QGzUFmFuaLgXfV1N5yukTzEhqz36kODoSRw+eDHH9YqbzefzEHK9d93TNiLaVlln42O0qaI
MmxK1aNcZx+nQkFsF/VrV9M9iLGA+Qb/MFmR20MJAU5kRGkJ2/QzgVQM3Nlmp/bF/3HWOJ2j2mpg
axvzxHNN+5rSNvkG2vSpAgMBAAGjggECMIH/MFIGCCsGAQUFBwEBBEYwRDBCBggrBgEFBQcwAoY2
aHR0cDovL253dy5wa2kubnhwLmNvbS9jZXJ0cy9OWFBJbnRlcm5hbFBvbGljeUNBRzIuY2VyMB0G
A1UdDgQWBBRYlWDuTnTvZSKqve0ZqSt6jhedBzASBgNVHRMBAf8ECDAGAQH/AgEAMEUGA1UdHwQ+
MDwwOqA4oDaGNGh0dHA6Ly9ud3cucGtpLm54cC5jb20vY3JsL05YUEludGVybmFsUG9saWN5Q0FH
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
EwJDTjEWMBQGA1UECxMNTWFuYWdlZCBVc2VyczETMBEGA1UECxMKRGV2ZWxvcGVyczERMA8GA1UE
AxMIbnhmMzYyMDEwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDGnKMv2GXiylcztJxV
8T0mg7AiCsktJ3OshnLnc5wEVwRucbax8xcSDYXxC0XMrFSb6OYRtB/0eU9xP+UyIXxsXA+DakSE
speov3tISQ2beNAi4M9MxxBwXRcwPpgpJf7Z/8mRjUw1HlMDpYIrlp5y3623QMGwzl4tjdfpF/Gn
iAiC0vZiXLdzmRGDklLporl+sPoSJ2qjuAb9ovTbKIpYgUZFgewKAVNYHNjBKitbzDTlBgdlfhc6
oxpTMwbCC83wAjUlP0aG9eTxt0MbmrwX6DqaQ28JIQ05H1AesxGNCwTL40lkZmjfWQM1Kaho+DQw
Y/R5C0cWD6lBLP7+YcHtAgMBAAGjggOSMIIDjjAOBgNVHQ8BAf8EBAMCB4AwHQYDVR0lBBYwFAYI
KwYBBQUHAwIGCCsGAQUFBwMEMAwGA1UdEwEB/wQCMAAwHQYDVR0OBBYEFKPp53rTVzVI/FXOgyYo
TvPNeD3/MDkGA1UdEQQyMDCgHgYKKwYBBAGCNxQCA6AQDA5qaS5sdW9AbnhwLmNvbYEOamkubHVv
QG54cC5jb20wHwYDVR0jBBgwFoAUO7W2krzInxYfENQ500PamibxwfswggFTBgNVHR8EggFKMIIB
RjCCAUKgggE+oIIBOoaBy2xkYXA6Ly8vQ049TlhQJTIwRW50ZXJwcmlzZSUyMENBJTIwNCg2KSxD
Tj1ubGFtc3BraTAwMDQsQ049Q0RQLENOPVB1YmxpYyUyMEtleSUyMFNlcnZpY2VzLENOPVNlcnZp
Y2VzLENOPUNvbmZpZ3VyYXRpb24sREM9d2JpLERDPW54cCxEQz1jb20/Y2VydGlmaWNhdGVSZXZv
Y2F0aW9uTGlzdD9iYXNlP29iamVjdENsYXNzPWNSTERpc3RyaWJ1dGlvblBvaW50hjRodHRwOi8v
bnd3LnBraS5ueHAuY29tL2NybC9OWFAtRW50ZXJwcmlzZS1DQTQoNikuY3JshjRodHRwOi8vd3d3
LnBraS5ueHAuY29tL2NybC9OWFAtRW50ZXJwcmlzZS1DQTQoNikuY3JsMIIBFAYIKwYBBQUHAQEE
ggEGMIIBAjCBuwYIKwYBBQUHMAKGga5sZGFwOi8vL0NOPU5YUCUyMEVudGVycHJpc2UlMjBDQSUy
MDQsQ049QUlBLENOPVB1YmxpYyUyMEtleSUyMFNlcnZpY2VzLENOPVNlcnZpY2VzLENOPUNvbmZp
Z3VyYXRpb24sREM9d2JpLERDPW54cCxEQz1jb20/Y0FDZXJ0aWZpY2F0ZT9iYXNlP29iamVjdENs
YXNzPWNlcnRpZmljYXRpb25BdXRob3JpdHkwQgYIKwYBBQUHMAKGNmh0dHA6Ly9ud3cucGtpLm54
cC5jb20vY2VydHMvTlhQLUVudGVycHJpc2UtQ0E0KDYpLmNlcjA8BgkrBgEEAYI3FQcELzAtBiUr
BgEEAYI3FQiFgsB+gY70VYbthTiC65lLmpJWP4TGzVyC5Y1+AgFkAgFBMCcGCSsGAQQBgjcVCgQa
MBgwCgYIKwYBBQUHAwIwCgYIKwYBBQUHAwQwDQYJKoZIhvcNAQELBQADggEBAHzWH4dds8ij30FZ
WGV67bfvfXlbeHjFbnirVnS4ACb75dI0CdZmA88RUlx6JCiM2OzFpEiVqmnf3vgW7LkXHA+nlplO
PdemSi7PCKdp/gJouRmdo3leu2p5ocZWc3QsU/DHrqj32lvgxquqZ7/uWmGUOPCx8lop36vsIeCu
7FXNotU6xPBRDoQ4jCScJMVplOpiahV0xoZ46YYQ5Sm55LcMgL86Ym/yfDtQu0N2B1C88zSOYj++
OUCLaDB3aIhQtfFeP/8csrxz2tONd4xcIJrO4+yxIcvYwAsI0TlQ9kI2ofS1IUmt/pnCeRIjweZ9
7cXaUlguMm9YlDDSLCD8JcUwggfjMIIGy6ADAgECAhMtAA9QmX7YXspYRTEBAAEAD1CZMA0GCSqG
SIb3DQEBCwUAMIG2MRwwGgYDVQQDDBNOWFAgRW50ZXJwcmlzZSBDQSA1MQswCQYDVQQLDAJJVDER
MA8GA1UECgwITlhQIEIuVi4xEjAQBgNVBAcMCUVpbmRob3ZlbjEWMBQGA1UECAwNTm9vcmQtQnJh
YmFudDETMBEGCgmSJomT8ixkARkWA3diaTETMBEGCgmSJomT8ixkARkWA254cDETMBEGCgmSJomT
8ixkARkWA2NvbTELMAkGA1UEBhMCTkwwHhcNMjYwMjEzMDQwMzIxWhcNMjgwMjEzMDQwMzIxWjCB
mjETMBEGCgmSJomT8ixkARkWA2NvbTETMBEGCgmSJomT8ixkARkWA254cDETMBEGCgmSJomT8ixk
ARkWA3diaTEMMAoGA1UECxMDTlhQMQswCQYDVQQLEwJDTjEWMBQGA1UECxMNTWFuYWdlZCBVc2Vy
czETMBEGA1UECxMKRGV2ZWxvcGVyczERMA8GA1UEAxMIbnhmMzYyMDEwggEiMA0GCSqGSIb3DQEB
AQUAA4IBDwAwggEKAoIBAQDRkQOSogKWhF5fEaw8ZREZpVN4DDC0z0PMIdCFeeGMt0qhf5fHXqEG
46QHRd7tof1wax+K6+Kv0a8BYKKHa7IRvqDm66YOYd2pql/gv8nJzl15hNRkqr6k12C1PNqGbtZU
6+O1rEK+r1gBf8QVDOEHP4l6JsBwo3WUoZ8zi9Qo2h1I+mTIm8v58ehT2rB4YdmNT4o7G5M3Vzm8
FAIZbvK9YHuD1iDosh0fPfOQ6Ss3UwwpFXKPKp9xT/j8wkXbwGh8nUc0MAuxfQCymVZe28jpTmED
ssvXrkycVSbOTbj/cTpJBLJpCu05bOVn2vyYf8ECxiqlRgcy/x5WRr+PHZH9AgMBAAGjggQCMIID
/jA8BgkrBgEEAYI3FQcELzAtBiUrBgEEAYI3FQiFgsB+gY70VYbthTiC65lLmpJWP4G3gjyD7Ycy
AgFkAgFHMBMGA1UdJQQMMAoGCCsGAQUFBwMEMA4GA1UdDwEB/wQEAwIFIDAMBgNVHRMBAf8EAjAA
MBsGCSsGAQQBgjcVCgQOMAwwCgYIKwYBBQUHAwQwgZQGCSqGSIb3DQEJDwSBhjCBgzALBglghkgB
ZQMEASowCwYJYIZIAWUDBAEtMAsGCWCGSAFlAwQBFjALBglghkgBZQMEARkwCwYJYIZIAWUDBAEC
MAsGCWCGSAFlAwQBBTAKBggqhkiG9w0DBzAHBgUrDgMCBzAOBggqhkiG9w0DAgICAIAwDgYIKoZI
hvcNAwQCAgIAMB0GA1UdDgQWBBQBz4uHUDwtU8xb2MsDHLMRafgGFzA5BgNVHREEMjAwoB4GCisG
AQQBgjcUAgOgEAwOamkubHVvQG54cC5jb22BDmppLmx1b0BueHAuY29tMB8GA1UdIwQYMBaAFFiV
YO5OdO9lIqq97RmpK3qOF50HMIIBRgYDVR0fBIIBPTCCATkwggE1oIIBMaCCAS2GgchsZGFwOi8v
L0NOPU5YUCUyMEVudGVycHJpc2UlMjBDQSUyMDUsQ049bmxhbXNwa2kwMDA1LENOPUNEUCxDTj1Q
dWJsaWMlMjBLZXklMjBTZXJ2aWNlcyxDTj1TZXJ2aWNlcyxDTj1Db25maWd1cmF0aW9uLERDPXdi
aSxEQz1ueHAsREM9Y29tP2NlcnRpZmljYXRlUmV2b2NhdGlvbkxpc3Q/YmFzZT9vYmplY3RDbGFz
cz1jUkxEaXN0cmlidXRpb25Qb2ludIYvaHR0cDovL253dy5wa2kubnhwLmNvbS9jcmwvTlhQRW50
ZXJwcmlzZUNBNS5jcmyGL2h0dHA6Ly93d3cucGtpLm54cC5jb20vY3JsL05YUEVudGVycHJpc2VD
QTUuY3JsMIIBEAYIKwYBBQUHAQEEggECMIH/MIG7BggrBgEFBQcwAoaBrmxkYXA6Ly8vQ049TlhQ
JTIwRW50ZXJwcmlzZSUyMENBJTIwNSxDTj1BSUEsQ049UHVibGljJTIwS2V5JTIwU2VydmljZXMs
Q049U2VydmljZXMsQ049Q29uZmlndXJhdGlvbixEQz13YmksREM9bnhwLERDPWNvbT9jQUNlcnRp
ZmljYXRlP2Jhc2U/b2JqZWN0Q2xhc3M9Y2VydGlmaWNhdGlvbkF1dGhvcml0eTA/BggrBgEFBQcw
AoYzaHR0cDovL253dy5wa2kubnhwLmNvbS9jZXJ0cy9OWFAtRW50ZXJwcmlzZS1DQTUuY2VyMA0G
CSqGSIb3DQEBCwUAA4IBAQA8mboucHryMHGLAPaJwJqZIBFKxgwVXhi2GGeljsoSf9Rj36iOJ4iA
EJLQmL44IE09D1/DbYWzcfQsedAHMfUuQDqN4IKdq6hSI7wVTZwr4Y3J2f8OriOKDvWd2OISi4y8
j9RDvhp2m2rg51JQ8CL20EmQF95K2YEGsP3YZNFW+msAOJhIwe/DlxabaNSu92uu2Q1dwBOcVadj
KiykZrWB5VCN5rMmsN+zPrAJ+lS1EcKdlanC/nRP0+ekYJU758AXlRVhBKcnhyJPFGFFyyRc5X+8
iJQ40FLAAV6U7ndMMNWPYt5q1JXlnmKKQtm2iuHc+jLPBMI62ehbc5OPrsQ/MYIEszCCBK8CAQEw
gc4wgbYxCzAJBgNVBAYTAk5MMRMwEQYKCZImiZPyLGQBGRYDY29tMRMwEQYKCZImiZPyLGQBGRYD
bnhwMRMwEQYKCZImiZPyLGQBGRYDd2JpMRYwFAYDVQQIEw1Ob29yZC1CcmFiYW50MRIwEAYDVQQH
EwlFaW5kaG92ZW4xETAPBgNVBAoTCE5YUCBCLlYuMQswCQYDVQQLEwJJVDEcMBoGA1UEAxMTTlhQ
IEVudGVycHJpc2UgQ0EgNAITPwAJay7IgpDMV8xlDQAGAAlrLjAJBgUrDgMCGgUAoIICuTAYBgkq
hkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0yNjEyMTEwMjM4NThaMCMGCSqG
SIb3DQEJBDEWBBQh4aW81h/yxKNkSCg50ccOtn6lLDCBkwYJKoZIhvcNAQkPMYGFMIGCMAsGCWCG
SAFlAwQBKjALBglghkgBZQMEARYwCgYIKoZIhvcNAwcwCwYJYIZIAWUDBAECMA4GCCqGSIb3DQMC
AgIAgDANBggqhkiG9w0DAgIBQDAHBgUrDgMCGjALBglghkgBZQMEAgMwCwYJYIZIAWUDBAICMAsG
CWCGSAFlAwQCATCB3wYJKwYBBAGCNxAEMYHRMIHOMIG2MRwwGgYDVQQDDBNOWFAgRW50ZXJwcmlz
ZSBDQSA1MQswCQYDVQQLDAJJVDERMA8GA1UECgwITlhQIEIuVi4xEjAQBgNVBAcMCUVpbmRob3Zl
bjEWMBQGA1UECAwNTm9vcmQtQnJhYmFudDETMBEGCgmSJomT8ixkARkWA3diaTETMBEGCgmSJomT
8ixkARkWA254cDETMBEGCgmSJomT8ixkARkWA2NvbTELMAkGA1UEBhMCTkwCEy0AD1CZftheylhF
MQEAAQAPUJkwgeEGCyqGSIb3DQEJEAILMYHRoIHOMIG2MRwwGgYDVQQDDBNOWFAgRW50ZXJwcmlz
ZSBDQSA1MQswCQYDVQQLDAJJVDERMA8GA1UECgwITlhQIEIuVi4xEjAQBgNVBAcMCUVpbmRob3Zl
bjEWMBQGA1UECAwNTm9vcmQtQnJhYmFudDETMBEGCgmSJomT8ixkARkWA3diaTETMBEGCgmSJomT
8ixkARkWA254cDETMBEGCgmSJomT8ixkARkWA2NvbTELMAkGA1UEBhMCTkwCEy0AD1CZftheylhF
MQEAAQAPUJkwDQYJKoZIhvcNAQEBBQAEggEAhtPD0lxByXsyUJAltObVHtooyh7Fqx7406Q5F2aF
airzldzZUMiJHU+KknLVVsmamivY29CW3Td/jGEVwzO5KDCFpMeeUQ+gqh0yde4aLWxCkXHXFFuk
BRB7956h3QitX8J73sgQQYRpr+Yh/RpaLYDlS4McrqrusNM7ODKUrjDu1ZyLi4ECyvYga8+2t9T4
jrtB6AZnXLIiK1vdMLmPaLg9Njl52vKV0aAqMq54C/a2gIp29hxMOsxroQVYbHJU+Q/V9hkoE5u+
brZMIi35DcJ6N2EenKaWbhtS56YZMYupLfshM9GRCO34Y/ZUoJ8RAX39YbxASwW6B26aVZzeQwAA
AAAAAA==

------=_NextPart_000_0D9D_01DD895B.D435D570--
