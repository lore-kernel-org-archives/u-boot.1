Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19B1606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 02:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=sUV7/KiT;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=h4S2+CmS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8C8B880C4E;
	Tue,  8 Dec 2026 02:38:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w4Fo1m273i_r; Tue,  8 Dec 2026 02:38:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 91F2C80A8A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796697533;
	b=BLHTGnlAt/gaH1oZDrrAD5P0KzUQBLASeqczdjliIRUFXgIPDegRKjjPwppWMSYbg0J+
	 5tPBAX2j7aC3aYUEPwE+MaXRN/a0Q58oh73n0DvvhlWnkf8zJQ4WJIEo83aP0g7QBgWkp
	 gkkQ+ZlUPbbqNWy1Rn6H7jaoC8/gIBeNMjkb49da0aQAejUnEryhhLqfYyojRkd2SGQ/x
	 0Teko5hfdj3mzX8FxTl3suR2Kq8uYVAcn6dgRfXMGAjRjYJXCO+5apQ0B1eTVwTNQ5yWE
	 IPQIFOjbUvLTrHVEkgsAWLjih5qaIUOV2YTmZ/kwnAjbMuSyY8WbBp5LIxtrd99LwOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796697533;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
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
	bh=x8B9WoOL4Y3/xlicJbebbJzUqey2U2zod4ST3BwT/5Y=;
	b=BKtn666VGCMcav0ysv+aPvL+aaK8bEZBd4T0wI03I9da1Qr2LWfuOTvLLP/Ovj1EQyRp
	 If8YIpAby0+cMVOx8ZHutJM8ZU/dHBz88A8r5zdFivUA9sLpyk941x1FMjZu3ygp0z2yn
	 vYU3k4IHhw+eBh3+XbO94WxZsiPSnLSPs65DxvytalqPhhDX+SwkRXrfdqR54pqAysZ2A
	 j/mQVIVvkpOKH9ra36l2QXZVztJS08MhEoy+p47dLNj796B6QiARyNOW+1spm09ymY8Ic
	 ZVcmTllI2oQK5S56g7j1jAgOr/VQkCpqSjD73/L9XgJc/Cqe/nd7ey3VlV0g2CjCfrQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796697533;
	bh=x8B9WoOL4Y3/xlicJbebbJzUqey2U2zod4ST3BwT/5Y=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sUV7/KiTJz38pIr0qJskIe4TZWb2ZrJGw7eShCcFC5cXx2VJ1vOIRLtkL3h3PkLQ7
	 4WnQZ/ARiFZNlsDk9Li8fAGrPy7V5saxdZsEQTJ+JYk1sD5SBQXnIweNCNgGCysqmc
	 jxIOY47S+ufDPnXXEO6KaFh/EJbOr5OIgZav1u/7GlwaPCZIhpTOIwyMNMhRTGFSIx
	 /gczsaPc974QncbOa0OVJLkssYZfNYsAt3V5/T6F2WmfjskEAq+aypM/PJwjfQuvn9
	 OU3aETVUT4uB1aih0VgVmjWfHtnhB3FPJIUxWPW9864/cyogeZDhJNeklWiRgr1uab
	 krCxWhEaoKIIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 91F2C80A8A;
	Tue,  8 Dec 2026 02:38:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1962849E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 02:38:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 01D8C400BB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 02:38:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2mrZFRizpA1z for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 02:38:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 770354007E
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c200::3"
Received-SPF: Permerror (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c200::3;
 helo=du2pr03cu002.outbound.protection.outlook.com;
 envelope-from=ji.luo@nxp.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256
 header.s=selector1 header.b=h4S2+CmS
Received: from DU2PR03CU002.outbound.protection.outlook.com
 (mail-northeuropeazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c200::3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 770354007E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 02:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x8B9WoOL4Y3/xlicJbebbJzUqey2U2zod4ST3BwT/5Y=;
 b=h4S2+CmSMhO8/UYT4e81/J8rdLBbNDM+blaJnbd5o0WTrl3CC82LJOj9IYsBHkvpGnbBRw5c7jKo92vluZRahGPJvcVJzKSbNNFdMYsxviwhbgrFpcs4X8L/yeRnV0fKW5/iIrYY0Ol3tISiwgfUajfKGElk681K3jZSWNCCKj1ntVaXZWIxiE/C3yILhAIz/e+gde5IeNe0SnhrHOnp8hs6AhDrEUW5WeAQr5Kf2v4VW4t3HRTaea1SoO2UqJrzrgunwb4R47Ok/WYeTbbP3VNLtVvPPKf8hz0O8/BsUNTfUulxki2bw1cFfNzWi8YCwgYajpg2jBrowp/4symJ4A==
Received: from GV2PR04MB584179.eurprd04.prod.outlook.com
 (2603:10a6:150:398::17) by AM8PR04MB7810.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 02:38:45 +0000
Received: from GV2PR04MB584179.eurprd04.prod.outlook.com
 ([fe80::18bf:5476:c78d:d5d3]) by GV2PR04MB584179.eurprd04.prod.outlook.com
 ([fe80::18bf:5476:c78d:d5d3%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 02:38:44 +0000
From: Ji Luo <ji.luo@nxp.com>
To: "ayoub.zaki@embetrix.com" <ayoub.zaki@embetrix.com>, "trini@konsulko.com"
 <trini@konsulko.com>, "ilias.apalodimas@linaro.org"
 <ilias.apalodimas@linaro.org>, "u-boot@lists.u-boot-project.org"
 <u-boot@lists.u-boot-project.org>
CC: "mkorpershoek@kernel.org" <mkorpershoek@kernel.org>, "sjg@chromium.org"
 <sjg@chromium.org>, "marek.vasut+renesas@mailbox.org"
 <marek.vasut+renesas@mailbox.org>, "pbrobinson@gmail.com"
 <pbrobinson@gmail.com>, "dlechner@baylibre.com" <dlechner@baylibre.com>,
 "hs@nabladev.com" <hs@nabladev.com>, "xypron.glpk@gmx.de"
 <xypron.glpk@gmx.de>, "heiko@sntech.de" <heiko@sntech.de>,
 "raymondmaoca@gmail.com" <raymondmaoca@gmail.com>,
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>, Xuegang
 Liu <xuegang.liu@nxp.com>, Ye Li <ye.li@nxp.com>, Elven Wang
 <elven.wang@nxp.com>, Maximus Sun <maximus.sun@nxp.com>
Subject: Re: [RFC PATCH 0/4] crypto: add FIPS 204 ML-DSA verification
Thread-Topic: Re: [RFC PATCH 0/4] crypto: add FIPS 204 ML-DSA verification
Thread-Index: Ad2GusopD+NcMSmMSx2BB97nGeAHag==
Date: Tue, 8 Dec 2026 02:38:44 +0000
Message-ID: <GV2PR04MB584179A52FB5AB12D8BEAF4F4988562@GV2PR04MB584179.eurprd04.prod.outlook.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Enabled=True;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SiteId=686ea1d3-bc2b-4c6f-a92c-d99c5c301635;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_SetDate=2026-12-08T02:20:58.0000000Z;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Name=NXP
 Confidential; MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_ContentBits=3;
 MSIP_Label_0d9c909a-577b-4ba2-96de-69ada94b137a_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
x-ms-traffictypediagnostic: GV2PR04MB584179:EE_|AM8PR04MB7810:EE_
x-ms-publictraffictype: Email
client-request-id: 6de515ba-1ef2-44ce-bf2c-f8e6ba11ca21
request-id: 198b0e90-464c-4f8d-e59c-08df54d46118
x-ms-office365-filtering-correlation-id: 198b0e90-464c-4f8d-e59c-08df54d46118
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|19092799006|42112799006|6049299003|376014|7416014|18002099003|38070700021|10067099003|56012099006|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261009223027099003|11063799006|4053099003;
x-microsoft-antispam-message-info: EpjFwcg2Hsulc7+/5DFVGxwtXPDryyKHKS6jJVRmpNmq2QzmfGRhzsDpv3oBWtHL3a60Zjt8Wlo8urXOmWV/YizgT9mbgbh4AlztGOuqdy/kuSG+/7tAK7Tafvjl6q1cBWRsnejnbjYPaKXePjsiVcjpABbTbvg/DVL+0NUs13E07IZPs83z/P9W/FWZ95lEToZebh4ISG+JjRppAknO/yoGTXVw95sX5WW9uvn/qQgvKQgab/97wYTMS9/pvK9IIGWabIq6TGSJsw9UQj4ZAlDO15JOFpaSqqywFhlT+yKsUh7UajxnVk7GMlTSoZdF+6X/vb+3ZgZYnEYchLE+kzjn+os/F61n1oqRikPgCvf3qB2pKCoa0hmtr4Tdh4K/Qgvb1traG+yR4yp5Kahx3wqp5Se74KZc1yxKk2RUKQ/PVkVddxhHbqJuaU0oN4nXveSMfQQk5ziBXR/emWXBABScHUZ0HdvZDZgiVH0ehbCeGAtykeLgIV+LWBUZkbMiL6ei2mL9cqu2zKNvRxQlQWCytOVQRXjSL1MCaR4PRLJRJIAprNiefZDaeN7ucP/RwqKSGaHu7tb02SvfZXnl3IQjPsl9++Um+n8jGogREH0APBP3iqsSiwYN/vk9ep3+YAYCbFuWuuMHV5SbKsv4hmhYNpZz1iIrYAdgfnLuKBE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(19092799006)(42112799006)(6049299003)(376014)(7416014)(18002099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261009223027099003)(11063799006)(4053099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?7ESsV/5cIq5vuwyi71PblmRQ4g0N8LYVA5YMSUDwu2C4jIC1rkEqFv1KxsA3?=
 =?us-ascii?Q?x5bYp3Ljz2FT6T5Y2LAC16u2iNi7veD46Fzl/fZTLAdJQAm88MEgCAqZZOk+?=
 =?us-ascii?Q?OCBsSZVkOgVKJzdzzj9YYRjupvllXUC/Ja5jwLTiXDXYvkHXgMbxYVfW3JGw?=
 =?us-ascii?Q?mDEDReCmMK+IK7KZi4iRyo5GlTJg5esiNkQN5zeLRbhlOq9YX9MsxuHkfKzw?=
 =?us-ascii?Q?k4mFGs6DawcxyVVKCuZzospRdfw+ox+iqo7HB021cGOIZXSCMhYKxugVlmDF?=
 =?us-ascii?Q?v4wibUeTkXDsZ8QYOh2Vm0g+oIXz+xEond/DH5NHmHu3aB0auB6+mZ4MpUna?=
 =?us-ascii?Q?qcV//zbT0pkTaJUz9EZHC56nKBqRBYk1ylUA7Sj+VMs+san3C5DL3GkTXL5q?=
 =?us-ascii?Q?Of6xUtfwjZ/I9/HmL8DkpRrkeurnL8j/3BdbHegdA1l+08B7CmS1NXTkNFja?=
 =?us-ascii?Q?8tshGtfVfnYMsrvPq5pcohwUEKLM9xLRykxJFd6XY0NYgjDqNkBMp3F9BZDE?=
 =?us-ascii?Q?jlgyeX53nwx2iO0yYgoRxpMn3asQPh4dmlbm8GlynXyOhob84GxaCnV4gPpw?=
 =?us-ascii?Q?PILuykQ3dlr39OvxM/KvBIFzC/V6IMtewjnWkfH3G2WYsAo55f4HSZELusby?=
 =?us-ascii?Q?NZoDSHQP64bO5kAmXoeu4h6SJON8zBzh2ubPrWWXoRU9l+/H2QRsPPbGVejN?=
 =?us-ascii?Q?93oaHkL1BNjzlqTCeQY6I+JYgmR4qarYDYpZWmblZcs0SSxY2UTrHqm4ZS1N?=
 =?us-ascii?Q?fI3y8PhJ9cyeOsK/j4OoY66ZagFv0j+6Qs3BmgQQ27VdIgQcpPBCPjjILWM3?=
 =?us-ascii?Q?hN+5B2GrkyQG6d9GTVvZ7DnoaGxsjx1GmSLxwL8n/YwPCL1W10bDZhPy+Izl?=
 =?us-ascii?Q?193SSkfkRWYUs9fU4KVqqH40LRVnGVZxPfTSCjlZf/gexiSAk7d7rKDYbOIk?=
 =?us-ascii?Q?SbO5u6NSPQCtTpIYl1AszHJ6a5dCNpO8/sqfbpMPoUgIcI6ctaIXf7SsC0sm?=
 =?us-ascii?Q?pxfSgdJx1flxt1LB24S4T1fK87IaZWUFOGSy4bW4yJCfwqHPv9uvzTEW4Twa?=
 =?us-ascii?Q?rWhLRAHoxdgtDcKNb7F9uaCS3VIZIFzWxDXje8zhMmKTMn5EbgcgFM5zzV9p?=
 =?us-ascii?Q?RhMo3xkbrm5w4opqmfkKicpz0660PO37MsT1T+yG1ktis8BON7747lnaMaPQ?=
 =?us-ascii?Q?FpF/nMR7HrJkBQIsiVQP2bqfNRcfvMQt7FVzxxuRPhzRvjgcd8j68TumIF6W?=
 =?us-ascii?Q?wB3GmNLvuJLt7PF6yNwrfWHCt+8DVHSf7PacwuWlrlfjh4ACofS9QAUz7jav?=
 =?us-ascii?Q?FJUamVs5pgPCNRpX7XxyZ4LVWt77rz+g1IOqyv6gc3265yxQp608aPILmEcR?=
 =?us-ascii?Q?oH2RBxRHDOFNKClCNw/4icsM43zCqsJEy6xqmg+kn9J+KRhTCnMSIGQbcJsl?=
 =?us-ascii?Q?Md6RGKOgKzy8npnbY5DRH0MbOog6Y5wUUJVeyBSjbp7HwN8lfzXTuCGpHJMi?=
 =?us-ascii?Q?wSShNEPQp6VRUCZuFWDpKtxbHJTaESBCr94ddWo8xw1t+5kssgFbZb6bGH9M?=
 =?us-ascii?Q?GHhSlMTL+mzhFmuIvPl6TEgkaf1VvvWtBvfZiU/ct/hzWw8VwH0MS66DcsAm?=
 =?us-ascii?Q?Ry1Ab2uAFGnxLy09QAW5A6x4dxNZSqQhCwBtGdYNwNCQtd0gNFIVJZ9Uw/nj?=
 =?us-ascii?Q?0d+zHOEIXamOwPKCInFqCWO92R17JhD2UmayJX55vButwLiQ?=
Content-Type: multipart/signed; protocol="application/x-pkcs7-signature";
 micalg=SHA1; boundary="----=_NextPart_000_0549_01DD8700.4A41A9F0"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB584179.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 198b0e90-464c-4f8d-e59c-08df54d46118
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 02:38:44.8527 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4Eux2u99Ouem0IkAtHgt2Ze8WRIwHAo0N9ozbnUZ/thvnFq5LrRZ86M+qS/skmj1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8PR04MB7810
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_NextPart_000_0549_01DD8700.4A41A9F0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi Ayoub,

I'd like to revisit this RFC in light of recent reports of advances in
AI-assisted cryptanalysis and the NSA's guidance urging U.S. National
Security Systems to accelerate their transition to post-quantum
cryptography:
https://www.frontier-enterprise.com/nsa-advises-immediate-transition-to-pqc/
. This seems like a good time to revisit ML-DSA implementation in U-Boot.

Has there been any progress on the series, or is the plan still to wait for
Mbed TLS support before deciding on the backend?

Thank you!

BRs,
Ji Luo

MPU Software Android Team
NXP Semiconductor,lnc.

------=_NextPart_000_0549_01DD8700.4A41A9F0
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
hkiG9w0BCQMxCwYJKoZIhvcNAQcBMBwGCSqGSIb3DQEJBTEPFw0yNjEyMDgwMjM4NDBaMCMGCSqG
SIb3DQEJBDEWBBQWj91u4r7pHpTw6KKk2SMFzRo2yDCBkwYJKoZIhvcNAQkPMYGFMIGCMAsGCWCG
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
MQEAAQAPUJkwDQYJKoZIhvcNAQEBBQAEggEAswYmwltjXoGrxkhXk29CwRFqsU95tsZYgGv/XPrJ
0MBcCMa6lGkUhAC2xovF0KO4R2Q9RrVUtbOgHkLVOKzWhEYHIsDTpXxIHfr5ygn6H60iBHbONLC/
3K8Ek1oOdPxxLon3Yy7FhjBtpZ9s2ERvJ5uT+8ict+/XMM9jhqOtoP2pdKTa+oB7RKppEvJLUyZp
VWBOVdTdxEERbUQjx9DOgQkCyXuIfBvE8wpEkkw0WCbGO/xcW39BclWmJNYHtkJcu8THwLaGSDIb
Fciv2Ha99IVUeLEM+NMY3DkEfuBhc0SH7B9+/19nOtcsv6+U5AJNBOsTNvM4Bmor1B4WBroBnAAA
AAAAAA==

------=_NextPart_000_0549_01DD8700.4A41A9F0--
