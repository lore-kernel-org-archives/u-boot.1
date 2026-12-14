Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4400606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 04:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=gCOG/R4a;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=OUsc9R9T
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 784C340748;
	Mon, 14 Dec 2026 04:17:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id stJPDtRzV_0C; Mon, 14 Dec 2026 04:17:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B762040A8F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797221843;
	b=D/t10YECRoJwJ0ggOtKnooQxuGCsjjQ9pb7fTKUGj0bv6oApVkBSGuvkfWJJjgAPzqwd
	 g/1isSQsu5C1U1yqR5ElJUVUzEdjek/x2meP2XhqS+I5sy6osss2A10QbT1xZrbynSqJa
	 RTUibjcamxsP0GgcphHk15mZk5uxZz4eAEs8F+SxYn/rV4ikEuj49ISS4rhRiLpyCb92g
	 L+PxnBuss2yyVWyX6EtqMsxqNoAQe8qd2WZ1aVtTnq+faurwqMGRTAfDyKpY0w8dC5am+
	 FNcmC+Gk+bl0eipAtyXa5s5I7OqILfDopwE0+j1dV1fAseYKNr7zFsLuwjIsXIhmXqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797221843;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-atpmessageproperties:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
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
	bh=jlqmbb9p3nGNp8yOgDfsjUKeV/Cnv7w8YyYJXXaKRIU=;
	b=GzhXJhwzohN7WdryWyUhHhMzB3/TEiiDCXuplr5ZQFoO4OAxVbNYdbXZmFToG0VuQnfP
	 N89D25NIJPcVfsYruUCGldrNl7QYg17bRJCRPt+v7dnGgWm9JAEhkneMojeFnZUojpD83
	 fslMKX6jpEOcBloTsr34w8DPuaTPROhglHJ8uY5JuyHBfW4ib5XsJoCK8P6hGTSLeVKTq
	 LbSz405k9eXsSqsX2i7RJTVMrq1bnALbmA7FGG6rwTY/QQ5m+A3/4jZz5G5ryZD2T5I1o
	 a94SJ4itfTXu8X0ptHft0cwpDacnXjlax+ebsmx7SPAEZYzm+/5UtiZK48P14C/9N0w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797221843;
	bh=jlqmbb9p3nGNp8yOgDfsjUKeV/Cnv7w8YyYJXXaKRIU=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gCOG/R4aVrwn7QdysrSndAPIsi07xvNvb9ZfyTu2GroSflT1iMz3HPvqTOX4D3fNw
	 YWnZZqsUqj3OmspquIBIOKr3WWakJ1iZFZRpznJVeSB34z7FyoDMsbXZk+ob0zsPeD
	 HcDaBDLo8qRzBF4LPyUWfmD1uQyOdgQDfZMpATs5A3XpEkfIVfKjm8FAYX9MdscyCK
	 pLoTFXuIj8vAAFblEyKSAPGG0rLT2DTCeIPNx62QETeBkNXgonfGogA/HZuX4nn1ZE
	 oRA+7AyfACguQkvSle0ZYC6YOdje5v1bM0qlCJH92f0SdPxxMPf8clDLO6ocMgWfkY
	 2kUL2num7Okrg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B762040A8F;
	Mon, 14 Dec 2026 04:17:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 42FBA111
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 04:17:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 33F3D40087
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 04:17:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mOwDLeubK5B1 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 04:17:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 980754007C
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c001::2"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c001::2;
 helo=sj2pr03cu001.outbound.protection.outlook.com;
 envelope-from=alif.zakuan.yuslaimi@altera.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256
 header.s=selector2 header.b=OUsc9R9T
Received: from SJ2PR03CU001.outbound.protection.outlook.com
 (mail-westusazlp170120002.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c001::2])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 980754007C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 04:17:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jlqmbb9p3nGNp8yOgDfsjUKeV/Cnv7w8YyYJXXaKRIU=;
 b=OUsc9R9TZeZxw1B4GD8J4nNppJaXnDLgXI5UrXXMkKrH1oJ0uJIVeYc4UpVTEFKv3MZamW6xydJGasde9IcK7WfHqMMaFgB1fL3DTU8aPhM+9p9W2Nh2cb2iM81CbWr84RBxKpZrpSr7u7f+CNHSagcFexsEi/29IJFroB6ZQA6Erc1A0bgGKYMdi7zaMLqDgtUC/uU/kwypkr3rHURRsUFQYYXER2c1WR/iAsNe4j+ONdvunn2tHFNX40REGaKtmQ02Iaj2hzt/+BkFVyK7Lyj434R4mMLBn77IwsOetIhgyYH2cKDesgDYTKDt8t0040LVOtnVKtuxyeDCJfoAkg==
Received: from SN7PR03MB7058.namprd03.prod.outlook.com (2603:10b6:806:353::9)
 by DS3PR03MB547853.namprd03.prod.outlook.com (2603:10b6:8:43e::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 04:17:17 +0000
Received: from SN7PR03MB7058.namprd03.prod.outlook.com
 ([fe80::9fcd:a05f:34ec:e3c6]) by SN7PR03MB7058.namprd03.prod.outlook.com
 ([fe80::9fcd:a05f:34ec:e3c6%6]) with mapi id 15.21.0709.005; Mon, 14 Dec 2026
 04:17:17 +0000
From: Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>
To: Marek Vasut <marek.vasut@mailbox.org>, U-Boot Mailing List
 <u-boot@lists.u-boot-project.org>
CC: Dinh Nguyen <dinguyen@kernel.org>, Marek Vasut
 <marek.vasut+socfpga@mailbox.org>, Simon Goldschmidt
 <simon.k.r.goldschmidt@gmail.com>, Tien Fong Chee
 <tien.fong.chee@altera.com>, Tom Rini <trini@konsulko.com>
Subject: RE: [PATCH 1/2] MAINTAINERS: stratix10-socdk: add myself as maintainer
Thread-Topic: [PATCH 1/2] MAINTAINERS: stratix10-socdk: add myself as
 maintainer
Thread-Index: AQHdhttQS920iyvf/EGP9XfUQdeETrdV6LcAgAYNVuA=
Date: Mon, 14 Dec 2026 04:17:17 +0000
Message-ID: <SN7PR03MB705874465E76699A97AB8A34AD502@SN7PR03MB7058.namprd03.prod.outlook.com>
References: <20261208061343.27725-1-alif.zakuan.yuslaimi@altera.com>
 <20261208061343.27725-2-alif.zakuan.yuslaimi@altera.com>
 <f108ac0c-4daa-4418-a6a2-66f523ab4030@mailbox.org>
In-Reply-To: <f108ac0c-4daa-4418-a6a2-66f523ab4030@mailbox.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Enabled=True;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_SiteId=fbd72e03-d4a5-4110-adce-614d51f2077a;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_SetDate=2026-12-14T04:16:25.0000000Z;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Name=Confidential;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_ContentBits=3;
 MSIP_Label_43f0520e-0011-44d3-b6f7-0e705cf4078b_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SN7PR03MB7058:EE_|DS3PR03MB547853:EE_
x-ms-office365-filtering-correlation-id: 9da3ea10-4488-4011-a2d9-08df599923c0
x-ms-exchange-atpmessageproperties: SA
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|55112099003|38070700021|10067099003|261021121427099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: UoQzp+7KBgSYqAj29aAoClgtRPw3vtsa8BD7ZEXp3eswdfUONeu5JM86nP+BrwnAbX5DzZqXAPv66mR+6NQo6qZ6hujuN1/HnLB4x9H0CN+LRbxtu6qCjfJBO8zl4a00eWRz9226sEYHGvCMPUx8S7uzTUY0JOv8JAws3qz4ahoK8cwm1DF9kHraPiE10Mn0Mdr2hK4mey9J4oO5hR7zW28/EgfY9xLU2aSv1Pe26cXlWfg03QOiEhDi3rwpJpq6mnHbdN2gH3SeeY7qRMZrB65eTdb3D5GiqOH+h/qhz0DL9RM7z+f/JsFuezW2auXyuVp9wyOcsTw2UB6sT2cB4NU2JYKc9PRTX2a43ZJfYKxRFYkg5YSvjZZj0qv0x7V87M6I2oBdHkL7bM295TBOIB23VDXyxRu0FtgGNiu23A6j9ooOjoiZZaF2QDgFtWavo6bmIJhqYtCqdhS4AJHEwxZnhFsEISfkczT0n4i/QJ0rrjLYHDwkH3r8/mf4g/nJlzPDxqqTEhc8tn3VMmjWB38OetovuxoiKl4kwheulgS0r+yWY7vPWzVOoBjPb3JgGwyPW2ChklqSKF/s0khA/5rLoD6ZuCpQEb8G7HJM1H+z8phq8qsz08W5rHt5GDBO0HIz5TNAX5spGNFmh1xHxp8alC+k6D36wP5yiCDVMuhEy+CbvLFSdesojggK38vqNIS9eikx01iIVKpPZCOls/aUBfkKSXYZxJunUGdnJU0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SN7PR03MB7058.namprd03.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(55112099003)(38070700021)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SWZSdnhoNVVxQzltUFNFaTNwbjhDeVZETUNyNjNwRFAwSzhVMlczcGdIOXhz?=
 =?utf-8?B?VS9Zc0hTM1Y0cERvOUsxQkVNQ2ZJc2ZCeXM0eVl1bmRlNjdKaFJ2NGtRUnJu?=
 =?utf-8?B?OHdHZFJJblh3dWt5NmxjUFRjR2lLK3FpMkJtRGVsVTc0d1lmRC9GVWNmUloz?=
 =?utf-8?B?MzcwbW5udXNsTVZ4YlkwT245emRXRTNTcnlLVXRRbU5DVGNrM1JaNEZCK2NP?=
 =?utf-8?B?QlJQMElNa2JRWEtvN3ZOdEZHcTJqNDdybUkrMkozeTZyTTlHNk5qcXBvNkJk?=
 =?utf-8?B?MU14K3pvdWh6c1habU16bEhaYjl3TC9RY2wvbXI3QlRzeHVYV09YeEhBWU9N?=
 =?utf-8?B?Wm5Rc1ROT1NQeWxxblhmTFNiMU5naGpjNVliODFaNGlKWWJwNFAvRFIrc0hC?=
 =?utf-8?B?K2dNWWpBMk9oY0dIKzhzcmhyZnc4L0cwaUVxcDhDR0xLTVlBV2NXb3VnRDJS?=
 =?utf-8?B?dUcwRkhFZ2YyeG5raGszcDd2cFlYVDB1TGFZTFBiSVViRnlXUFB6elk2bDBl?=
 =?utf-8?B?VVlYRUJTV284NXdjcU45TUlDQkN1V1Q0eVBOZzdDUHFNNnBHOTJoYk5qWW51?=
 =?utf-8?B?K1pqbnQwYUYzRXFNZnJUMmZjZW1VMm52TkFpU1kveFErNkhCaXNvSVN1ZVE5?=
 =?utf-8?B?akxOems0b285cWZ1L1lnQ210WE53dmllNkVJY2tpd3BheGF6QUtxdjA1TG9s?=
 =?utf-8?B?cWQ0R0J2NWVjRE05YTg0Q1NOMFJJdW0rOXVpdEx1eS93SnZlb1B3c2NkNG0v?=
 =?utf-8?B?QUtVNkZaMlJRSkkzMkZ4RlRWTHNSYmlsZkxUK0VnZkJidmowNWJzM042QjZG?=
 =?utf-8?B?TStnc2M3M2p4cEhxRkx6OWd6RTN1ZFFVeGk0bWU5b29kbW9iQXdCalNHRmRv?=
 =?utf-8?B?NFAxbnBobFdrWnRNeXdtUTVXTnh2VGRsQnVadGFjcDgwdU9ORkEyK2hGTHla?=
 =?utf-8?B?cEloSmV4YjArY3lCRlJnWnREQXNzU0NoeFZtOHhSN1ZpVXdGY0o2WmhmaFVN?=
 =?utf-8?B?VzFZVjVQczlwOUwyL3Q2YkZnTlVsY0tTbHpITkVyNmtTK09KT3FQUE1IcFhS?=
 =?utf-8?B?V1NONE1nUkl5MThOU2kwaSsrYk1HRWp3VFU5NFc4a1RSVDBiNGpxaldKMEU0?=
 =?utf-8?B?NXVMbkc1Z0hUNHcyaFdOblVORlh6dTR5azkyeURkUnF1dWx3RllpajlKc0kw?=
 =?utf-8?B?ajh0SXpxY3BKMXZBVTVuQy9DaEZxODN1dXlRdnRPcHpqUTR3UW42SkRnbzls?=
 =?utf-8?B?cVgrZERVUzBtYnJDL08rTllQRjRBY2pWUkNYQkViQ1JKdTlMYWZvLzI3eUZD?=
 =?utf-8?B?ZitkZjF3aXNYdTFWbWhWT3cydnltMDVJZDN0bDdYbTIrNkxEVTBNdFhYRnly?=
 =?utf-8?B?cjZWbms0R3ZtQ25QREQ0d2Y3eEtBKzhJYjJ5YldWK0hhQmUxb0U5ejdDbm9r?=
 =?utf-8?B?MHo3cVFBNzUzdW40R2ZNOFBSMTRja2NXaG5xVVdZS0xOcXBvRzZVVlFYbEUr?=
 =?utf-8?B?a0V4NHJEUkw5ZVU3Q0p6bkd1ZzUwRUw5QW53Wi9ZUmVPYlJKNFVqRDY1b05O?=
 =?utf-8?B?c3pnNjU4Rk5qclBUcU0vV3VDNy9XZ3Z2QzZnaThUS0d4NE41TUwrb2N3WXBB?=
 =?utf-8?B?dnpXVEh6WmkyWlNreDV2bWthVlE3UXZjN1RZaHhlUHZTYnpDUHNpckJLM2VK?=
 =?utf-8?B?OW9maUlpUlhDNE1tdGZReFgvNDA1Ri9LRTdqS0JvL0YyL09GRjNEZGtpTUx1?=
 =?utf-8?B?NTArYjlubmFtZmZIOWlVMVM5UVFHZXVWeHB6WUJkenJ1WmRRTU13WEIrNmFr?=
 =?utf-8?B?TU94YVNXWjh1UVhabDc4ai9zL2JoVWRGVmszczg2MWYzN1BaTVVHYU1Qd2tY?=
 =?utf-8?B?QzE0bUlBZy9ZSldIN3dWMWx4YUZyNlh3VlhMUVlrK245MTMyMG9TUkVyM0xU?=
 =?utf-8?B?U2xpeStsWEJQTkFlWTQ3Q3BWRjV0K1JkdERFbjg1enBwUFJ0MVM2TzluR3Bx?=
 =?utf-8?B?ZkVaWHdqMUJTUHBEcktqMDBlOWhEQy82U0hUaGNpTElvNVFhSGc1NzB0T1hZ?=
 =?utf-8?B?b3JwV0F4dW5hNDJ3bityVEZqTUFacWRDaW1IU1lVdXBnekdxamgraHU4aTA0?=
 =?utf-8?B?TU9qKzYrcjFuVG5Jek8zSVJCVmtUVXRmTXJHb01MTnBxUStzcDRFb1VtTnUz?=
 =?utf-8?B?VGYvVVdBLzhMM0VSZGFwVFRPSzZPNCsrcmhGTzdRNzE3QnJYdlc0Q3VSSnUw?=
 =?utf-8?B?V1laWEZ5OUxxMlB5eC8xOGxRRjRKZVRUSnJtMTFoUVJWTDFtbklvK2ViUEFV?=
 =?utf-8?B?UkZKWVA5TGgzM0xiWXpNMWIwL3FyV0lLejBDaGVqM0FQbERwejhyZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SN7PR03MB7058.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9da3ea10-4488-4011-a2d9-08df599923c0
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 04:17:17.4072 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: msWjcKus/++YOUyWQiBQ/km8Bt/fRoCxFqqntd5dh/mxkVu5Nrb6+LJwDbN0QbpzY/WuXyIecHvSmntAVk1+bidHiAWEcIOE24im53/T9Cc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR03MB547853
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWFyZWssDQoNCg0KQWx0ZXJhIENvbmZpZGVudGlhbA0KPiAtLS0tLU9yaWdpbmFsIE1lc3Nh
Z2UtLS0tLQ0KPiBGcm9tOiBNYXJlayBWYXN1dCA8bWFyZWsudmFzdXRAbWFpbGJveC5vcmc+DQo+
IFNlbnQ6IFRodXJzZGF5LCBEZWNlbWJlciAxMCwgMjAyNiAzOjUxIFBNDQo+IFRvOiBBbGlmIFph
a3VhbiBZdXNsYWltaSA8YWxpZi56YWt1YW4ueXVzbGFpbWlAYWx0ZXJhLmNvbT47IFUtQm9vdCBN
YWlsaW5nDQo+IExpc3QgPHUtYm9vdEBsaXN0cy51LWJvb3QtcHJvamVjdC5vcmc+DQo+IENjOiBE
aW5oIE5ndXllbiA8ZGluZ3V5ZW5Aa2VybmVsLm9yZz47IE1hcmVrIFZhc3V0DQo+IDxtYXJlay52
YXN1dCtzb2NmcGdhQG1haWxib3gub3JnPjsgU2ltb24gR29sZHNjaG1pZHQNCj4gPHNpbW9uLmsu
ci5nb2xkc2NobWlkdEBnbWFpbC5jb20+OyBUaWVuIEZvbmcgQ2hlZQ0KPiA8dGllbi5mb25nLmNo
ZWVAYWx0ZXJhLmNvbT47IFRvbSBSaW5pIDx0cmluaUBrb25zdWxrby5jb20+DQo+IFN1YmplY3Q6
IFJlOiBbUEFUQ0ggMS8yXSBNQUlOVEFJTkVSUzogc3RyYXRpeDEwLXNvY2RrOiBhZGQgbXlzZWxm
IGFzDQo+IG1haW50YWluZXINCj4NCj4gW0NBVVRJT046IFRoaXMgZW1haWwgaXMgZnJvbSBvdXRz
aWRlIHlvdXIgb3JnYW5pemF0aW9uLiBVbmxlc3MgeW91IHRydXN0IHRoZQ0KPiBzZW5kZXIsIGRv
IG5vdCBjbGljayBvbiBsaW5rcyBvciBvcGVuIGF0dGFjaG1lbnRzIGFzIGl0IG1heSBiZSBhIGZy
YXVkdWxlbnQNCj4gZW1haWwgYXR0ZW1wdGluZyB0byBzdGVhbCB5b3VyIGluZm9ybWF0aW9uIGFu
ZC9vciBjb21wcm9taXNlIHlvdXINCj4gY29tcHV0ZXIuXQ0KPg0KPiBPbiAxMi84LzI2IDc6MTMg
QU0sIGFsaWYuemFrdWFuLnl1c2xhaW1pQGFsdGVyYS5jb20gd3JvdGU6DQo+ID4gRnJvbTogQWxp
ZiBaYWt1YW4gWXVzbGFpbWkgPGFsaWYuemFrdWFuLnl1c2xhaW1pQGFsdGVyYS5jb20+DQo+ID4N
Cj4gPiBBZGQgbXlzZWxmIGFzIGEgbWFpbnRhaW5lciBmb3IgdGhlIFN0cmF0aXggMTAgU29DREsg
Ym9hcmQuDQo+ID4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBBbGlmIFpha3VhbiBZdXNsYWltaSA8YWxp
Zi56YWt1YW4ueXVzbGFpbWlAYWx0ZXJhLmNvbT4NCj4gPiAtLS0NCj4gPiAgIGJvYXJkL2FsdGVy
YS9zdHJhdGl4MTAtc29jZGsvTUFJTlRBSU5FUlMgfCAxICsNCj4gPiAgIDEgZmlsZSBjaGFuZ2Vk
LCAxIGluc2VydGlvbigrKQ0KPiA+DQo+ID4gZGlmZiAtLWdpdCBhL2JvYXJkL2FsdGVyYS9zdHJh
dGl4MTAtc29jZGsvTUFJTlRBSU5FUlMNCj4gYi9ib2FyZC9hbHRlcmEvc3RyYXRpeDEwLXNvY2Rr
L01BSU5UQUlORVJTDQo+ID4gaW5kZXggNjczM2ViNGYzODguLjE2NWZmZjdjZGQ4IDEwMDY0NA0K
PiA+IC0tLSBhL2JvYXJkL2FsdGVyYS9zdHJhdGl4MTAtc29jZGsvTUFJTlRBSU5FUlMNCj4gPiAr
KysgYi9ib2FyZC9hbHRlcmEvc3RyYXRpeDEwLXNvY2RrL01BSU5UQUlORVJTDQo+ID4gQEAgLTEs
NiArMSw3IEBADQo+ID4gICBTT0NGUEdBIEJPQVJEDQo+ID4gICBNOiAgQ2hpbi1MaWFuZyBTZWUg
PGNoaW4ubGlhbmcuc2VlQGludGVsLmNvbT4NCj4gPiAgIE06ICBEaW5oIE5ndXllbiA8ZGluZ3V5
ZW5Aa2VybmVsLm9yZz4NCj4gPiArTTogICBBbGlmIFpha3VhbiBZdXNsYWltaSA8YWxpZi56YWt1
YW4ueXVzbGFpbWlAYWx0ZXJhLmNvbT4NCj4gS2VlcCB0aGUgbGlzdCBzb3J0ZWQNCg0KVGhhbmtz
IGZvciB0aGUgY29tbWVudC4gSSB3aWxsIHN1Ym1pdCB2MiB3aXRoIHRoZSBsaXN0IHNvcnRlZCBh
bHBoYWJldGljYWxseS4NCg0KUmVnYXJkcywNCkFsaWYNCg==
