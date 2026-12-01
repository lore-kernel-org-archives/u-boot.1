Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44809606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 23:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=A83YeEup;
	dkim=pass (2048-bit key, unprotected) header.d=softathome1.onmicrosoft.com header.i=@softathome1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-softathome1-onmicrosoft-com header.b=cxV/ZEMI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 19EC1810DA;
	Tue,  1 Dec 2026 23:34:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 31hupwVrXBU8; Tue,  1 Dec 2026 23:34:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9FBC6810AF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796168047;
	b=fMkl9dB3GsFx9YRUMPZNZalW6DIW9KcJ52d2j3JzuGkSyVC/IBcdMHTQxehyBDv4NVCi
	 hEQdjARjEThWss6rIGfUROlB0v37q+zWJZmbonRhtqM2lbqoAyWsFCVlQJdv7AVnvZQIs
	 EJwJArkoW49aniA43VSyCV158Pnkf1SnobM+4pWlWNMkRyHzuViWnnvi9Cz0ooM+Pie8q
	 CxOlkyKFQ1PxfEEV4Ivtc5ezXs3yD3+SrMo7ybAhw08enQNL7vEdS5ZYQMhJ8NJZhTWbl
	 RzrMaCZCwqVSHnPRJGOncMBxIathx1cZryMp+00Uwizb8PevQR/CAcVhmnKF6nR4zog==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796168047;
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
	 x-ms-exchange-antispam-messagedata-1:Content-Type:MIME-Version:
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
	bh=c1mhIxvoecd7Awkk3FnnORLyfBwg9fgf70D1Yb/Ys6c=;
	b=LOiwP7kFTKxQlDXx5tQtFjRvANi/EXzP3blTn3rHN+NO8y5TW2Xv/F3xtD8usCccyLw1
	 Df+oa6K8FKEZIKwHdo6rabZGYfOgB4EQo+cVB9ly+8TPx5sK3dc9a/bxlznuJQsqQ2WSq
	 oTbDqzeWIF0/w4wmsI0dcdN/g0/EwxZjJC11Aa5zHW98GyhZc6RgGHZJL0BwMkHI6zQga
	 UoMHLem46H8T+2v91y5D3egZ0TK0Kop2Og49ZMLlCs9L1E9Ta9Iwyybme+J36wV1+jIC0
	 vsrRUJnU98hWg+c8O0UxvcXI/GgNXUGWrBD7/ynaaOKviYOFWPeV4Pyojj9eCTNCLcQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796168047;
	bh=c1mhIxvoecd7Awkk3FnnORLyfBwg9fgf70D1Yb/Ys6c=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A83YeEuprvVfsxGWG9omRctCX1MUl7/egFSXVXiw936Yi7ih6DbHxi2ig6knUVG7x
	 fnc+XehkLlOvmIvH8J5woheX0mEowqg3E4oLuOOJw0ZmpN6IiS8I7//7fSZm7+yFWU
	 FaCLGm1k3HX0nU+RkqkP/MAkOOj4RR+cjN/Nbs1x4U5y4E+NXI+d3IWv30hxOAbZYH
	 BEn4Dc0fj46tNLWnszm88QVDdIm4C//2nQHjgaHuDB/FExCG+lbiXZvgGqQds9Hkx2
	 EJuYqqLcSOE7tf7OteCWwMdk40OXBKD/Yn6lILUrLlmA1r2GnFRrFQoSyGrr1Xktqk
	 f5ehx8IBsGxVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9FBC6810AF;
	Tue,  1 Dec 2026 23:34:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F0011325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:34:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D59776081F
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:34:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZWzXa7_rxd0i for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 23:34:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0176D605F3
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c207::1"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c207::1;
 helo=mrzp264cu002.outbound.protection.outlook.com;
 envelope-from=yan.wang@softathome.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=none (p=none dis=none)
 header.from=softathome.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=softathome1.onmicrosoft.com
 header.i=@softathome1.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-softathome1-onmicrosoft-com header.b=cxV/ZEMI
Received: from MRZP264CU002.outbound.protection.outlook.com
 (mail-francesouthazlp170100001.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c207::1])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0176D605F3
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:34:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=softathome1.onmicrosoft.com; s=selector1-softathome1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=c1mhIxvoecd7Awkk3FnnORLyfBwg9fgf70D1Yb/Ys6c=;
 b=cxV/ZEMIhEeEJ2xSA90ccKGZcAoqgLBCXAwtTGWAu75IabV07daOM9p8mdOUPNB+QMWQOq+NV/CW9uCsEm6n95xICEsehJa32HYTZkDNVQ3bPvHAwzOer8dgWlXbJ3P0ehN55u5SVjbHo5816G3wSyK65XSvjBbgMacFMIkQIkhJqNTO2w7BNzJvdW0eKhwkFrLwo1Un9/4Cyi0YvmSkMRYWe5fYxdJd5QDomwl1vaz+qwk6kJZa/ZmZvpF4RlBeDz92U05FuXTBqxk2/L7CZZQRtn0Vt57w1IW6cTRFd/yDzWysMW/xFGX1X4bQ0M1x1etJDGlvJZkKwZoCmp3swQ==
Received: from MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:ad::15)
 by MR1PPF7C4E1601B.FRAP264.PROD.OUTLOOK.COM (2603:10a6:508:1::2b7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 23:33:57 +0000
Received: from MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM
 ([fe80::e5af:87f2:7fef:7fdf]) by MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM
 ([fe80::e5af:87f2:7fef:7fdf%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 23:33:57 +0000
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
Thread-Index: AQHddnmJ3BI2StffEkWpX521j0xYYrdI1P2AgAAPkmI=
Date: Tue, 1 Dec 2026 23:33:57 +0000
Message-ID: <MR0P264MB73893D74737596437291AECEE64D2@MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM>
References: <20261117095322.16813-1-yan.wang@softathome.com>
 <179616311327.3054856.12663532537975317174.b4-reply@b4>
In-Reply-To: <179616311327.3054856.12663532537975317174.b4-reply@b4>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_1925f328-931c-4d86-9b48-4db24b002721_Enabled=True;
 MSIP_Label_1925f328-931c-4d86-9b48-4db24b002721_SiteId=aa10e044-e405-4c10-8353-36b4d0cce511;
 MSIP_Label_1925f328-931c-4d86-9b48-4db24b002721_SetDate=2026-12-01T23:33:46.897Z;
 MSIP_Label_1925f328-931c-4d86-9b48-4db24b002721_Name=All Employees
 (unrestricted); MSIP_Label_1925f328-931c-4d86-9b48-4db24b002721_ContentBits=1;
 MSIP_Label_1925f328-931c-4d86-9b48-4db24b002721_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=softathome.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MR0P264MB7389:EE_|MR1PPF7C4E1601B:EE_
x-ms-office365-filtering-correlation-id: 40f3c6ed-6e7d-4197-97ad-08df500391eb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|10070799003|23010399003|366016|4143699003|18002099003|22082099003|4133799003|13003099007|8096899003|56012099006|261021133027099003|261028144727099003|261026121527099003|261026135527099003|261026140227099003|10067099003|261022113327099003|261021123027099003|261022075727099003|261021121427099003|261022105027099003|261021135927099003|261022115727099003|261021130227099003|261102123227099003|261009223027099003|261026130827099003|38070700021;
x-microsoft-antispam-message-info: r7epUqXTP2zjzaPmw7DCpOzw/a8s7drHxIPLNoGjUPsN8bTLWCeEQpCcqUmqEIvB4Nl6bqPU5oJTKX1yphivNOMXjiUNfyK6QHonYvt+IN8zOOaIniEkbWEtZm9y87DZKu3H064KTUa4XYbTAhYXn6TN2CNWll1glr278piGpr5GZr5hyhuotmc6DShW5qggncBnG/TTkmeArWnEhHPoDI6HMue97Pu46vCrpVLHZAz1DCLsUmBEPYgkhyz+jTCL3Rzi81Wc8xlIz9OtVFoqEEEAhqlzgy2Q7iaHJppgySw12Pw73nZtvaA5Dd8tfmuobfilykEAVZDRfg7zaNj1I2HXig9ucYI+U9VIUhSIxykVBM1GbGLNDg/jupRuAw215bOn4NaVm2Db6HPNkL9mQfzoX/fKEnc8TXEGYQwRqH62yTNxgtZwsGM1oL4FI1evai18ovTpNph1VluNMHq2ndxbSPPGpkftwXAUYHwSSJsBGbMvelsWghDjRYntawpsphkoYCsdRb6wsEBpsNpvsybXZN/Mh6lYU8T7vc3bFEhIcyRHfaaa+x4iCaE2dOkjCPd1206l/HCDQERA76Q7ZqxBatz9jgS3ZsnBEIl+m1HPQgIjM1YOLwpnL4uo04M5kA8jM271yrf+5gO1TvkcqYeHNAcnvX7Z0EUN8oCRYrY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(10070799003)(23010399003)(366016)(4143699003)(18002099003)(22082099003)(4133799003)(13003099007)(8096899003)(56012099006)(261021133027099003)(261028144727099003)(261026121527099003)(261026135527099003)(261026140227099003)(10067099003)(261022113327099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022105027099003)(261021135927099003)(261022115727099003)(261021130227099003)(261102123227099003)(261009223027099003)(261026130827099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?Windows-1252?Q?54cNjLc38UAfBj1ZununbK+Hn689bJv+9cLbGRcD5EswhNZaGoNeVVSE?=
 =?Windows-1252?Q?E8KhHLsdsJUaKa0Vz56ubfTRuFrERj1SNN7CVNVaMi6hzewd13+hjix4?=
 =?Windows-1252?Q?31WHoSKCPucJQlXU/wK7Yw8Hhn0cGNvm6x2INSP8nO6/pc+50J7AIWlX?=
 =?Windows-1252?Q?guLZRUnY1ZzbUktvDx24xcuN9hd/mXEHvvRk6dOXlk4PTQPWdTm1ta0P?=
 =?Windows-1252?Q?gdnZgXd0+kUQYizHAwZsebHl+o4/RBoiwC85CUn84oXHzz3hHRI5uH48?=
 =?Windows-1252?Q?0WRPtYCbUpYZE80vSxEteOSM58fi/aKBhiKZg0jA7YDoQDTtKxzXutSx?=
 =?Windows-1252?Q?Q58vnsjV1/+mNu4mfN16e71hK0WDEa4g40d8mIFSOtLxx4gb6439iXmm?=
 =?Windows-1252?Q?rZ5a5sOMGhI4WTXrHeiXT5bIWmuQk2ehXpjU2Uj9l4GNIB0VkbnJuQRF?=
 =?Windows-1252?Q?77rE1BXfJvv+2kq5nt1TzAtYIsmmJgTvIXan5z8Bg4wUsgH/42nFwSNw?=
 =?Windows-1252?Q?lMKjeE71gi7A5lNR2bqy28Cw3KWrGrwhWeFXIkTFuNa2r6Loa5I+T3ij?=
 =?Windows-1252?Q?XA4TFzL1WjfPynjJaU6UZZaPHO3XWeVCOQz9xzHMQXi+zOXpe6GT8hB4?=
 =?Windows-1252?Q?Ii6aHG8O9jN0oHE+RrBZmukiZPOoxrKgfGJMvNoM93BjnoxAvuHxoQXq?=
 =?Windows-1252?Q?BroMzdROw+4vIPtKtbiRjAtEmyDAqZ2Hdz6ioN9uk6/r9DppBmnTorv+?=
 =?Windows-1252?Q?Vp+t8gyhNuFFemp5/5YhfGrw2R7nSYzDF7ymzSXk++ugL4ncW3gFueYo?=
 =?Windows-1252?Q?GSLARH+oA2mizgcNSzDdH/TBzPC9W6s2s1MMLdm2vqTwzJ0D1jt6vZW3?=
 =?Windows-1252?Q?HWsUq+MrKZeHRjSoOHM3SF5QiEUS4QImKUq3ZwPYyJpaYnl4rJ7FV9z1?=
 =?Windows-1252?Q?j9SSNNloEpNp8shRQP8aGChEx4tB/8XFUm8u4khk2kRhaEfHN3mEl3Kb?=
 =?Windows-1252?Q?dJ3hPhSH4vFFJf8VM4dLzwlokeADSzu/6SqQLFhll3TQ7fr8jNXp1icS?=
 =?Windows-1252?Q?krZ/MUt8btQ3uoGpwfWp9b9LXr2tJD9C+TlvtXTxwajzK8+sjvCD9fV9?=
 =?Windows-1252?Q?0RhdIHBrsGS6pE67uLalGF6YRuo/B9PU/qL/FNQb9TXsHru6CXLNDxma?=
 =?Windows-1252?Q?YeFm5j7DR5qWsak+XX9u7Cr/4eXP/Nu65MrH08thk9lY9u6AHbtQD4ZZ?=
 =?Windows-1252?Q?iQkoTvYed1dXxjvF7fY0avKX3xpFHkZjokYJ5/8D1LJG3oIg7cxmtfnr?=
 =?Windows-1252?Q?FKltxF35grgzTU3HxausD2gSwvitEKHVOAqsMSiN4tEnGQ9xfJJtfvfH?=
 =?Windows-1252?Q?RosgW3dVLL16b1AyIkM1h2tDkFUFgZCKUNFD1t/sz8c8L288c1CP0one?=
 =?Windows-1252?Q?Gd4YPu2+U5/ITjCnqJglMyLIeJXaIqIWqcE/nbaZH9j7oB1EyfWjDeQ8?=
 =?Windows-1252?Q?GtnUPRzM+/Zg8T5Iwvoqx/j+blHayWK2qDefaBc8uzdhgpMwo65beWkK?=
 =?Windows-1252?Q?0CkeEdC0smWgVWr9Frt2boh1+Cdt8+YV0agi+8/8wVtAjoHInlGSmDlv?=
 =?Windows-1252?Q?KI2XqGZB3zGLmMzlsvE/2JW6C9MnRddKggzuqAkJNkXPmqHCCCekjChm?=
 =?Windows-1252?Q?bh+jOArWIMMc+KOnP1CUrkCHQIh4cwhFyzItqhU+oh/5aXaNvLoZhEug?=
 =?Windows-1252?Q?WLwOAC8VTYUXvqJa3FUCGnDmyAZqs6VoIDm1/HqT0thoz/TYc/3aS56p?=
 =?Windows-1252?Q?7U51gOmQEWk5tJX6BMU5d3zO6YczD+HyAYozjN1KZozwybGBJx4he7Qr?=
 =?Windows-1252?Q?SGqWEa8ghZ3XrUNAkPlDwJ89Dl0ic/otHIshuVAnMkzrpKGNngDgtnfn?=
 =?Windows-1252?Q?GsTPS0rm?=
x-ms-exchange-antispam-messagedata-1: Dr6ptFSWUlJEzQ==
Content-Type: multipart/alternative;
 boundary="_000_MR0P264MB73893D74737596437291AECEE64D2MR0P264MB7389FRAP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: softathome.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MR0P264MB7389.FRAP264.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 40f3c6ed-6e7d-4197-97ad-08df500391eb
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 23:33:57.2580 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: aa10e044-e405-4c10-8353-36b4d0cce511
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pnfuVoSlXq3XOqtmaVVbDARRvGp26a1288GK7uHnEJA76N3Rd9fj7AlnfyzGgpcav3H81UAW4C9SRpNHAybDJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MR1PPF7C4E1601B
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=2.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	HTTPS_HTTP_MISMATCH,LOTS_OF_MONEY,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Level: **
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_MR0P264MB73893D74737596437291AECEE64D2MR0P264MB7389FRAP_
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

Thanks for the pointer.

Both series solve the same problem. After reviewing Lorenz's v2 carefully,
I think they complement rather than replace each other, but the choice
matters for long-term maintenance.

The engine series is elegant: it reuses the existing openssl bintool and
keeps the DTS interface minimal. For a straightforward RSA + PKCS#11 use
case it works well.

However it has three issues I'd flag:


  1.
openssl dgst -engine is deprecated since OpenSSL 3.0. The test already
skips when libengine-pkcs11-openssl is not installed, which is a legacy
package. The forward-compatible path in OpenSSL 3.x is the provider API,
which works differently. Building new features on the engine path means
a future migration.
  2.
ECDSA is not covered. Our use case requires ecdsa256/384 support; the
engine series only checks RSAS[] for signature size.
  3.
PIN security: the pkcs11 engine retrieves the PIN from PKCS11_PIN or
from a pin-value=3D attribute embedded in the URI. Both are visible in
the process environment or the key-name DT property. Our series passes
the PIN exclusively via a dedicated environment variable
(BINMAN_PKCS11_PIN) to pkcs11-tool --pin env:VAR, so it never appears
on the command line or in the DTS.

If the community prefers the OpenSSL path, I'd suggest targeting the
provider API instead of the engine API =97 that would be a solid,
future-proof foundation.

What is the maintainer's preference?

________________________________
De : David Lechner <dlechner@baylibre.com>
Envoy=E9 : mardi 1 d=E9cembre 2026 23:11
=C0 : Yan WANG <yan.wang@softathome.com>
Cc : sjg@chromium.org <sjg@chromium.org>; alpernebiyasak@gmail.com <alperne=
biyasak@gmail.com>; trini@konsulko.com <trini@konsulko.com>; alchark@flippe=
r.net <alchark@flipper.net>; Paul HENRYS (EXT) <paul.henrys_ext@softathome.=
com>; Philippe REYNES <philippe.reynes@softathome.com>; marex@nabladev.com =
<marex@nabladev.com>; raymondmaoca@gmail.com <raymondmaoca@gmail.com>; u-bo=
ot@lists.u-boot-project.org <u-boot@lists.u-boot-project.org>
Objet : Re: [PATCH v3 0/4 RESEND] binman: Add HSM signing support to pre-lo=
ad entry type

[Vous ne recevez pas souvent de courriers de dlechner@baylibre.com. D=E9cou=
vrez pourquoi ceci est important =E0 https://aka.ms/LearnAboutSenderIdentif=
ication ]

This Mail comes from Outside of SoftAtHome: Do not answer, click links or o=
pen attachments unless you recognize the sender and know the content is saf=
e.

On 2026-11-17 10:53 +0100, yan wang wrote:
> The pre-load entry type currently only supports signing with a key
> file on disk. This series lets it sign through a Hardware Security
> Module (HSM) using PKCS#11, so that the private key never has to
> leave the token.

I just noticed that we have another series that is adding signing support v=
ia an
OpenSSL engine [1]. There is an engine for PKCS#11. Could we use that inste=
ad of
adding PKCS#11 signing through pkcs11-tool?

[1]: https://fra01.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Flo=
re.kernel.org%2Fu-boot%2F20261012101054.2104707-1-lorenz%40sigma-star.at%2F=
&data=3D05%7C02%7Cyan.wang%40softathome.com%7C2717bd4dd3df4ec6dcf508df4ff82=
148%7Caa10e044e4054c10835336b4d0cce511%7C0%7C0%7C639317599273638276%7CUnkno=
wn%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMi=
IsIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&sdata=3DpiC24wbDEg6XoGsL%2B=
SDZddTDocKUOXFVGHr%2FsFkPDto%3D&reserved=3D0<https://lore.kernel.org/u-boot=
/20261012101054.2104707-1-lorenz@sigma-star.at/>

--
David Lechner <dlechner@baylibre.com>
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

--_000_MR0P264MB73893D74737596437291AECEE64D2MR0P264MB7389FRAP_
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
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Thanks for the pointer.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
Both series solve the same problem. After reviewing Lorenz's v2 carefully,<=
/div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
I think they complement rather than replace each other, but the choice</div=
>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
matters for long-term maintenance.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
The engine series is elegant: it reuses the existing openssl bintool and</d=
iv>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
keeps the DTS interface minimal. For a straightforward RSA + PKCS#11 use</d=
iv>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
case it works well.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
However it has three issues I'd flag:</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<ol start=3D"1" style=3D"margin-top: 0px; margin-bottom: 0px; list-style-ty=
pe: decimal;" data-editing-info=3D"{&quot;applyListStyleFromLevel&quot;:fal=
se,&quot;orderedStyleType&quot;:1}">
<li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, C=
alibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); margin=
-top: 0px; margin-bottom: 0px;">
<div class=3D"elementToProof" role=3D"presentation">openssl dgst -engine is=
 deprecated since OpenSSL 3.0. The test already</div>
<div class=3D"elementToProof" role=3D"presentation">skips when libengine-pk=
cs11-openssl is not installed, which is a legacy</div>
<div class=3D"elementToProof" role=3D"presentation">package. The forward-co=
mpatible path in OpenSSL 3.x is the provider API,</div>
<div role=3D"presentation">which works differently. Building new features o=
n the engine path means</div>
<div class=3D"elementToProof" role=3D"presentation">a future migration.</di=
v>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); m=
argin-top: 0px; margin-bottom: 0px;">
<div class=3D"elementToProof" role=3D"presentation">ECDSA is not covered. O=
ur use case requires ecdsa256/384 support; the</div>
<div role=3D"presentation">engine series only checks RSAS[] for signature s=
ize.</div>
</li><li style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServi=
ce, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0); m=
argin-top: 0px; margin-bottom: 0px;">
<div role=3D"presentation">PIN security: the pkcs11 engine retrieves the PI=
N from PKCS11_PIN or</div>
<div role=3D"presentation">from a pin-value=3D attribute embedded in the UR=
I. Both are visible in</div>
<div role=3D"presentation">the process environment or the key-name DT prope=
rty. Our series passes</div>
<div class=3D"elementToProof" role=3D"presentation">the PIN exclusively via=
 a dedicated environment variable</div>
<div class=3D"elementToProof" role=3D"presentation">(BINMAN_PKCS11_PIN) to =
pkcs11-tool --pin env:VAR, so it never appears</div>
<div class=3D"elementToProof" role=3D"presentation">on the command line or =
in the DTS.</div>
</li></ol>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
If the community prefers the OpenSSL path, I'd suggest targeting the</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
provider API instead of the engine API =97 that would be a solid,</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
future-proof foundation.</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
What is the maintainer's preference?</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<hr style=3D"display: inline-block; width: 98%;">
<div id=3D"divRplyFwdMsg">
<div style=3D"direction: ltr; font-family: Calibri, sans-serif; font-size: =
11pt; color: rgb(0, 0, 0);">
<b>De :</b> David Lechner &lt;dlechner@baylibre.com&gt;<br>
<b>Envoy=E9 :</b> mardi 1 d=E9cembre 2026 23:11<br>
<b>=C0 :</b> Yan WANG &lt;yan.wang@softathome.com&gt;<br>
<b>Cc&nbsp;:</b> sjg@chromium.org &lt;sjg@chromium.org&gt;; alpernebiyasak@=
gmail.com &lt;alpernebiyasak@gmail.com&gt;; trini@konsulko.com &lt;trini@ko=
nsulko.com&gt;; alchark@flipper.net &lt;alchark@flipper.net&gt;; Paul HENRY=
S (EXT) &lt;paul.henrys_ext@softathome.com&gt;; Philippe REYNES &lt;philipp=
e.reynes@softathome.com&gt;;
 marex@nabladev.com &lt;marex@nabladev.com&gt;; raymondmaoca@gmail.com &lt;=
raymondmaoca@gmail.com&gt;; u-boot@lists.u-boot-project.org &lt;u-boot@list=
s.u-boot-project.org&gt;<br>
<b>Objet :</b> Re: [PATCH v3 0/4 RESEND] binman: Add HSM signing support to=
 pre-load entry type</div>
<div style=3D"direction: ltr;">&nbsp;</div>
</div>
<div style=3D"font-size: 11pt;">[Vous ne recevez pas souvent de courriers d=
e dlechner@baylibre.com. D=E9couvrez pourquoi ceci est important =E0
<a href=3D"https://aka.ms/LearnAboutSenderIdentification" id=3D"OWA242cf258=
-d823-6dc8-fd73-3f801744cc5c" class=3D"OWAAutoLink" data-auth=3D"NotApplica=
ble">
https://aka.ms/LearnAboutSenderIdentification</a> ]<br>
<br>
This Mail comes from Outside of SoftAtHome: Do not answer, click links or o=
pen attachments unless you recognize the sender and know the content is saf=
e.<br>
<br>
On 2026-11-17 10:53 +0100, yan wang wrote:<br>
&gt; The pre-load entry type currently only supports signing with a key<br>
&gt; file on disk. This series lets it sign through a Hardware Security<br>
&gt; Module (HSM) using PKCS#11, so that the private key never has to<br>
&gt; leave the token.<br>
<br>
I just noticed that we have another series that is adding signing support v=
ia an<br>
OpenSSL engine [1]. There is an engine for PKCS#11. Could we use that inste=
ad of<br>
adding PKCS#11 signing through pkcs11-tool?<br>
<br>
[1]: <a href=3D"https://lore.kernel.org/u-boot/20261012101054.2104707-1-lor=
enz@sigma-star.at/" id=3D"OWAd98dbb5c-f35c-49ca-853e-2df02f56f991" class=3D=
"OWAAutoLink" data-auth=3D"NotApplicable">
https://fra01.safelinks.protection.outlook.com/?url=3Dhttps%3A%2F%2Flore.ke=
rnel.org%2Fu-boot%2F20261012101054.2104707-1-lorenz%40sigma-star.at%2F&amp;=
data=3D05%7C02%7Cyan.wang%40softathome.com%7C2717bd4dd3df4ec6dcf508df4ff821=
48%7Caa10e044e4054c10835336b4d0cce511%7C0%7C0%7C639317599273638276%7CUnknow=
n%7CTWFpbGZsb3d8eyJFbXB0eU1hcGkiOnRydWUsIlYiOiIwLjAuMDAwMCIsIlAiOiJXaW4zMiI=
sIkFOIjoiTWFpbCIsIldUIjoyfQ%3D%3D%7C0%7C%7C%7C&amp;sdata=3DpiC24wbDEg6XoGsL=
%2BSDZddTDocKUOXFVGHr%2FsFkPDto%3D&amp;reserved=3D0</a><br>
<br>
--<br>
David Lechner &lt;dlechner@baylibre.com&gt;</div>
-- This message and any attachments herein are, unless otherwise stated, co=
nfidential, intended solely for the addressees and are SoftAtHome=92s owner=
ship. Any unauthorized use, reproduction or dissemination is prohibited unl=
ess formaly agreed beforehand by the
 sender. If you are not the intended addressee of this message, please imme=
diately delete it and all its attachments from your computer system and not=
ify the sender. SoftAtHome reserves the right to monitor all email communic=
ations through its networks. Any
 views or opinions presented are solely those of its author and do not nece=
ssarily represent those of SoftAtHome. The internet cannot guarantee the in=
tegrity of this message. SoftAtHome not shall be liable for the message if =
altered, changed or falsified. While
 we take all reasonable precautions to ensure that viruses are not transmit=
ted via emails, we recommend that you take your own measures to prevent vir=
uses from entering your computer system. SoftAtHome is a French Soci=E9t=E9=
 Anonyme with a Board of Directors,
 having a capital of 6 450 699 Euros having its registered office located a=
t 9-11 rue du d=E9barcad=E8re =96 92700 =96 Colombes =96 France =96 Tel + 3=
3 (0)1 57 66 88 88 =96 Fax + 33 (0)1 57 66 88 89 - RCS Nanterre B 500 440 8=
13 =96 Intra-Community VAT: FR 04500440813 -- Ce
 message et toutes les pi=E8ces jointes qui y sont incluses sont, sauf indi=
cation contraire, confidentiels, destin=E9s uniquement aux destinataires et=
 sont la propri=E9t=E9 de SoftAtHome. Toute utilisation non autoris=E9e, re=
production ou diffusion est interdite, sauf
 accord formel pr=E9alable de l'exp=E9diteur. Si vous n'=EAtes pas le desti=
nataire pr=E9vu de ce message, veuillez le supprimer imm=E9diatement ainsi =
que toutes ses pi=E8ces jointes de votre syst=E8me informatique et en infor=
mer l'exp=E9diteur. SoftAtHome se r=E9serve le droit
 de surveiller toutes les communications par e-mail via ses r=E9seaux. Les =
opinions exprim=E9es dans ce message sont celles de leur auteur et ne repr=
=E9sentent pas n=E9cessairement celles de SoftAtHome. L=92Internet ne perme=
ttant pas d=92assurer l=92int=E9grit=E9 de ce message,
 SoftAtHome d=E9cline toute responsabilit=E9 =E0 ce titre, dans l=92hypoth=
=E8se o=F9 il aurait =E9t=E9 alt=E9r=E9, d=E9form=E9 ou falsifi=E9. Par ail=
leurs et malgr=E9 toutes les pr=E9cautions prises pour =E9viter la pr=E9sen=
ce de virus dans nos envois, nous vous recommandons de prendre, de
 votre c=F4t=E9, les mesures permettant d'assurer la non-introduction de vi=
rus dans votre syst=E8me informatique. SoftAtHome est une Soci=E9t=E9 Anony=
me fran=E7aise =E0 Conseil d=92Administration ayant un capital de 6 450 699=
 euros, dont le si=E8ge social est situ=E9 au 9-11 rue
 du d=E9barcad=E8re - 92700 - Colombes - France - Tel + 33 (0)1 57 66 88 88=
 - Fax + 33 (0)1 57 66 88 89 RCS Nanterre B 500 440 813 - TVA intracommunau=
taire : FR 04500440813
</body>
</html>

--_000_MR0P264MB73893D74737596437291AECEE64D2MR0P264MB7389FRAP_--
