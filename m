Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2E7606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 07:01:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YqVg6Mc8;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=m9aIhzeP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 529BB40609;
	Mon, 28 Dec 2026 07:01:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jGB8slSs1wv4; Mon, 28 Dec 2026 07:01:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4A2A940511
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798441271;
	b=c3rDvrmVoAprLUgAfXIHYnhiO3jkHn4gaHEfk7IQcQXMzyLNAs1VMQobBNPePB3QzjzG
	 ALdiWZDOyineBedKQnCQogDs+pDhbJ52/CU39tgg9hdyU5MEfT5Lq23OiPT+LiFWn4De/
	 5W+pJXxM62qrQX/kas+6lrxB1KInazoyPHv9KzX1Ob3cBdc2h1589ZZzJEPc4OOhqv92w
	 +inTKPAOUL+iZElXFqp3b0X6KPpY9eLNlY3EyptiT8nQCog0Da1vFZgPW8qRHPfyjFbI0
	 Tpgf5/q7P+DCEBRRiqmlJvukgs5wyftC7ep4Qs9okuEiKqOB+jdjbJNsKyeYgaPO9pg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798441271;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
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
	bh=ErSZRx5b7I7Ahwv8qk+0/IdCrXf8NOUY6Yimefwq1lw=;
	b=q5Sd2+2z3I8yaebfPRpkUt2Tcsj8sqOx55xCCE/b/p6FJcgKQgPP1elj+QhLUF2x2g+d
	 Hws1sXkzoSKKEEDbR8NExZx0pUBMKhJUpB9terOGbfAP4EpeJnabjR//UbWRWvDrcxE2F
	 f+G/Suwfxfe99AeT3zFw3iLRMg+uA0Tc7WtQ8jVkq3o5UIM2cTOTiIKpiMHoSETwKucq1
	 X/sGWM2xOrJB4W9JU0yMHlp1OX7b/Uw+n1RoyRS9TFfWLjZN7l+lmWtrW26QrJ6rr0y4n
	 BKiMrUME30jSjlBN+xYTJ6RgWRPdaHLftVj9DOPYXsRqhEQeBI/l8iLuRd23VmEdeLQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798441271;
	bh=ErSZRx5b7I7Ahwv8qk+0/IdCrXf8NOUY6Yimefwq1lw=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YqVg6Mc8hC6gV0nEn3Coar4+90qOtrmMFnY6jteLnwFlWipwKEZZsJ0eg7BEAQbin
	 z0U8aGMsFLJq5EMeZXerBhCDmzx25+TjVvzBrbCc/7Fb7Hygmhe0MUs2WTpxzc+4zU
	 8Aiei9MLOrFY4KCncVZqZ243YMgNp0A1JOk8aItWlnOaKRo9QDgSITW/3mE1vBA5r5
	 zgF8o10oj3x6eEq703eTxuxJNNO0d3Xds9kGqqtyQ5l2gehw1H/0JKsFsxDWmio7dE
	 WryxyzVvuG4HB2ae7DBESt+YxkaNeRFzBVcwYrTRWgzlLD/lL9RQJ/y1ir0pXeYpxe
	 DsnRlvpjNLisg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4A2A940511;
	Mon, 28 Dec 2026 07:01:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 23C727AA
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 07:01:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 097AC60640
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 07:01:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XuatMmJSVtPs for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 07:01:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5E38D6062A
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c10d::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c10d::3;
 helo=sn4pr0501cu005.outbound.protection.outlook.com;
 envelope-from=pranav.vinaytilak@amd.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256
 header.s=selector1 header.b=m9aIhzeP
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c10d::3])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5E38D6062A
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 07:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ErSZRx5b7I7Ahwv8qk+0/IdCrXf8NOUY6Yimefwq1lw=;
 b=m9aIhzeP1fbw+9Phb6fxRi7/rU9aJL4k0/j2mPWvTU38iUeEkBV5HPG5gRnShShK2hUli/c4ncT0RQh9srPCaUCSIwzU7AbYv1jZ7PSv9/b8pQMuQEbI6OeonFL5SX/XYUq9o2ojW7OlxEA+itV4ljr0H+F5Qi3us+MTbcNQYA8=
Received: from FT1PR12MB180078.namprd12.prod.outlook.com
 (2603:10b6:170:1f::13) by PH7PR12MB8013.namprd12.prod.outlook.com
 (2603:10b6:510:27c::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 07:01:01 +0000
Received: from FT1PR12MB180078.namprd12.prod.outlook.com
 ([fe80::9d1b:f942:c5de:6dd4]) by FT1PR12MB180078.namprd12.prod.outlook.com
 ([fe80::9d1b:f942:c5de:6dd4%3]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 07:01:01 +0000
From: "Vinay Tilak, Pranav" <Pranav.VinayTilak@amd.com>
To: Tom Rini <trini@konsulko.com>
CC: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>,
 "Simek, Michal" <michal.simek@amd.com>, "git (AMD-Xilinx)" <git@amd.com>,
 "Begari, Padmarao" <Padmarao.Begari@amd.com>, Randolph Sapp <rs@ti.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, David Lechner
 <dlechner@baylibre.com>, Jonas Karlman <jonas@kwiboo.se>, Svyatoslav Ryhel
 <clamor95@gmail.com>
Subject: RE: [PATCH] boot: image-fdt: Skip FDT regions that are already
 reserved
Thread-Topic: [PATCH] boot: image-fdt: Skip FDT regions that are already
 reserved
Thread-Index: AQHdhgQktJlOMWMqykeN64iFWwFsm7drNFAAgAbrfXA=
Date: Mon, 28 Dec 2026 07:01:01 +0000
Message-ID: <FT1PR12MB180078388B4284EDAF50988329FB22A@FT1PR12MB180078.namprd12.prod.outlook.com>
References: <20261207043253.254780-1-pranav.vinaytilak@amd.com>
 <20261223205708.GA1601131@bill-the-cat>
In-Reply-To: <20261223205708.GA1601131@bill-the-cat>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-28T06:58:26.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: FT1PR12MB180078:EE_|PH7PR12MB8013:EE_
x-ms-office365-filtering-correlation-id: 7cf2abc5-c074-40c3-d293-08df64b054fb
x-ld-processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261022115727099003|261021121427099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|261102123227099003|261009223027099003|6133799003|5023799004|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: S3WOZi8j/DgZ0ldTe6wRZF7XujRo+7aGJmxkgFdla5Dsh9kMggoCWNkV1bvhD9csK3cf2yMUu/XUwM6o5GfzniPn6bQlP0KGd40RznIFkrRNebo7nJB7m/N0AJZF8afy8JAB1wZ98XBLPRQMa0A7h/ubTkOVy1mYxtlZc/VVbQsYUE6+CpQ0RT/hYDKeBsW7ZfIjdReB+6G85GX5BeAx/rtjAsGTWN1NSKj4FKC6a1BpCcrhOa/ONb/2AB+jjLqSqtImIVQY7sZxfqmZeJrWTQQ9m6ccm4ZnLsG4HXALbIU2mMy4JJIHmbJYcvmglM9ItJZTGM72AqSedJrAPEO9Fkq8fEFMrJopR5DYO6QJ7tv4A1Mq5X/dArtTt3v9nrIszfUwdkgpyZkGors85tCQlSVCUQv87TD8k0kMdg58YCEgfpbdJYHBQo6C0h0+vSRw7r89aETG0r4RPC0aIQADxZf5oiqVAh0tlkw5vMR624XIcPaRp+0AL9U/L/JBZEsj0i88YUPR0JUweX5BQZFSJ2KH5vijcBv3ZvOyi/WEKPqRBfJK3o+jZV24eW6TSmP+A0RhfowkE/WgYvbeyLc/fs14QqpmtPZAXXi4jHz597TKOe9VIOWTtF7JS8P/ZeEPLKiG073ty6FDRtYO3eHcO27Ij/96UCORdDAOFbzZY2E=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR12MB180078.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261022115727099003)(261021121427099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261102123227099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?iihIc/CRVdtF4JF1NkXuzAD38DVml/VF/fP1ziwSd0hdahiGAAn6ioh18zv9?=
 =?us-ascii?Q?qIejw6jdsl+w8X28OgB25+0iAKGNGn6z28Wo606Ub7/9B5sEy4kX1bH8UMp1?=
 =?us-ascii?Q?k7Qqn1TsdF1hVKdfCqCBWPUPncxs9QjwPmTfzCVI476Itj6/VUWJwov4MozS?=
 =?us-ascii?Q?Wxi2l6CEwXfR+nAiD9d5HB5sPozCgeO7prSCuHMP/NUgf5pN354SGh3ydwn4?=
 =?us-ascii?Q?o3+iGJgJOFdvZdc40+Izub84xHmo380uKn7t6y/dQOTowlCT7nqEaII5oxC4?=
 =?us-ascii?Q?LF3sv/8nkGxIYN+9/CSmWUiU2Yeg1vRoEH1KYlhmGhco/gHneY5QEjev9dQm?=
 =?us-ascii?Q?ReZI08L2EBkXBjW5OZGrXZqQukWNG6o4yxjwmgoR+nBd5jX6MWjrfMRCuwdf?=
 =?us-ascii?Q?QXAI6U7OaKxdk0a910sTqV118mmdojiCAMe9QTsb7fawTuUs3JWBI8ye1VGl?=
 =?us-ascii?Q?DMD7e19+oG6FoOXrCsCWi+MbXP4AcAP6YCGZRcbmAGH8P3FNZgNhqlTytzqh?=
 =?us-ascii?Q?EInxzrKbOAQtNBVJfaDQXAL+pzMInecTgP7jRYxV0yq20y+eR610spPJ2AA0?=
 =?us-ascii?Q?nPnREBsjDsr6PBd1EvybJueX+mpEmWWOPvkm0VvMzehGgVOLkedMbeWcD5l2?=
 =?us-ascii?Q?VjsfHIhkRdt05uJ0kM+82YOnjGkrWUEDnSkvolKypAwKNJAUhly/zoUKR+sX?=
 =?us-ascii?Q?5nuHXeg52euvhtKg8hUme+A1eBIDJI4DKJiwW3cM/uSZn15Zb0tRlVan4T1h?=
 =?us-ascii?Q?EWhWuKGaoRcPEFrRNj3BJKELh98xQj2amwAvy4GZ8Cr43+TqXiiKCuIKP0hU?=
 =?us-ascii?Q?TjAf/n2WUWyh2iEbJPy1fVRUqPpTrV8umG2t+fZFtN+R+ilfvQwen1+blOx0?=
 =?us-ascii?Q?UatRen/AsQehWIXFJuOnBXTGGcnl2QziqYipUYPUp3xFU6JzJgY4dSvwFUV5?=
 =?us-ascii?Q?+UzsHm9CTC1XzkfzxZPGHY+zy7NOkMuvK1uT4VtM7Xj7lUl+/762GaGhIbDo?=
 =?us-ascii?Q?b+O3qetDXRo0VEGoVyEYE6/78zWN5R7H477FxVORNJKplFKQYnFSi2/FEESC?=
 =?us-ascii?Q?BSANR/fPJ69nHNaAIJ7OByioGBUplI824L/OrxtsOmx4WWw3ngrRzhmU1Rsq?=
 =?us-ascii?Q?S+dOtJIvWLuqNzTkixewn/OIdvKOZ7CHPAoIWZkhF28emgWYU2+SfQa2MVs8?=
 =?us-ascii?Q?o2wbM4FiX24LLlhqb6ICi7uo9P5fEHyr0NUNFR/SrMZBSDWnBZGrrLc2RO/N?=
 =?us-ascii?Q?NrEk5wCVNqr1uzYiKDzbhlgn4w8m0Jl8S7urnS8dfcnT1rvwji+BfSHgdJl1?=
 =?us-ascii?Q?pfLkGTbAViXqVc3OMMHl84ix7ReKCLPE5qhumTNQxwTFmBfOXztvWcMXf0Su?=
 =?us-ascii?Q?/WH7JTdgJiDeeqjErDouTMXI8IB9mw7o7coEqxL0xd/ViILs0kNEsb0ZLkqD?=
 =?us-ascii?Q?z8ol4iFAci3pmnT28e9v3pdQN9MttkW3TF4sV6Jr+NisTjY3DqLxUKqik/Nt?=
 =?us-ascii?Q?S7ojSDekUmH3rdBRbxR+2RKETZee7mwkGOsPcheRpgMO8KCqXEfGwbPeklIc?=
 =?us-ascii?Q?kBD/JFoephdQ9kbqVQlSc7q0xJ9ycL2YkME+NEco/o0Niz7ZdQagd4kbCHGP?=
 =?us-ascii?Q?FhDiQS+cW9TTuQpnyr2d4w8i2ZfFsGIoSlXzzKDKkOQFRrY7szYHY3uggCUk?=
 =?us-ascii?Q?FE72JIqpNKw5AATE6GKy5k9m4W2uGvoKBmKcI1UJd0xkn3lV?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: FT1PR12MB180078.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cf2abc5-c074-40c3-d293-08df64b054fb
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 07:01:01.2140 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2VZU6zrx/DohlTW3sMul96plwNEHie4rFL4WvSNavLi6lBJBNzCOWsgvefAz01LqupwiE5htZ8yK7dSio3deAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB8013
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Public

Hi Tom,

> From: Tom Rini <trini@konsulko.com>
> Sent: Thursday, December 24, 2026 2:27 AM
> To: Vinay Tilak, Pranav <Pranav.VinayTilak@amd.com>
> Cc: u-boot@lists.u-boot-project.org; Simek, Michal
> <michal.simek@amd.com>; git (AMD-Xilinx) <git@amd.com>; Begari,
> Padmarao <Padmarao.Begari@amd.com>; Randolph Sapp <rs@ti.com>; Ilias
> Apalodimas <ilias.apalodimas@linaro.org>; David Lechner
> <dlechner@baylibre.com>; Jonas Karlman <jonas@kwiboo.se>; Svyatoslav
> Ryhel <clamor95@gmail.com>
> Subject: Re: [PATCH] boot: image-fdt: Skip FDT regions that are already
> reserved
>
> On Mon, Dec 07, 2026 at 10:02:31AM +0530, Pranav Tilak wrote:
>
> > lmb_init() already reserves the memory regions described by the
> > control FDT. When booti or bootm is invoked with $fdtcontroladdr, the
> > same FDT is processed again and its regions are reserved a second
> > time. This causes lmb_alloc_mem() to return -EEXIST, and an error is
> > printed for every region.
> >
> > Add lmb_is_range_fully_reserved(), which returns true when one
> > reserved region covers the whole range and has exactly the given
> > flags, and use it to skip a region that is already reserved.
> > A different FDT still replaces the previous reservations, while
> > genuine reservation conflicts continue to be reported as errors.
> >
> > Fixes: 623f6c5b6ab7 ("boot: image-fdt: free old dtb reservations")
> > Signed-off-by: Pranav Tilak <pranav.vinaytilak@amd.com>
>
> Solving the problem like this leads to test failures which also need to b=
e
> addressed:
> https://git.u-boot-project.org/u-boot/u-boot/-/jobs/185407

Sure, I will update test_boot_fdt_add_mem_rsv_regions() to reflect the new =
behaviour in v2.

>
> --
> Tom

Thanks,
Pranav Tilak
