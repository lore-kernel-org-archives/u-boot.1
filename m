Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F738606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:31:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=AtcOqs9g;
	dkim=pass (1024-bit key) header.d=ADALogics2.onmicrosoft.com header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-ADALogics2-onmicrosoft-com header.b=qn5gEKCw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 31FA381FB2;
	Wed, 16 Dec 2026 11:31:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZBQo042I7qbg; Wed, 16 Dec 2026 11:31:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6360881E60
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420699;
	b=CesWDbSJEIiLqEw8j0A7VvuMy71jeivHEgvdx2R3PZZMXC51AR0tQIavLlNCp0N3jRt3
	 E9wk8p6H1lj6qbTnPrSaq1+ZlN+cAuhM70jG6uB+YP0drafVad2g5/kqBG6Y2bEvxPCOD
	 OkMHSVqiP+S//ZIsMY1tMZPP/oRqc2mGV8zV63hJrwCWzZcLUE8Av28IAhV6tUz9wccdT
	 L/NDqeV4M+FcByx3fW8pwulN0zIooOJwzHkKRryhRB99NhjKzBwNVe+G/9iZEPbkCjBdj
	 QwiLm2OidCOrz+68RsLYUMLA64aJ+yQ1K1Ih1CxyxMLKFFl7zlqHmEWhN2wgjef9Nyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420699;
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
	bh=QRqQRYKzzcbLlYJiE88lCZnY2628/SMTmIPYjCmJLlQ=;
	b=qHGFzzZLhQiDw4g0WZF5poW8lx+J6vFBarnDM4i9tOb/sANSUXmaUqvPLUjOfib7D3my
	 pDRIsc1CCCU+pNDqIAbxMdubWMk6069MbH0fdRk8yAytaSWTSlH8j/CcmDtxkXvymganF
	 gPxgqTn1pRSp4yqZ9pAeTunPI1LgRAiPcMvYZX+rws4oqMJVc+SMHMzpHbtTNq3P2JbOE
	 DSGlsSR13wQzRJvUXwXuv9IYRyrC5jVtL4Dbi6kp5fmm87Uwn+Ec0F58hi61tibJ6zMZz
	 D+CijqWIy9slnlZw6LCexxuacog++myXS/scJ7JELpm7JQ/CvZsG7caBLM4DKSiPfUg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420699;
	bh=QRqQRYKzzcbLlYJiE88lCZnY2628/SMTmIPYjCmJLlQ=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=AtcOqs9gMkt8hkjIbZQ9iF8ookrsS3yyu+Gl0AHq9cEK7g8mLvmWbX6iUV1PvVAVw
	 8rraJ1RIkI4fSh4FHwI4nZHj9ZyHOob6br0W8/wNK+e+eXZsYKFYdpMsrxmN9DrMsv
	 ZdJW0YhNSODmXfgayTAiTcRjTmjfpc/aLEt/TBBuCdYlhHE8rahQtFxXrWpdQBklU4
	 b/iwQjiByYlrXVeN2n+BmU5EKoPPs0Key0M6H6eYzLgIAGpLY64VJHLsvBfSWXzux+
	 a6NlvuOQNyxrqEvnV69ln276pTueV5kJufo8ktWCh559rFhVNyy/ps3B9ZwcwVmNVi
	 NqzHrbPyLv7iQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6360881E60;
	Wed, 16 Dec 2026 11:31:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id EFBB84AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:29:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D4ED340DE2
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:29:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wHG80PL65lxv for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:29:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A183040DBD
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c206::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c206::3;
 helo=cwxp265cu009.outbound.protection.outlook.com;
 envelope-from=stephan@adalogics.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=Adalogics.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=ADALogics2.onmicrosoft.com
 header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-ADALogics2-onmicrosoft-com header.b=qn5gEKCw
Received: from CWXP265CU009.outbound.protection.outlook.com
 (mail-ukwestazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c206::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A183040DBD
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ADALogics2.onmicrosoft.com; s=selector2-ADALogics2-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QRqQRYKzzcbLlYJiE88lCZnY2628/SMTmIPYjCmJLlQ=;
 b=qn5gEKCwNx7s0Z0zFG8JeqbsS6Dgu+3pvTiOkDkiw3rR4L7mYlIXxECurGkb7pxg6J/GNy05itsnGFFjwt7/dKYi3qYM4HVITYOLlriskNTEL794he+gEZnzo9w9PriNzflvybNJ5tBuHCTuPx6okBb+9XYH3cvsVxCY0Zrnr2k=
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:da::18)
 by CWLP123MB3379.GBRP123.PROD.OUTLOOK.COM (2603:10a6:400:6c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 09:29:14 +0000
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31]) by LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 09:29:13 +0000
From: Stephan Lipp <Stephan@Adalogics.com>
To: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: David Korczynski <David@Adalogics.com>, Adam Korczynski
 <Adam@Adalogics.com>, Security-cvd <security-cvd@anthropic.com>,
 "bmeng.cn@gmail.com" <bmeng.cn@gmail.com>, "marek.vasut+usb@mailbox.org"
 <marek.vasut+usb@mailbox.org>, "trini@konsulko.com" <trini@konsulko.com>
Subject: U-Boot: xHCI endpoint-index underflow for non-control endpoint 0
 corrupts `out_ctx` (ANT-2026-ZQH2FRHD)
Thread-Topic: U-Boot: xHCI endpoint-index underflow for non-control endpoint 0
 corrupts `out_ctx` (ANT-2026-ZQH2FRHD)
Thread-Index: AQHdjT+cW4O0ZuB8UE2Z8prAK4ZkwA==
Date: Wed, 16 Dec 2026 09:29:13 +0000
Message-ID: <LNXP123MB207553494136FE8DDF982078B95E2@LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=Adalogics.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LNXP123MB2075:EE_|CWLP123MB3379:EE_
x-ms-office365-filtering-correlation-id: 854211d4-5f3e-45e0-6e89-08df5b570c78
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|10070799003|6049299003|376014|38070700021|18002099003|10067099003|261022105027099003|260925022911599003|260925021311599003|260925021911599003|261022075727099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261028144727099003|261026121527099003|261009220027099003|261009221727099003|261009221227099003|261009223027099003|6133799003|56012099006|261009223327099003|4053099003|13003099007|8096899003|3023799007;
x-microsoft-antispam-message-info: 99fhJCVz7rFyntWUSIvp0/loN2rKhnldobRxQSv2x1Frp3pCOxZXrmgdW3QvDi4gX3bnryu6K78PnVAIXZbE0qI8RDqGkHbDbgcwgDzdJ66N3jPf+yhGDUMVgfS1t7Vrd1EiVh6+s72tZt5QtgZOIVugdpKGSI8P83fpVAa94RNUpkbTzf7iM+c2gUekz5bLRH2+Fa5om3Qvdo8lure2vUcucU8PNk0jLrFc7LzBEmkT4iXT6o6OZ6EKT2QppE006/Io13N/gbuhK9uEfXC2ZCvjlNMylZgt2AFI8fM5df801UputFKYjyCoRTcdquCd+yl/+qd+df1lfOpVOXnL/wX8mnf0whPFxfiKNkCSOAYc9UYSiDcQzjZMpEU4TcIKzBEW8enRvDc1NtYq22JIP6//dImw1vy7cHdQiOs2NFYh6a8EDeGqexR6f2FFrhuh6yt1G1W8LrjFBfmQF9gv5bS5saJo8RUrl5GXSC56epSNz0l7msnp7Kv0JAgJKvtOZDEtKTmFSSmRyl76zu3t8rF/+mNGc9bPCh26PYH4AiusYEBOk/mpUhfH/ZoCtffdAc4NXhhMLrKtIysZH+9qDiQj3HPZOY8O5dLr3H2cUF6hidTWVXC6VB5zNYGOjmge
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(10070799003)(6049299003)(376014)(38070700021)(18002099003)(10067099003)(261022105027099003)(260925022911599003)(260925021311599003)(260925021911599003)(261022075727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261028144727099003)(261026121527099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223027099003)(6133799003)(56012099006)(261009223327099003)(4053099003)(13003099007)(8096899003)(3023799007);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?Windows-1252?Q?DaLVLYg4C26VNgmRystfWf+ek6yQZXFL2pGC75aHcVgvBZ0Rqh2+X/DY?=
 =?Windows-1252?Q?DSmpzEn2aXQFr49oZrNiabIwO9owQF0A0y8XPf8+A17ZA4tges5+4q+l?=
 =?Windows-1252?Q?bkmvr2qvnWhyQDII0Ewdtge1h75VO6VJl5Wgxlim/BnJnkwFjIcLnC8D?=
 =?Windows-1252?Q?lEKBU0GatbxJ3d303JdIKATLU8p4f0Ue1JEFhIe70rPPLcC0bDtnGYD5?=
 =?Windows-1252?Q?0cRda+UddvyrRSoF6epXZSdZ3vfBKLj1kUtt+p7U/1cUiA7EnWQRPXgT?=
 =?Windows-1252?Q?5WP6t+Ny6RDtL1t6S6eThFOf6Bzu9zF06BFbjWi9tyUFh65HyI8R9cAs?=
 =?Windows-1252?Q?1jmBSq11E5n1LTs9SIgJuEz9k8VxvRTsAxBbJybuHFy1JTjqRMUUlAKj?=
 =?Windows-1252?Q?ODUPL/5I2n2zh52fmJZUZlesoux22TXorG4qTG8qQR0N56FT30HHSM8I?=
 =?Windows-1252?Q?V3ya3wcGZUsETOl1OWGhqIVcLNVn9xGyLZFrLHDrx4Qk/6dVyw/08Rlg?=
 =?Windows-1252?Q?0GwOBfr38aStyV86GgZmu9gbe/6Ng+We68gamPW4Y9WZocCouYSnH+VP?=
 =?Windows-1252?Q?/Sj9C82MsD8cdgl376j6y1A80t6p7BZUxhdXDKJ3m3qksZflg+mV+Vle?=
 =?Windows-1252?Q?BMvaZ0bgfxV09/m7r898tEqN+X+AK2QmX2qWikcAjcD2EVmQDZulC/l+?=
 =?Windows-1252?Q?yn/kYW2SSZSN3YcV5netfwkWPsioFn1UiIMaU4JkJl68JecMaChAnb4Q?=
 =?Windows-1252?Q?+WQfeeY3AWWPBnvUT9poQOjTYufsXixbBA2zOmBf/9xLAvctr2OD/3Zz?=
 =?Windows-1252?Q?4Qdc39GTZAA/5k6aVUGqY99Y7mfRL8NTXrd6OT40RvF10xflLIKhv2KZ?=
 =?Windows-1252?Q?GxoKVq0P+O8SSPt12jFxKyknSAuq+nZk8AFBzsEb66brjNBMNjz4rLF2?=
 =?Windows-1252?Q?OasI8rpPP+XQrFrXbxVYgosMkjz5btdK9xOmcM+mHWyXtrEm72I8c1m3?=
 =?Windows-1252?Q?fQdZgCm4x3IcDaV0Cwh1iXeiCNWddyZ0i8Wc+nXzThDRK1QduyXwh9cL?=
 =?Windows-1252?Q?QCRmW0O9vem6zPhXfZJgv1losB5kirI+pK5zZdwbRvVm3eVDeoiH3tzT?=
 =?Windows-1252?Q?velopodUEnjCvLEIB5OKAMUpJmH2sQ/ADxbz5nX4BBFg21YH9yI4+Knv?=
 =?Windows-1252?Q?AfGAfKWrTF/yNyuqeD34ouujQn91PoGe7TaraReYUPj75LdvwEzs+MBf?=
 =?Windows-1252?Q?LltI7d+/Mj6rZP+1t022pS1BdC42SKTOJs2Qjl1KOVWCTQisjL9xaTUe?=
 =?Windows-1252?Q?dJ/m7FyXOHw6h9PzA57Ftwo4Hs3+RYJEThfFOSRS3HNro2ih3Whb0d86?=
 =?Windows-1252?Q?YtwL1JRO94knzwS+M36j90CJvmd0R1y003THnxMeX88D7RpIbgsNl6LX?=
 =?Windows-1252?Q?LY9aNw46ZcwufLvl8kn7MXI1dx9u+dXlWF9hTRcXcWgCVtaK3nowZ1Pp?=
 =?Windows-1252?Q?19ZM1FMhk17Uygai6Vcm96kOiDk2gngHKfb9i1Uj3g4dy+y19PXCKJA0?=
 =?Windows-1252?Q?JDnl/m5c9LCfECFQZld9oT8uOZ/vEuCDqzo1u2NjBUN8CA346x6+ts/I?=
 =?Windows-1252?Q?+V4fO8d0exOVUCvBMIr4Ik3f04jseQacq35LSGOgC2niCNwaRI3/NIv6?=
 =?Windows-1252?Q?rsxShR0XSHihDfrrH+SVugxn32/o7qd8iJ+gyr5bHGraork2gOxbnMbt?=
 =?Windows-1252?Q?f5fKswM+UEqnf9larASG+kjlSxZiXTwKrrLnno5d6MHsJJ5Nbe4xQmhR?=
 =?Windows-1252?Q?M59UzT3qzeWj0WBTZDhJGvaqO4rpsB4ewcftf9IcibqPrQ3FUJlwcfUL?=
 =?Windows-1252?Q?Bn8DuJrIqiPgmF5cWfotxw6gQgjx118ThWxrDlEehduvixvQIQk+SPQM?=
 =?Windows-1252?Q?WJiBkl8q?=
x-ms-exchange-antispam-messagedata-1: 2f0AKvO5knoBnQ==
Content-Type: multipart/mixed;
 boundary="_004_LNXP123MB207553494136FE8DDF982078B95E2LNXP123MB2075GBRP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Adalogics.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 854211d4-5f3e-45e0-6e89-08df5b570c78
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 09:29:13.9202 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4a262c48-49eb-487e-893b-c5902e6682ae
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QJqey222FyLTUp39SVXm/Z20BEb44VTCKfjS8j/j+NWBD8wvfMXfy/hZo77waZHopmY/KZRKLLPkQzRKfSrTlQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CWLP123MB3379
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,ZIPFILE
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_004_LNXP123MB207553494136FE8DDF982078B95E2LNXP123MB2075GBRP_
Content-Type: multipart/alternative;
	boundary="_000_LNXP123MB207553494136FE8DDF982078B95E2LNXP123MB2075GBRP_"

--_000_LNXP123MB207553494136FE8DDF982078B95E2LNXP123MB2075GBRP_
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

Hello,

I want to report an out-of-bounds write in the xHCI host driver: `xhci_get_=
ep_index()` underflows to `-1` for a non-control endpoint numbered 0, and t=
he resulting negative index is used to write into `virt_dev->eps[]`, landin=
g exactly on `virt_dev->out_ctx`.

The affected code is `drivers/usb/host/xhci.c`'s endpoint-context setup, re=
ached during ordinary device enumeration (`usb start`). A self-contained re=
producer is attached (`ANT-2026-ZQH2FRHD-e2e.zip`); it builds the real upst=
ream `xhci.c` from your repository (pinned at commit `496cb675`) and demons=
trates the corruption in one command.

This issue was found by Anthropic using Claude to study the security of ope=
n-source software; I am from Ada Logics and have validated it myself.

## Summary

[`xhci_get_ep_index()`](https://github.com/u-boot/u-boot/blob/496cb67596cf8=
3a0c75a9ccf138c6fb4069c730f/drivers/usb/host/xhci.c#L236-L246) computes `(e=
pnum * 2) - (dir_in ? 0 : 1)` for non-control endpoints. A bulk/OUT endpoin=
t with `bEndpointAddress =3D 0x00` (`epnum =3D 0`, OUT) yields `(0 * 2) - 1=
 =3D -1`. [`common/usb.c`'s descriptor parser](https://github.com/u-boot/u-=
boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/common/usb.c#L449-L486) =
validates descriptor length and endpoint count but never rejects endpoint n=
umber 0 on a non-control endpoint, so a malicious device's configuration de=
scriptor reaches `xhci_init_ep_contexts_if()` unfiltered. There, `ep_index =
=3D -1` is used to index both a stack array and `virt_dev->eps[]`; by `stru=
ct xhci_virt_device` layout, `eps[-1]` aliases `out_ctx`, so the ring-point=
er store at the attacker-chosen index overwrites a live device-context poin=
ter with an unrelated heap allocation address.

A USB enumeration path accepting an unvalidated endpoint-descriptor field a=
s an array index without a lower-bound check is the same trust boundary Lin=
ux's `usb_hcd_pci_probe()`-era code and most xHCI stacks defend against; it=
 is a standard adversarial-device boundary, not a corner case.

## Location

- `xhci_get_ep_index()` =97 underflows to `-1`: [`drivers/usb/host/xhci.c` =
L236-L246](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf13=
8c6fb4069c730f/drivers/usb/host/xhci.c#L236-L246).
- `xhci_init_ep_contexts_if()` =97 indexes `ep_ctx[ep_index]` and `virt_dev=
->eps[ep_index].ring` with the unchecked index: [`drivers/usb/host/xhci.c` =
L530-L534](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf13=
8c6fb4069c730f/drivers/usb/host/xhci.c#L530-L534).
- `usb_parse_config()` =97 accepts the endpoint descriptor with no endpoint=
-number-0 rejection: [`common/usb.c` L449-L486](https://github.com/u-boot/u=
-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/common/usb.c#L449-L486)=
.
- `struct xhci_virt_device` / `struct xhci_virt_ep` =97 the layout that mak=
es `eps[-1]` alias `out_ctx`: [`include/usb/xhci.h` L1059-L1090](https://gi=
thub.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/includ=
e/usb/xhci.h#L1059-L1090).
- Downstream consumers of the corrupted `out_ctx` (`xhci_configure_endpoint=
s()` and its cache-flush code) are not exercised by this reproducer; I have=
 not re-tested that leg.

## Root Cause

```c
struct xhci_virt_ep {
    struct xhci_ring *ring;   /* 8 bytes */
    unsigned int ep_state;    /* 4 bytes, padded to 16 */
};
struct xhci_virt_device {
    struct usb_device *udev;
    struct xhci_container_ctx *out_ctx;  /* offset 8 */
    struct xhci_container_ctx *in_ctx;   /* offset 16 */
    struct xhci_virt_ep eps[31];         /* eps[0] at offset 24 */
};
/* eps[-1] =3D offset 24 - 16 =3D offset 8 =3D out_ctx.
 * ring is eps[]'s first member, so eps[-1].ring IS out_ctx. */
```

`xhci_get_ep_index()` has no lower-bound check on its result, and neither `=
usb_parse_config()` nor the xHCI path validates `ep_index` before using it =
to index `ep_ctx[]` (stack) and `virt_dev->eps[]` (heap). `xhci_get_ep_ctx(=
)` does not fault on the bad index either (`(unsigned int)-1` happens to wr=
ap into a valid `in_ctx` offset), so execution reaches the `eps[-1].ring` s=
tore and overwrites `out_ctx` with a freshly allocated `xhci_ring*`.

## Impact

Attacker-controlled overwrite of `virt_dev->out_ctx`, a live device-context=
 pointer later dereferenced by `xhci_configure_endpoints()` and cache-flush=
 code as an `xhci_container_ctx`. I have not re-tested that downstream dere=
ference, but given the confirmed pointer-size overwrite with an attacker-in=
fluenced value, type confusion / further memory corruption there is the exp=
ected consequence, not a speculative one.

Precondition: a device with `CONFIG_USB_XHCI_HCD=3Dy` enumerating a malicio=
us USB device over a physical USB port; no other attacker capability is req=
uired. I leave the final severity to you.

## Reachability / Scope

Default enumeration path (`usb start`), no non-default option needed on the=
 target side; the only precondition is physical access to an xHCI-backed US=
B port and `CONFIG_USB_XHCI_HCD=3Dy`, which 339 of the in-tree `configs/*_d=
efconfig` files enable.

Reproduced at `496cb675` (current `main`); `origin/HEAD` has since advanced=
 to `b7a17dff`, but `drivers/usb/host/xhci.c`, `include/usb/xhci.h` and `co=
mmon/usb.c` are byte-identical between the two commits, so this reproductio=
n applies unchanged to current `main`.

Suggested hardening: reject a non-control endpoint descriptor with endpoint=
 number 0 during descriptor parsing in `common/usb.c`, and/or have `xhci_ge=
t_ep_index()` signal an error (rather than an unsigned wraparound) that cal=
lers check before using the index.

## Validated Evidence

Reproducer build at the pinned commit (ASan, clang-20, `-O1`), real unmodif=
ied `xhci.c`, real static `xhci_init_ep_contexts_if()`:

```console
=3D=3D=3D=3D ATTACK   ep0 OUT (bEndpointAddress=3D0x00) =3D=3D=3D=3D
xhci_get_ep_index()     =3D -1 (signed)  /  4294967295 (unsigned)
&virt_dev->out_ctx      =3D 0x70931e1e0088
&virt_dev->eps[-1].ring   =3D 0x70931e1e0088
  --> eps[-1].ring ALIASES out_ctx (same address)
out_ctx BEFORE call     =3D 0x6f631e1e0040  (sentinel)
out_ctx AFTER  call     =3D 0x6f731e1e0050
  --> CORRUPTED: out_ctx overwritten by eps[-1].ring

=3D=3D=3D=3D CONTROL  ep1 IN (bEndpointAddress=3D0x81) =3D=3D=3D=3D
xhci_get_ep_index()     =3D 2 (signed)  /  2 (unsigned)
out_ctx BEFORE call     =3D 0x79645ebe0040  (sentinel)
out_ctx AFTER  call     =3D 0x79645ebe0040
  --> out_ctx intact (no corruption)
```

No ASan report is produced, by design: the `eps[-1].ring` write is an in-st=
ruct overlap onto `out_ctx` inside the same heap allocation, not a redzone =
crossing, so ASan cannot flag it. The corruption is proven instead by addre=
ss identity (`&eps[-1].ring =3D=3D &out_ctx`) and the before/after `out_ctx=
` value, with a benign control endpoint (ep1 IN, `ep_index =3D 2`) left int=
act in the same run to isolate the cause.

## Reproducer (attached: `ANT-2026-ZQH2FRHD-e2e.zip`)

```console
unzip ANT-2026-ZQH2FRHD-e2e.zip && cd ANT-2026-ZQH2FRHD
docker build -t ant-2026-zqh2frhd reproducer/
docker run --rm ant-2026-zqh2frhd
```

U-Boot ships no xHCI sandbox/emulation backend, so a plugged-device repro t=
hrough the sandbox USB host is not possible. The reproducer instead `#inclu=
de`s the real, unmodified `drivers/usb/host/xhci.c` translation unit and ca=
lls its real static `xhci_init_ep_contexts_if()` directly with an attacker-=
shaped endpoint descriptor; neither `xhci_get_ep_index()` nor the indexing =
site is transcribed. Off-path symbols in other translation units (DM glue, =
ring/command-queue helpers not on this call path) are stubbed only so the h=
arness links; none of them influence the computed index or the observed ove=
rwrite.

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

--_000_LNXP123MB207553494136FE8DDF982078B95E2LNXP123MB2075GBRP_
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
I want to report an out-of-bounds write in the xHCI host driver: `xhci_get_=
ep_index()` underflows to `-1` for a non-control endpoint numbered 0, and t=
he resulting negative index is used to write into `virt_dev-&gt;eps[]`, lan=
ding exactly on `virt_dev-&gt;out_ctx`.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
The affected code is `drivers/usb/host/xhci.c`'s endpoint-context setup, re=
ached during ordinary device enumeration (`usb start`). A self-contained re=
producer is attached (`ANT-2026-ZQH2FRHD-e2e.zip`); it builds the real upst=
ream `xhci.c` from your repository
 (pinned at commit `496cb675`) and demonstrates the corruption in one comma=
nd.</div>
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
[`xhci_get_ep_index()`](https://github.com/u-boot/u-boot/blob/496cb67596cf8=
3a0c75a9ccf138c6fb4069c730f/drivers/usb/host/xhci.c#L236-L246) computes `(e=
pnum * 2) - (dir_in ? 0 : 1)` for non-control endpoints. A bulk/OUT endpoin=
t with `bEndpointAddress =3D 0x00`
 (`epnum =3D 0`, OUT) yields `(0 * 2) - 1 =3D -1`. [`common/usb.c`'s descri=
ptor parser](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf=
138c6fb4069c730f/common/usb.c#L449-L486) validates descriptor length and en=
dpoint count but never rejects endpoint
 number 0 on a non-control endpoint, so a malicious device's configuration =
descriptor reaches `xhci_init_ep_contexts_if()` unfiltered. There, `ep_inde=
x =3D -1` is used to index both a stack array and `virt_dev-&gt;eps[]`; by =
`struct xhci_virt_device` layout, `eps[-1]`
 aliases `out_ctx`, so the ring-pointer store at the attacker-chosen index =
overwrites a live device-context pointer with an unrelated heap allocation =
address.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
A USB enumeration path accepting an unvalidated endpoint-descriptor field a=
s an array index without a lower-bound check is the same trust boundary Lin=
ux's `usb_hcd_pci_probe()`-era code and most xHCI stacks defend against; it=
 is a standard adversarial-device
 boundary, not a corner case.</div>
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
- `xhci_get_ep_index()` =97 underflows to `-1`: [`drivers/usb/host/xhci.c` =
L236-L246](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf13=
8c6fb4069c730f/drivers/usb/host/xhci.c#L236-L246).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `xhci_init_ep_contexts_if()` =97 indexes `ep_ctx[ep_index]` and `virt_dev=
-&gt;eps[ep_index].ring` with the unchecked index: [`drivers/usb/host/xhci.=
c` L530-L534](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9cc=
f138c6fb4069c730f/drivers/usb/host/xhci.c#L530-L534).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `usb_parse_config()` =97 accepts the endpoint descriptor with no endpoint=
-number-0 rejection: [`common/usb.c` L449-L486](https://github.com/u-boot/u=
-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/common/usb.c#L449-L486)=
.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `struct xhci_virt_device` / `struct xhci_virt_ep` =97 the layout that mak=
es `eps[-1]` alias `out_ctx`: [`include/usb/xhci.h` L1059-L1090](https://gi=
thub.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/includ=
e/usb/xhci.h#L1059-L1090).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- Downstream consumers of the corrupted `out_ctx` (`xhci_configure_endpoint=
s()` and its cache-flush code) are not exercised by this reproducer; I have=
 not re-tested that leg.</div>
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
struct xhci_virt_ep {</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; struct xhci_ring *ring; &nbsp; /* 8 bytes */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; unsigned int ep_state; &nbsp; &nbsp;/* 4 bytes, padded to 16 =
*/</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
};</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
struct xhci_virt_device {</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; struct usb_device *udev;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; struct xhci_container_ctx *out_ctx; &nbsp;/* offset 8 */</div=
>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; struct xhci_container_ctx *in_ctx; &nbsp; /* offset 16 */</di=
v>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; struct xhci_virt_ep eps[31]; &nbsp; &nbsp; &nbsp; &nbsp; /* e=
ps[0] at offset 24 */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
};</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
/* eps[-1] =3D offset 24 - 16 =3D offset 8 =3D out_ctx.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp;* ring is eps[]'s first member, so eps[-1].ring IS out_ctx. */</div>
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
`xhci_get_ep_index()` has no lower-bound check on its result, and neither `=
usb_parse_config()` nor the xHCI path validates `ep_index` before using it =
to index `ep_ctx[]` (stack) and `virt_dev-&gt;eps[]` (heap). `xhci_get_ep_c=
tx()` does not fault on the bad index
 either (`(unsigned int)-1` happens to wrap into a valid `in_ctx` offset), =
so execution reaches the `eps[-1].ring` store and overwrites `out_ctx` with=
 a freshly allocated `xhci_ring*`.</div>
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
Attacker-controlled overwrite of `virt_dev-&gt;out_ctx`, a live device-cont=
ext pointer later dereferenced by `xhci_configure_endpoints()` and cache-fl=
ush code as an `xhci_container_ctx`. I have not re-tested that downstream d=
ereference, but given the confirmed
 pointer-size overwrite with an attacker-influenced value, type confusion /=
 further memory corruption there is the expected consequence, not a specula=
tive one.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Precondition: a device with `CONFIG_USB_XHCI_HCD=3Dy` enumerating a malicio=
us USB device over a physical USB port; no other attacker capability is req=
uired. I leave the final severity to you.</div>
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
Default enumeration path (`usb start`), no non-default option needed on the=
 target side; the only precondition is physical access to an xHCI-backed US=
B port and `CONFIG_USB_XHCI_HCD=3Dy`, which 339 of the in-tree `configs/*_d=
efconfig` files enable.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Reproduced at `496cb675` (current `main`); `origin/HEAD` has since advanced=
 to `b7a17dff`, but `drivers/usb/host/xhci.c`, `include/usb/xhci.h` and `co=
mmon/usb.c` are byte-identical between the two commits, so this reproductio=
n applies unchanged to current `main`.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Suggested hardening: reject a non-control endpoint descriptor with endpoint=
 number 0 during descriptor parsing in `common/usb.c`, and/or have `xhci_ge=
t_ep_index()` signal an error (rather than an unsigned wraparound) that cal=
lers check before using the index.</div>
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
Reproducer build at the pinned commit (ASan, clang-20, `-O1`), real unmodif=
ied `xhci.c`, real static `xhci_init_ep_contexts_if()`:</div>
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
=3D=3D=3D=3D ATTACK &nbsp; ep0 OUT (bEndpointAddress=3D0x00) =3D=3D=3D=3D</=
div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
xhci_get_ep_index() &nbsp; &nbsp; =3D -1 (signed) &nbsp;/ &nbsp;4294967295 =
(unsigned)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&amp;virt_dev-&gt;out_ctx &nbsp; &nbsp; &nbsp;=3D 0x70931e1e0088</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&amp;virt_dev-&gt;eps[-1].ring &nbsp; =3D 0x70931e1e0088</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; --&gt; eps[-1].ring ALIASES out_ctx (same address)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
out_ctx BEFORE call &nbsp; &nbsp; =3D 0x6f631e1e0040 &nbsp;(sentinel)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
out_ctx AFTER &nbsp;call &nbsp; &nbsp; =3D 0x6f731e1e0050</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; --&gt; CORRUPTED: out_ctx overwritten by eps[-1].ring</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
=3D=3D=3D=3D CONTROL &nbsp;ep1 IN (bEndpointAddress=3D0x81) =3D=3D=3D=3D</d=
iv>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
xhci_get_ep_index() &nbsp; &nbsp; =3D 2 (signed) &nbsp;/ &nbsp;2 (unsigned)=
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
out_ctx BEFORE call &nbsp; &nbsp; =3D 0x79645ebe0040 &nbsp;(sentinel)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
out_ctx AFTER &nbsp;call &nbsp; &nbsp; =3D 0x79645ebe0040</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; --&gt; out_ctx intact (no corruption)</div>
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
No ASan report is produced, by design: the `eps[-1].ring` write is an in-st=
ruct overlap onto `out_ctx` inside the same heap allocation, not a redzone =
crossing, so ASan cannot flag it. The corruption is proven instead by addre=
ss identity (`&amp;eps[-1].ring =3D=3D &amp;out_ctx`)
 and the before/after `out_ctx` value, with a benign control endpoint (ep1 =
IN, `ep_index =3D 2`) left intact in the same run to isolate the cause.</di=
v>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Reproducer (attached: `ANT-2026-ZQH2FRHD-e2e.zip`)</div>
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
unzip ANT-2026-ZQH2FRHD-e2e.zip &amp;&amp; cd ANT-2026-ZQH2FRHD</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
docker build -t ant-2026-zqh2frhd reproducer/</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
docker run --rm ant-2026-zqh2frhd</div>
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
U-Boot ships no xHCI sandbox/emulation backend, so a plugged-device repro t=
hrough the sandbox USB host is not possible. The reproducer instead `#inclu=
de`s the real, unmodified `drivers/usb/host/xhci.c` translation unit and ca=
lls its real static `xhci_init_ep_contexts_if()`
 directly with an attacker-shaped endpoint descriptor; neither `xhci_get_ep=
_index()` nor the indexing site is transcribed. Off-path symbols in other t=
ranslation units (DM glue, ring/command-queue helpers not on this call path=
) are stubbed only so the harness
 links; none of them influence the computed index or the observed overwrite=
.</div>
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

--_000_LNXP123MB207553494136FE8DDF982078B95E2LNXP123MB2075GBRP_--

--_004_LNXP123MB207553494136FE8DDF982078B95E2LNXP123MB2075GBRP_
Content-Type: application/x-zip-compressed; name="ANT-2026-ZQH2FRHD-e2e.zip"
Content-Description: ANT-2026-ZQH2FRHD-e2e.zip
Content-Disposition: attachment; filename="ANT-2026-ZQH2FRHD-e2e.zip";
	size=7908; creation-date="Wed, 16 Dec 2026 09:29:10 GMT";
	modification-date="Wed, 16 Dec 2026 09:29:13 GMT"
Content-Transfer-Encoding: base64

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
F/fBEGVRnQNqysMVZzT+uiIs6OBrkC7aLj8b1Q2jnWZzpzIYDdr5wK7uo7K9zEdG1tQlGw2ND9go
7zy3kVHYaDr7v4s6pybqfNg7rtntUe8D3qkDz73TObVOHekN/2mEgdkvA69shGPg0gi1GLhyfQU6
F0cbt6FpC3u5enJQmwrvX1Fr77VHIF8BxdgtXFpHoEeWGmkVlVndiYgOQPjgIE84q6mt2T+mjkWq
3x9QSwECFAMUAAAACAAAACEA4JuUOBIHAACJDgAAJwAAAAAAAAAAAAAApAEAAAAAQU5ULTIwMjYt
WlFIMkZSSEQvcmVwcm9kdWNlci9Eb2NrZXJmaWxlUEsBAhQDFAAAAAgAAAAhAJ0WVcBYCwAAcR0A
ACYAAAAAAAAAAAAAAKQBVwcAAEFOVC0yMDI2LVpRSDJGUkhEL3JlcHJvZHVjZXIvaGFybmVzcy5j
UEsBAhQDFAAAAAgAAAAhAF5wnCBgAgAAiAUAACMAAAAAAAAAAAAAAO0B8xIAAEFOVC0yMDI2LVpR
SDJGUkhEL3JlcHJvZHVjZXIvcnVuLnNoUEsBAhQDFAAAAAgAAAAhAPPODsstBAAAcQsAACQAAAAA
AAAAAAAAAKQBlBUAAEFOVC0yMDI2LVpRSDJGUkhEL3JlcHJvZHVjZXIvc3R1YnMuY1BLAQIUAxQA
AAAIAAAAIQCA1OkU5QIAAOgHAAAnAAAAAAAAAAAAAACkAQMaAABBTlQtMjAyNi1aUUgyRlJIRC9y
ZXByb2R1Y2VyX291dHB1dC50eHRQSwUGAAAAAAUABQChAQAALR0AAAAA

--_004_LNXP123MB207553494136FE8DDF982078B95E2LNXP123MB2075GBRP_--
