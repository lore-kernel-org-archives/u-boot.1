Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B063606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 11:31:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=INIQcF82;
	dkim=pass (1024-bit key) header.d=ADALogics2.onmicrosoft.com header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-ADALogics2-onmicrosoft-com header.b=Qd1cRKY7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EFD5A40F5A;
	Wed, 16 Dec 2026 11:31:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hn6dFfKgYycB; Wed, 16 Dec 2026 11:31:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ECBA040F5B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797420698;
	b=bmY6RorScUYy4BvZ0X76yC1Pw3DmNZYarQ+U0WyOwWe3WqhRzAu84nVoWq6rE1+EzZuu
	 Azqx2mGi5O4Y/m0NEneOg1V55N/UYT6wEYNWamaV5Jkc8eBzyuAOvnUBUtPbOhsQzOo+A
	 qTNxpTat8YW7JQxdebnszqCuCTdNMBT1LNPrL3rgAHI1Rol1X0F2r/mMu0/RY6aYBCK6p
	 BSox94niagmv5fecDLeFZuMS2RnFCo/U0ZZQVZ1b4/YMUv+9Uo9QfnS6VbQ4dLRLys8pN
	 /DtGMhpLqQ8rAVrmRbzwh9dPJqmCxaJfga8uHpBBTdW13vsmGhO6qL7LXqk4/q5XrzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797420698;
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
	bh=7lRgHxk+ggT7mYDZiTmTY5qii7zBDEJJJlhtxHY+B0U=;
	b=drJvGVzPw+e/m6OqL0JCdH7kfUTfiAKBd0G3E0ak2+qm+OeXOrj9Rog4G94VcZUxmJi6
	 4tCsWmWiUJ8aNefmP8ihJScfOKrNPYrSloa/yQKZv94G2oAzWihMXtKvms4gn83bhdDMZ
	 /n4R0BF47COTkNA9PRPlG8gKIqUpErhjiGCeqT0ZND8LNHr+BB9wdlMIAT/L42lpnTTtp
	 Ku1Wa86Rs/pDMVjh1D362Hpnz1T4X81BG5eFDcro3yj3Mq54WolT0fqDtqjSw1VLIlKGu
	 5N1vlF+7cjLsP1xjKl3djYbMnpxwgl39adcMwH34AbPKCUWEQw1S2QfoagB/iBdT9Dg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=Adalogics.com;
	dkim=pass header.d=ADALogics2.onmicrosoft.com header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-ADALogics2-onmicrosoft-com header.b=Qd1cRKY7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797420698;
	bh=7lRgHxk+ggT7mYDZiTmTY5qii7zBDEJJJlhtxHY+B0U=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=INIQcF82pDdlzwvo/boAnRmbA7rM0t2gGHNNz0TzMWrBhVveKLGxRwjusIkWmz70S
	 tK59tftjftelVBYgdOq/GKcU2ae69AzAkYEMVpaIH/quVIS6qcOEZ5NsVHavKoVd1n
	 qQpsydDsjz7jBSw7S2VxSvO6WncLm4vUmvUIPPIr/Of2rc0mQrLiVi/x7httZnzLwZ
	 cWyYsGb7GU1s/6POfwZIeJAEsX/NearwWnsRcwa4NudEtFOJPqI6XQa8VVNa6z5VSX
	 FaREFyMLaoMonp+X+BiuHff+kOJRSg3sbXgEtAxGrroN2NvzUILcImcpqg3wpT6x4O
	 OrWrLyhDWN16g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ECBA040F5B;
	Wed, 16 Dec 2026 11:31:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 898631BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:24:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 61D0D40D88
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:24:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V1FpryVoHo1e for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:24:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 508AB40D7F
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c205::3"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c205::3;
 helo=lo2p265cu024.outbound.protection.outlook.com;
 envelope-from=stephan@adalogics.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=Adalogics.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=ADALogics2.onmicrosoft.com
 header.i=@ADALogics2.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-ADALogics2-onmicrosoft-com header.b=Qd1cRKY7
Received: from LO2P265CU024.outbound.protection.outlook.com
 (mail-uksouthazlp170110003.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c205::3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 508AB40D7F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ADALogics2.onmicrosoft.com; s=selector2-ADALogics2-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7lRgHxk+ggT7mYDZiTmTY5qii7zBDEJJJlhtxHY+B0U=;
 b=Qd1cRKY7pV8UTNmkrrA2BrDPyHryVV8DRDPmeg1ijtihQpMfzbzJoWtqqZMRjs/6YSWwda8xKbYhTgLZ5LQbXF9+uokUyjmMN4M6cE8BLsDAbZBfegEFR0LtycKIQpdFyDJB0DF0liA5oMDsIkR4R6haOLAAcLIwPjoeYldwBrY=
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:da::18)
 by LOBP123MB9024.GBRP123.PROD.OUTLOOK.COM (2603:10a6:600:4be::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 16 Dec
 2026 09:24:38 +0000
Received: from LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31]) by LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
 ([fe80::4fc6:6155:6a5b:ab31%6]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 09:24:38 +0000
From: Stephan Lipp <Stephan@Adalogics.com>
To: "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: David Korczynski <David@Adalogics.com>, Adam Korczynski
 <Adam@Adalogics.com>, Security-cvd <security-cvd@anthropic.com>,
 "lukma@nabladev.com" <lukma@nabladev.com>, "mkorpershoek@kernel.org"
 <mkorpershoek@kernel.org>, "marek.vasut+usb@mailbox.org"
 <marek.vasut+usb@mailbox.org>, "trini@konsulko.com" <trini@konsulko.com>
Subject: U-Boot: THOR USB download overflows the DFU buffer on an ordinary
 oversized transfer (ANT-2026-ZHWTCQZ8)
Thread-Topic: U-Boot: THOR USB download overflows the DFU buffer on an
 ordinary oversized transfer (ANT-2026-ZHWTCQZ8)
Thread-Index: AQHdjT8IYI2ytnJ750e6Um0f5g2o1g==
Date: Wed, 16 Dec 2026 09:24:38 +0000
Message-ID: <LNXP123MB2075163905C7579F41C36130B95E2@LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach: yes
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=Adalogics.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LNXP123MB2075:EE_|LOBP123MB9024:EE_
x-ms-office365-filtering-correlation-id: 62502ad7-9842-465d-999c-08df5b566822
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|10070799003|23010399003|366016|6049299003|376014|18002099003|38070700021|10067099003|261022105027099003|261022075727099003|261022115727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223327099003|261009223027099003|261009221727099003|261009221227099003|261009220027099003|6133799003|56012099006|4053099003|8096899003;
x-microsoft-antispam-message-info: dtQZt5cUtWk13k6okMX/GZ7CDjm78PbwL/Qmtz95BHZZ0IL4pAVxBK3N0mN/rLqlzlBp9DEWJSYCHrSx1ieftAiAEEmnwFKju6DRv1eJT5YDnIDLMV6ZXK1F6+U5PSqgccZ/tu2ppNyInYVSWkKQudOePgn+lnkhypkMHWNj/g3YgQ+RDK1AukmXfNgRs1uZcF9XWFAn0mDnU8KB6YY+8fn58myU2/HH9gVmhD14lzxcn/At7czPCghNJj1yMIu7NcG2G7tu9KnHh6pUQXceXwH7oLnGPXwxcaw84Q9Hd3xzgLBq9f5cEyxbTetbCWn9f59IOOTNRbqthsXjH8DLYtJ1IxZvxTmEdiz00y+cTwoWoJ09NG/c7Po59ZM5fGflFlSm12PCzmCd+Fs67PEuPehWOLANSpKfD2PsWO3LCa8iIIPA4SJLGqXe/UXXjijQCTE3Zt5zr/cELV2jhlqYv/GPc0QiiQ6JuR8dC/0+0Ag9vF1AeDArjjWmvg2i2vHLMqk5ZVRxKRG02LQMSOzJqSFg3zT3v4IsWVoh69VcSVlNB80I3H4mz1bMilvRSMNx81GZn0O8vLWxQwLQoEQmfchEWY3b/da7PB7dLsXYpuKZ6sxKS8otSC6lXYDbw9a2
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(10070799003)(23010399003)(366016)(6049299003)(376014)(18002099003)(38070700021)(10067099003)(261022105027099003)(261022075727099003)(261022115727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223327099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009220027099003)(6133799003)(56012099006)(4053099003)(8096899003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?Windows-1252?Q?A7ykoxywU4aWR7XGcagXZyCGY6BUPs4qbbbaLqwA152b3ihQGXDHXtjN?=
 =?Windows-1252?Q?VfIaB4H1KLezuXplQi5ce2KJaRXQIDpaGZEvC2rar+5ctQvOsIlFoWx4?=
 =?Windows-1252?Q?gZ8kFJYglXZjzBsOtgr0pefiAe85jf5aa73mvUpd1McKA1e2wlSad1MD?=
 =?Windows-1252?Q?4L7YBkSsyBmIrbGhmTOPoewAFTnAkI/oRJDng/x1Phtri1ckzNVyGqSv?=
 =?Windows-1252?Q?u1QqIdt8FkHbvlRUv5LHkFKqRAVz1mv7H4GuAWhIjpubmp/4KzIeleas?=
 =?Windows-1252?Q?gQ5B9b13h4iUNg/KLkh1Ix3jGUmLhWZRg0m2q3XeTfm/AGdWqLJbbwB3?=
 =?Windows-1252?Q?lwxnCXqgD2eh14CTeZj9J4aPW+peguTbKMAF9s4WETYwPfpABN02GwGC?=
 =?Windows-1252?Q?XMO9dSUWyFb8z2jDf97XkNlsgIkagvjVGW6BiqYFW71Pr5UXin9HhuA5?=
 =?Windows-1252?Q?pUO5UZWWS076h/iKn/HuwGgNMQA9rru8Ejs5NcE7mT75Mv1nx+0hQ3c2?=
 =?Windows-1252?Q?qLxxWGoF1Ouyurrrh5/dMqLjCfPGMN1cLQe5G/UNzr556HznXWrEiIvx?=
 =?Windows-1252?Q?cCWPh//TcPsVAexl9s1PvqJfOXg1DVKLKIqPNoqwGMxBbV6VdIqc7FRA?=
 =?Windows-1252?Q?PEDXXdBYaVWA3KaoGtSl+JMITyNVimg2nAU66vRPNg0bDk+OOGFdK/hm?=
 =?Windows-1252?Q?FFM1f+O1jBis00E8S2iM2I3rLzPRWeRtHRSmaxpuoNxc254BV8vxYRgH?=
 =?Windows-1252?Q?mXTT/mQ8OMCBrmZxmA4Q/1RX3WXQsmlOL5dtA7RXdERQPqE0zieyqM/G?=
 =?Windows-1252?Q?d4+Cn+EDNdlwaKD1yBqficBUQ8VnSgjq6+s6vaaFQsTfS3CrDdvvlSqa?=
 =?Windows-1252?Q?9DhC9DmK4i+4pUxp9kFXME+yidehuP1Wg7ciF8mH9k9eY5PVXJpVF1D5?=
 =?Windows-1252?Q?Bj5DDngHtcMqJaXNH1Tw5fEzi8Tbo4IOqmy5MgHxx3X9mL7XWR81TUes?=
 =?Windows-1252?Q?LQiJmCILzWRG535Y0K/7PYEg53wAt/Ueuwi8hxAXVCU71H9xejIVB47d?=
 =?Windows-1252?Q?Cf4IdRgNexk1nn7o4SYcraIGE2hS2pHwejrOVhh2R/EhEO+YRB72h3Ib?=
 =?Windows-1252?Q?Ru3z5fEpUjdCceYKrLH0twEamjbBqLW1qLFDxujR7gG2ErfbUv/Gglll?=
 =?Windows-1252?Q?8YIJSkMcMswDB+Wis9QQg8U9dszr6nFGRLl+rPkT10Wm8mMcnkSeZtCW?=
 =?Windows-1252?Q?GxoAJvwth6+RD5uEKYdl6QyFob23npbv5sDwRVevGshgysEDMBXeX4tA?=
 =?Windows-1252?Q?5BW9iyuq7Lfui0pyF1tUKjvefghDSdPhlratt+r2qEPKrEKdbSvUd1ic?=
 =?Windows-1252?Q?/0VJIx6mNlRj/rZIgz5SY40Jg7KHcHHHE2MIZGO/2dOCWAljsi6BpGp5?=
 =?Windows-1252?Q?URInExyrsvWfye4ZlPbnmOuvyPEUcDoZ15/kpMWgG46u9L+G2Ml2w8ZS?=
 =?Windows-1252?Q?EhjYQsL06JTTy1Ip4lnSoixoNymXzrvhKfcC0XQ0xALxD30U0z1CuSuC?=
 =?Windows-1252?Q?yIk4IdlM8PzSw70Nznzqae/ifEpIf+6aKSc52UTu8ojjOwXOeWbOlieJ?=
 =?Windows-1252?Q?+5h7iUljuu5Lpy+2Gl/+x061pHdpxK6EwujylB2momkjvKRpD63/OPBh?=
 =?Windows-1252?Q?Zrxplw5bSZ57osOc+ZShFyBa96y06bCUm8LRVl/sLf9biiLOvNHIsoYm?=
 =?Windows-1252?Q?n7JRasCa7EuzkLTT5wZ9MYhu5OALQsBzu3Na5K7ZPz8bdh6tsTYZ+ZPR?=
 =?Windows-1252?Q?vIJ1S9MpFOC9txX6FDBcVcucZ1Ownu02IgKPjprre2NEmzVc34PIXWA+?=
 =?Windows-1252?Q?WFUvq2Zr//2TA0HibCVNK6n17wL580Y9yG6Ymw9ITl5frtU4UE6QMXz9?=
 =?Windows-1252?Q?sbTmXwA2?=
x-ms-exchange-antispam-messagedata-1: 0l9XPlSCfRiY3g==
Content-Type: multipart/mixed;
 boundary="_004_LNXP123MB2075163905C7579F41C36130B95E2LNXP123MB2075GBRP_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: Adalogics.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LNXP123MB2075.GBRP123.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 62502ad7-9842-465d-999c-08df5b566822
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 09:24:38.2136 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 4a262c48-49eb-487e-893b-c5902e6682ae
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BLvYFgsT917Ps6tj+kTkc890W0uoiwxQIVBYt+ov1Ma7cZiLBmvzPJgTNE8zf4UEeRJzIPzCe8K5GiSS04HMgQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LOBP123MB9024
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

--_004_LNXP123MB2075163905C7579F41C36130B95E2LNXP123MB2075GBRP_
Content-Type: multipart/alternative;
	boundary="_000_LNXP123MB2075163905C7579F41C36130B95E2LNXP123MB2075GBRP_"

--_000_LNXP123MB2075163905C7579F41C36130B95E2LNXP123MB2075GBRP_
Content-Type: text/plain; charset="Windows-1252"
Content-Transfer-Encoding: quoted-printable

Hello,

I want to report a heap buffer overflow in the THOR USB download gadget: `d=
ownload_head()` writes host-supplied bytes into the DFU transfer buffer and=
 flushes only every 32 MiB, while every in-tree board that enables THOR all=
ocates a smaller buffer, so a transfer just over the buffer size overflows =
it before the first flush.

The affected code is `drivers/usb/gadget/f_thor.c`. A self-contained reprod=
ucer is attached (`ANT-2026-ZHWTCQZ8-e2e.zip`), built against the real upst=
ream source pinned at `496cb67596cf83a0c75a9ccf138c6fb4069c730f`.

This issue was found by Anthropic using Claude to study the security of ope=
n-source software; I am from Ada Logics and have validated it myself.

## Summary

`download_head()` receives 1 MiB THOR packets and advances `buf +=3D packet=
_size`, flushing only every `THOR_STORE_UNIT_SIZE` (32 MiB), regardless of =
the real buffer size. `thor_file_size` (`total`) comes straight from the ho=
st's `RQT_DL_INIT`/`FILE_INFO` request data, never checked against the allo=
cation. No malformed field is needed: an ordinary download whose advertised=
 size exceeds the buffer overflows it, because the flush boundary is unrela=
ted to the buffer's actual size.

## Location

- `download_head` =97 advances `buf` past the real allocation before the 32=
 MiB flush: [`drivers/usb/gadget/f_thor.c` L150-L216](https://github.com/u-=
boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/drivers/usb/gadge=
t/f_thor.c#L150-L216).
- `THOR_PACKET_SIZE` / `THOR_STORE_UNIT_SIZE` =97 the fixed 1 MiB / 32 MiB =
constants: [`drivers/usb/gadget/f_thor.h` L121-L122](https://github.com/u-b=
oot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/drivers/usb/gadget=
/f_thor.h#L121-L122).
- `dfu_get_buf` / `dfu_get_buf_size` =97 the real allocation, from `CONFIG_=
SYS_DFU_DATA_BUF_SIZE` (default 8 MiB), never consulted above: [`drivers/df=
u/dfu.c` L199-L238](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c=
75a9ccf138c6fb4069c730f/drivers/dfu/dfu.c#L199-L238).
- `process_rqt_download` =97 sets `thor_file_size` from the host's USB requ=
est data, no upper bound: [`drivers/usb/gadget/f_thor.c` L200-L260](https:/=
/github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/dri=
vers/usb/gadget/f_thor.c#L200-L260).

## Root Cause

```c
// download_head(), simplified: total is attacker-controlled, buf is never =
bounds-checked
while (total - rcv_cnt >=3D packet_size) {
    /* writes packet_size bytes at buf, buf +=3D packet_size */
    rcv_cnt +=3D packet_size;
    if (rcv_cnt % THOR_STORE_UNIT_SIZE =3D=3D 0) /* 32 MiB, fixed, not tied=
 to the real buffer */
        dfu_write(...);                      /* only flush point; resets bu=
f */
}
```

`buf` is bounded only by the 32 MiB stride, never by `dfu_get_buf_size()` (=
default 8 MiB). A `total` above the real allocation and below 32 MiB writes=
 straight past it.

## Impact

A USB host streaming an ordinary oversized download gets a controlled-data =
heap write past the DFU buffer, before any image verification runs. I repro=
duced the out-of-bounds write itself; I have not re-tested the further clai=
m that it forges dlmalloc chunk headers into an arbitrary-write primitive e=
nabling code execution and secure-boot bypass =97 only the primitive it bui=
lds on was demonstrated by us. The precondition is a USB host attached to a=
 device in THOR download mode; I leave the final severity to you.

## Reachability / Scope

Four in-tree defconfigs enable `CONFIG_USB_FUNCTION_THOR`: `amd_versal2_vir=
t` and `xilinx_versal_virt` (24 MiB buffers), `xilinx_versal_net_virt` and =
`syzygy_hub` (8 MiB). All sit below the 32 MiB flush stride, so every THOR-=
enabled board in tree is affected; there is no safe configuration among the=
m. I have not re-tested that `thordown` is also reached automatically via t=
he `BOOT_TARGET_DEVICES` fallback on the Xilinx boards, nor that Samsung TH=
OR boards (trats/odroid) are unaffected via a 32 MiB buffer.

Reproduced at `496cb67596cf83a0c75a9ccf138c6fb4069c730f`. Upstream `main` h=
as since advanced to `b7a17dff7bd4f8d0eb11c44f97a404660fd8efb3`, but `f_tho=
r.c` is byte-identical between the two, so this is live on current `main` u=
nchanged.

## Validated Evidence

Unit harness compiling the real `f_thor.c` under ASan: a control transfer o=
f 1 MiB completes cleanly, ruling out a harness artifact; an attack transfe=
r of 16 MiB against the real 8 MiB `dfu_get_buf()` allocation overflows imm=
ediately.

```console
--- CONTROL (benign, total < DFU buffer) ---
[CONTROL] download_head() returned 1048576 (no overflow detected)
--- CONTROL completed cleanly (as expected) ---

--- ATTACK (total > DFU buffer, < flush stride) ---
=3D=3D8=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address 0x6da=
5460fb800
WRITE of size 1048576 at 0x6da5460fb800 thread T0
    #2 in usb_ep_queue .../include/linux/usb/gadget.h:368:9
    #3 in thor_rx_data drivers/usb/gadget/f_thor.c:554:12
    #4 in download_head drivers/usb/gadget/f_thor.c:172:13
0x6da5460fb800 is located 0 bytes after 8388608-byte region [0x6da5458fb800=
,0x6da5460fb800)
allocated by thread T0 here:
    #1 in dfu_get_buf .../harness.c:54:26
    #2 in download_head drivers/usb/gadget/f_thor.c:158:26
```

## Reproducer (attached: `ANT-2026-ZHWTCQZ8-e2e.zip`)

```console
unzip ANT-2026-ZHWTCQZ8-e2e.zip && cd ANT-2026-ZHWTCQZ8
docker build -t ant-2026-zhwtcqz8 reproducer/
docker run --rm ant-2026-zhwtcqz8
```

The container clones u-boot at the pinned commit, builds `reproducer/harnes=
s.c` against the real, unmodified `f_thor.c`, and drives `download_head()` =
with a stub DMA queue standing in for the USB device controller (sandbox ha=
s no UDC); `req->buf`/`req->length` are set by the real `thor_set_dma`, so =
the overflowing arithmetic is the driver's own. The full USB host-to-gadget=
 wire path is not emulated end to end.

## Disclosure, Credit and OSS Scanner

Found by Anthropic using Claude to study the security of open-source softwa=
re, validated manually by Ada Logics. Please credit Claude and Ada Logics.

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

--_000_LNXP123MB2075163905C7579F41C36130B95E2LNXP123MB2075GBRP_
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
I want to report a heap buffer overflow in the THOR USB download gadget: `d=
ownload_head()` writes host-supplied bytes into the DFU transfer buffer and=
 flushes only every 32 MiB, while every in-tree board that enables THOR all=
ocates a smaller buffer, so a transfer
 just over the buffer size overflows it before the first flush.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
The affected code is `drivers/usb/gadget/f_thor.c`. A self-contained reprod=
ucer is attached (`ANT-2026-ZHWTCQZ8-e2e.zip`), built against the real upst=
ream source pinned at `496cb67596cf83a0c75a9ccf138c6fb4069c730f`.</div>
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
`download_head()` receives 1 MiB THOR packets and advances `buf +=3D packet=
_size`, flushing only every `THOR_STORE_UNIT_SIZE` (32 MiB), regardless of =
the real buffer size. `thor_file_size` (`total`) comes straight from the ho=
st's `RQT_DL_INIT`/`FILE_INFO` request
 data, never checked against the allocation. No malformed field is needed: =
an ordinary download whose advertised size exceeds the buffer overflows it,=
 because the flush boundary is unrelated to the buffer's actual size.</div>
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
- `download_head` =97 advances `buf` past the real allocation before the 32=
 MiB flush: [`drivers/usb/gadget/f_thor.c` L150-L216](https://github.com/u-=
boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/drivers/usb/gadge=
t/f_thor.c#L150-L216).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `THOR_PACKET_SIZE` / `THOR_STORE_UNIT_SIZE` =97 the fixed 1 MiB / 32 MiB =
constants: [`drivers/usb/gadget/f_thor.h` L121-L122](https://github.com/u-b=
oot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/drivers/usb/gadget=
/f_thor.h#L121-L122).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `dfu_get_buf` / `dfu_get_buf_size` =97 the real allocation, from `CONFIG_=
SYS_DFU_DATA_BUF_SIZE` (default 8 MiB), never consulted above: [`drivers/df=
u/dfu.c` L199-L238](https://github.com/u-boot/u-boot/blob/496cb67596cf83a0c=
75a9ccf138c6fb4069c730f/drivers/dfu/dfu.c#L199-L238).</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
- `process_rqt_download` =97 sets `thor_file_size` from the host's USB requ=
est data, no upper bound: [`drivers/usb/gadget/f_thor.c` L200-L260](https:/=
/github.com/u-boot/u-boot/blob/496cb67596cf83a0c75a9ccf138c6fb4069c730f/dri=
vers/usb/gadget/f_thor.c#L200-L260).</div>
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
// download_head(), simplified: total is attacker-controlled, buf is never =
bounds-checked</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
while (total - rcv_cnt &gt;=3D packet_size) {</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; /* writes packet_size bytes at buf, buf +=3D packet_size */</=
div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; rcv_cnt +=3D packet_size;</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; if (rcv_cnt % THOR_STORE_UNIT_SIZE =3D=3D 0) /* 32 MiB, fixed=
, not tied to the real buffer */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; &nbsp; &nbsp; dfu_write(...); &nbsp; &nbsp; &nbsp; &nbsp; &nb=
sp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;/* only flush point; resets bu=
f */</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
}</div>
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
`buf` is bounded only by the 32 MiB stride, never by `dfu_get_buf_size()` (=
default 8 MiB). A `total` above the real allocation and below 32 MiB writes=
 straight past it.</div>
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
A USB host streaming an ordinary oversized download gets a controlled-data =
heap write past the DFU buffer, before any image verification runs. I repro=
duced the out-of-bounds write itself; I have not re-tested the further clai=
m that it forges dlmalloc chunk
 headers into an arbitrary-write primitive enabling code execution and secu=
re-boot bypass =97 only the primitive it builds on was demonstrated by us. =
The precondition is a USB host attached to a device in THOR download mode; =
I leave the final severity to you.</div>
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
Four in-tree defconfigs enable `CONFIG_USB_FUNCTION_THOR`: `amd_versal2_vir=
t` and `xilinx_versal_virt` (24 MiB buffers), `xilinx_versal_net_virt` and =
`syzygy_hub` (8 MiB). All sit below the 32 MiB flush stride, so every THOR-=
enabled board in tree is affected;
 there is no safe configuration among them. I have not re-tested that `thor=
down` is also reached automatically via the `BOOT_TARGET_DEVICES` fallback =
on the Xilinx boards, nor that Samsung THOR boards (trats/odroid) are unaff=
ected via a 32 MiB buffer.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Reproduced at `496cb67596cf83a0c75a9ccf138c6fb4069c730f`. Upstream `main` h=
as since advanced to `b7a17dff7bd4f8d0eb11c44f97a404660fd8efb3`, but `f_tho=
r.c` is byte-identical between the two, so this is live on current `main` u=
nchanged.</div>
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
Unit harness compiling the real `f_thor.c` under ASan: a control transfer o=
f 1 MiB completes cleanly, ruling out a harness artifact; an attack transfe=
r of 16 MiB against the real 8 MiB `dfu_get_buf()` allocation overflows imm=
ediately.</div>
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
--- CONTROL (benign, total &lt; DFU buffer) ---</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
[CONTROL] download_head() returned 1048576 (no overflow detected)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
--- CONTROL completed cleanly (as expected) ---</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
--- ATTACK (total &gt; DFU buffer, &lt; flush stride) ---</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
=3D=3D8=3D=3DERROR: AddressSanitizer: heap-buffer-overflow on address 0x6da=
5460fb800</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
WRITE of size 1048576 at 0x6da5460fb800 thread T0</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; #2 in usb_ep_queue .../include/linux/usb/gadget.h:368:9</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; #3 in thor_rx_data drivers/usb/gadget/f_thor.c:554:12</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; #4 in download_head drivers/usb/gadget/f_thor.c:172:13</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
0x6da5460fb800 is located 0 bytes after 8388608-byte region [0x6da5458fb800=
,0x6da5460fb800)</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
allocated by thread T0 here:</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; #1 in dfu_get_buf .../harness.c:54:26</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
&nbsp; &nbsp; #2 in download_head drivers/usb/gadget/f_thor.c:158:26</div>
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
## Reproducer (attached: `ANT-2026-ZHWTCQZ8-e2e.zip`)</div>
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
unzip ANT-2026-ZHWTCQZ8-e2e.zip &amp;&amp; cd ANT-2026-ZHWTCQZ8</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
docker build -t ant-2026-zhwtcqz8 reproducer/</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
docker run --rm ant-2026-zhwtcqz8</div>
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
The container clones u-boot at the pinned commit, builds `reproducer/harnes=
s.c` against the real, unmodified `f_thor.c`, and drives `download_head()` =
with a stub DMA queue standing in for the USB device controller (sandbox ha=
s no UDC); `req-&gt;buf`/`req-&gt;length`
 are set by the real `thor_set_dma`, so the overflowing arithmetic is the d=
river's own. The full USB host-to-gadget wire path is not emulated end to e=
nd.</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
## Disclosure, Credit and OSS Scanner</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 11pt; c=
olor: rgb(0, 0, 0);">
Found by Anthropic using Claude to study the security of open-source softwa=
re, validated manually by Ada Logics. Please credit Claude and Ada Logics.<=
/div>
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

--_000_LNXP123MB2075163905C7579F41C36130B95E2LNXP123MB2075GBRP_--

--_004_LNXP123MB2075163905C7579F41C36130B95E2LNXP123MB2075GBRP_
Content-Type: application/x-zip-compressed; name="ANT-2026-ZHWTCQZ8-e2e.zip"
Content-Description: ANT-2026-ZHWTCQZ8-e2e.zip
Content-Disposition: attachment; filename="ANT-2026-ZHWTCQZ8-e2e.zip";
	size=8587; creation-date="Wed, 16 Dec 2026 09:24:23 GMT";
	modification-date="Wed, 16 Dec 2026 09:24:24 GMT"
Content-Transfer-Encoding: base64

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

--_004_LNXP123MB2075163905C7579F41C36130B95E2LNXP123MB2075GBRP_--
