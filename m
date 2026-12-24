Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830A9606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=oSoLTxRH;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=LqbGCEYm;
	dkim=pass (1024-bit key, unprotected) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=b1HPOdLj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F42F60A51;
	Thu, 24 Dec 2026 15:02:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dGZToXm5X28C; Thu, 24 Dec 2026 15:02:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 408206082C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124533;
	b=g0mFw+0eNH8Nrw8qDw24kwK9baEec91c8JGlSUSpd+9W0HKYVA6VgojKfwm90mog15U+
	 YXzbjef6Qi8mWW2Z9WknMv0VbY7Bry+QCxGFTQDLR9f3QbxYcEkvP2uCLEiTeCDePSz7J
	 J0s8BqsJAxqcDII3pUqGpJjEddG8YRix3qSCgT/EwBU4RYKoinGSG7ecg/A0prM95rzsB
	 3ImJbbjGvjgpWfVGvV+IgWAk6hcRtgVQx/m1rWLFj9PD0tBtFX6086ooN3fykRg6sLrS0
	 YTFA1PNoF8zgpbnXMoQVbfnI/NVvFwRR+q2BAEPcEOftkpYurg+R9JC/IGBRjzHRG+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124533;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Received:
	 Received:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=XcIfsVmdSh/ZCDipYKQAUA1hTHRIQvZGr81a9CKih6g=;
	b=eOOmaHQ7arN07JsAJaQmdEgTKIgwwfo9R/QAMsuvZvrsNl0pVHDvQTr8xKTOhZevYayc
	 XCxDNJPrCGpiOkm3LZ97aBY8Xw6XQMIZEoTka6WSqhvPfHN1TmCLBmGXz36y2+4zplZRh
	 PIbpprCL3o9Xe5pW1fgIU2I4v9+DoU6vPkB52Jk627KTx/ls6jdBPvyKkeF5sMxBM4zXe
	 YTPuBPdCJMpt27glfjALC2fl6B6I+MI/3qbruMpY5MQzrwJrpmLbrP7Ag3ju4upgGCrlA
	 uMJ/29yb424PIQPzs96K+b2jXa0rodktT8ZwcyduJwiXE89Fkcvt/YbDH1+d2IkDP+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124533;
	bh=XcIfsVmdSh/ZCDipYKQAUA1hTHRIQvZGr81a9CKih6g=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oSoLTxRH0w+iXhqmeFJloYn/F/ZUAhAfm2fD+U6CsGTSVbUlmFkAzQ3zn2fICgw3/
	 KOSo4pH9NeuYPMAlpB5NXVPYQq+7sg4mwNyds+NpFMop3HacKbAtY3cTJpCxm75nU3
	 M8mFWhOccLsz6XeAL27TELXGMQh5NplhgndjdglNPtLLEGi97YJY9p8gbGiIyfWwow
	 c2Dk2WYveobbX8yKnSlkfsGmvOprIownnWce0IDt06Ev7t4GumuU/4yv7AUElQz4Cq
	 ZngGscksVev+yHtZoX2qbseU2TbNv2CMLRGCk1KiPI/bScTuCl/R5WD5FGunS8xAPV
	 nrCGesLK1/9+A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 408206082C;
	Thu, 24 Dec 2026 15:02:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 77BFA2F5
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:11:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 71F3080DEB
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:11:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yf39Zaz6vpsd for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 06:11:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D734980D83
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:18f0:1e00:4::6"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:18f0:1e00:4::6;
 helo=smtp14.infineon.com; envelope-from=takahiro.kuwano@infineon.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=infineon.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=infineon.com
 header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=LqbGCEYm;
 dkim=pass (1024-bit key,
 unprotected) header.d=infineon.onmicrosoft.com
 header.i=@infineon.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-infineon-onmicrosoft-com header.b=b1HPOdLj
Received: from smtp14.infineon.com (smtp14.infineon.com
 [IPv6:2a00:18f0:1e00:4::6])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D734980D83
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
 t=1798092703; x=1829628703;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=TuT/ELT62MFGWDdbnG+dC/Iuo67smEq9CoRUBQdZgLA=;
 b=LqbGCEYmMZskN/SwQV9pyIVT9vOt7BCRIambRzNv04wT9meAD2vO5oHH
 bdTW0DmOlo/J2uTfB45h7eoN5H2QRFaYOyYf4lOdDObbVpF9VE6gmd2cS
 vQBED9DHUn9tu+s4gFIlZV1kGB6Ou7LjsDjJeAVxOTHJnLEzQ+WvrsDSt c=;
X-CSE-ConnectionGUID: 9T9cBx6MSju2fKB2VqU8mQ==
X-CSE-MsgGUID: dQ3UbtDRQmyU4nx3DM/smg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="161934489"
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; d="scan'208";a="161934489"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE819.infineon.com) ([172.23.29.45])
 by smtp14.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 07:11:39 +0100
Received: from MUCSE836.infineon.com (172.23.7.108) by MUCSE819.infineon.com
 (172.23.29.45) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 07:11:38 +0100
Received: from MUCSE821.infineon.com (172.23.29.47) by MUCSE836.infineon.com
 (172.23.7.108) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 07:11:37 +0100
Received: from DMUCS0010.ifxdmz.net (10.32.24.68) by MUCSE821.infineon.com
 (172.23.29.47) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 24 Dec 2026 07:11:37 +0100
Received: from DB3PR08CU002.outbound.protection.outlook.com (40.93.64.85) by
 ifxsmtp-edge.infineon.com (10.32.8.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 07:11:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XcIfsVmdSh/ZCDipYKQAUA1hTHRIQvZGr81a9CKih6g=;
 b=b1HPOdLj/jfz7Ek5Jh4G9xASIqw3YGLb9HhzwZn+dHOvrrgRPuI0yo223arecwyaNIA2IFz/DXTwOVhjsKsSKXdTozMSYsn9WXENigM9xM9q4Of8Z801iU8OiWq2qDgIFY6NzUd2DBa9qIlrzj02KsKEpgfYKSUqiElv4je7rko=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by AM9PR03MB7491.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 06:11:36 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 06:11:36 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <joshua.yeong@starfivetech.com>, <u-boot@lists.u-boot-project.org>
CC: <trini@konsulko.com>, <vigneshr@ti.com>
Subject: RE: [PATCH 4/5] mtd: spi-nor: Mark the Winbond w25q01nw-im as lockable
Thread-Topic: [PATCH 4/5] mtd: spi-nor: Mark the Winbond w25q01nw-im as
 lockable
Thread-Index: AQHdiJo0xZvIq4YkEkekoh0epxc8XbdrxVdw
Date: Thu, 24 Dec 2026 06:11:36 +0000
Message-ID: <MA9PR03MB672438FD75A55C3F51DD7CAE769326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261210113203.2109221-1-joshua.yeong@starfivetech.com>
 <20261210113203.2109221-5-joshua.yeong@starfivetech.com>
In-Reply-To: <20261210113203.2109221-5-joshua.yeong@starfivetech.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|AM9PR03MB7491:EE_
x-ms-publictraffictype: Email
client-request-id: 0035d80f-26fd-4455-a21b-d11db2bafbeb
request-id: 3a4db6b7-acfa-4457-cbf1-08df6184c40f
x-ms-office365-filtering-correlation-id: 3a4db6b7-acfa-4457-cbf1-08df6184c40f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|4143699003|56012099006|38070700021|11063799006|18002099003|22082099003|10067099003|261022075727099003|261009223027099003|261021123027099003|261026121527099003|261021121427099003|261102123227099003;
x-microsoft-antispam-message-info: F6y16RQsEZh4ioOCs0ZqqqVE7dzWfT2rdOxHVr7Pzsy3EaTqbXft6MbTXZR1shYSe1Mfx26kPBAzytwsP8AZ1Ytu2Ba4mjIzhf3aDG/cUuGA7fN8LT6A4NzbWv35IK3SkVNOIiAg2t0wKYeBIdI91aKQBHBxTDp5yoauYWPJ6T/RexU+oVNXiyJ29qlz6Izyus54XUROtnXlkzsNzXioLi3pK9UnnikZ3V1XRqpRtf/6RHx0Pw2O1Gm4I6WdZ7taNPHNcp16vwVVGwIs7o9EFSXoqUbXRZ0lT9qGzkzP92tt+AQRZWds/lhELB50QUB68XaSEqwDdEgIsoucLhZ4GDMPTPuqHKnqg4UaM18CWrji3GgAHFl9lur8S0WUmNAW4ESzx58WV5+3N3TokUJnzZ40KuImnKhOe2+CuAu7r8lf2tKWa8cJSiNCqqBiv4YfvF8BKADW96cQfZ0qk77s08Itr3sOF486e0jH6eO8wLUGzil/XujFNm2BqfLzEpsl3aTGHD0ML4QYMJFqyaev5hxRsN6aKnqOtpbzHN2EEE/nK+M8kFlJLPvgJUyoBCFDARJmaRBS3JCX6jDMbnIbRPS3KOjQ7ZlpsNQcxSK2mM5/KePuGAEPeqkX60H0a3SBn2raXXeNz38+sSobAZm4Am0b8pEdNFTezyfP/RjjWXE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(4143699003)(56012099006)(38070700021)(11063799006)(18002099003)(22082099003)(10067099003)(261022075727099003)(261009223027099003)(261021123027099003)(261026121527099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?S4xwjekhdnKG64DmCvdHAT0mnFn6FOAiJj7ArvvVaqs7LT/dIyrukNzBu7pe?=
 =?us-ascii?Q?hrnOwxUJP1skvC3d7D0VQHaF65sulxOe6NqzcpC/X++33hPepJ1wzfux2wsj?=
 =?us-ascii?Q?vM1NwhTFjsOlrqZxUWhM5Ar9xrke9KBAVDbdH9jSwJHRqEsvUItPEIFBI93C?=
 =?us-ascii?Q?1DV2NSUU0zM+Mj01+e/ZtXG6dJnld/nzhHF4I0jF8v+bW1smohGegIrV88nt?=
 =?us-ascii?Q?5wn25f8VXNAUq3SrTiTa4rnN5Ln8iq6yHAHOa2pipHG4yALdhQvaUXSp0ZaU?=
 =?us-ascii?Q?nWRHhD2bmC/yG6XSWnR3TxxLE6zEuURgboKqP0+l3N+szgr0O/g6dwUJp23U?=
 =?us-ascii?Q?uO3tFIF0BC5T6QVepDe/Krs7QJsBl89Xh+HpUi97m5hsWwyArGqGo733d6tP?=
 =?us-ascii?Q?Ey9Pwhw8FP+074JhQGPdvF9hKgzaVLJ58ASfdogak32qJ3J18H9augyxYaku?=
 =?us-ascii?Q?QbycSU0x+dFk87XsE4oAlxQ0of21mblqTdbl//aT4YPd7xBvDM8da/6dIkv4?=
 =?us-ascii?Q?ZeNk6v4agfIZHDT24rTXKraXaHtRkjL5zOiKzugj9eRihDnsPLXO0/06PGH0?=
 =?us-ascii?Q?wIbRCvPD/yIYGpxZglsReJR6PAUa3S6pdJuN4hN2kx8q4oKW8lTI9B1cDoiE?=
 =?us-ascii?Q?H9ZMm8rbQm1IdSF4s75+1+z6UWG3+PAM9NXKg9nzdOvxjdWcPeSn2J1ZhVid?=
 =?us-ascii?Q?lr/twKGYgnqpGbl2vDpHShM7L/G7KeC9UqFqJJYYlHHi9xd+uXG62/AskFPk?=
 =?us-ascii?Q?HSnkh3w0WAUW1XyVlPpKYjZssOz0eGFDQ+FXFVTAf0CALFq95dsNgzt2rIIZ?=
 =?us-ascii?Q?Zhc/+x/6lGZsqCN4v9UqjroxYLfUVR6LGvHHKr/r3dsDaBCjsobuhN5hgtbZ?=
 =?us-ascii?Q?bhl4j1pkZkQtxwvlDbBCJo7CTzYipBcp9ivAMJY1Aoszjhc/dMXy0FgMnD9n?=
 =?us-ascii?Q?trF+dVUXZ/wqiEi5dkubF7I+gDlnJzHlQ0jiOekbu+qtLeMisrDXFjtrlrY4?=
 =?us-ascii?Q?aJSqbCowLCZN8UoNpfEZCQJjk8MiBvBJX7SEtw9yPYlyIFzfFpY/YOGFx8KH?=
 =?us-ascii?Q?irw56l5wFuB7HBtO6LJ70oLv2nud2MeekG1n3w7l7IZibeVGKwgzQ4eaXLHe?=
 =?us-ascii?Q?80eCBzeDzmhyM9KggqhvduXeZoUv9wzMp1fmE1V6TUPk9HpONYoHs1Y854Uz?=
 =?us-ascii?Q?+i/DX/CwEBEocy3jkMlZIg7Ta1+HlUvCPVvXiJHAJXD0KrXdGO9nF+HwQJQ0?=
 =?us-ascii?Q?7I636OBjY4IbB7DO0yPwsVA5APvyaTFxTwFj5tARrxJcP7q9OVz0sf55pjMY?=
 =?us-ascii?Q?e0aVY1OHYVRtrt8MJHyguLe1e8HbzIeI6JWTLUU2pev/PtFTfnU24ggctr6C?=
 =?us-ascii?Q?iIRc9Fb4/T8whpbqWqSZTjKMvgYoRYuK1phY0NJFLWFfeR9slokVvlOXZBhR?=
 =?us-ascii?Q?cTeX+UfNaLcJIFx/Iskg1VwsM0vihogG7H2wmL8bhvYPe6mikZ8Fxf7FMhJO?=
 =?us-ascii?Q?Sn8dGS7fQhGqJd5YfW7w1AGN6RenwCWv8vRCjdgwyF+nwgHV/dE8OC7Pnf0N?=
 =?us-ascii?Q?oXUpTiKQ8IZ+IMvETvk9FL5wtgkNGTV+u35v1g3/U+wIHMhjr15IfikBc1nE?=
 =?us-ascii?Q?r1D32C4un/jFD7T9t0m4bfzjENHQ02eKObHyUd2ATIwxW6x75/6uvaD0tB2Q?=
 =?us-ascii?Q?gHCx5721rCfTHYxrNFh70t1arAfgztC47WY7cwqnvrSxM/gs0xtC8r/kbQn+?=
 =?us-ascii?Q?Tj2sKGv3NzYbGbWjf2+KWh/oLkoOsSs=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ohHy9zdLNrPGKj8qU+bGxBvyVjf96Ms9Mezcyj5I7B7vpQhwNcMHPrubEDcp+sVjebLPTMmVHza8B0suSne3NLknzM9e3iDfkk/++Egi116N9LbzltOg3YZIBAUL4MOW/z7I01m1kKZn3gzD2uvmJb/PaHH088OXap0DRrkX8fO5v1gDJ0Puq7mbYAam0HKBwH3QynMwTb2kcFGIjiBcT7fYmzjOjY+7M2ug37eWjD/XbHbbG7HYFROGW21PmutRrivIl8nKhj1PmFru2jY20E+3R3im5CRrARzrO7r5YOHXFNUvZnu2pv4Zb7oq7hJhcn+9ogtS/8UqnAGRx30d9Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a4db6b7-acfa-4457-cbf1-08df6184c40f
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 06:11:36.2549 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /DZghYBHjKJPY0ng+sln37rrcMRDjOy8jQXok3hkiINPCY9QDCdRh0AJxgl5p6Goeq2wdSeG1mpvwyzoPRaArweOd2/kuiSC3JqNdY6ZPn8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR03MB7491
X-OriginatorOrg: infineon.com
X-Mailman-Approved-At: Thu, 24 Dec 2026 15:02:11 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add SPI_NOR_HAS_LOCK and SPI_NOR_HAS_TB to the w25q01nw-im, like the
> w25q512nw parts above it, so that sf protect works on it. Wrap the
> entry like its neighbours.
>=20
> Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
> ---
>  drivers/mtd/spi/winbond.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/mtd/spi/winbond.c b/drivers/mtd/spi/winbond.c
> index d1030959b2c..19aed307273 100644
> --- a/drivers/mtd/spi/winbond.c
> +++ b/drivers/mtd/spi/winbond.c
> @@ -136,7 +136,11 @@ static const struct flash_info winbond_nor_parts[] =
=3D {
>         { INFO("w25h01nw-am", 0xefa021, 0, 64 * 1024, 2048, SECT_4K | SPI=
_NOR_DUAL_READ | SPI_NOR_QUAD_READ) },
>         { INFO("w25h02nw-am", 0xefa022, 0, 64 * 1024, 4096, SECT_4K | SPI=
_NOR_DUAL_READ | SPI_NOR_QUAD_READ) },
>         { INFO("w25q01nw-iq", 0xef6021, 0, 64 * 1024, 2048, SECT_4K | SPI=
_NOR_DUAL_READ | SPI_NOR_QUAD_READ) },
> -       { INFO("w25q01nw-im", 0xef8021, 0, 64 * 1024, 2048, SECT_4K | SPI=
_NOR_DUAL_READ | SPI_NOR_QUAD_READ) },
> +       {
> +               INFO("w25q01nw-im", 0xef8021, 0, 64 * 1024, 2048,
> +                       SECT_4K | SPI_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
> +                       SPI_NOR_HAS_LOCK | SPI_NOR_HAS_TB)
> +       },

Per datasheet [1], this chip has 4 BPs in SR[5..2] and TB in SR[6].
Currently the u-boot only supports 3 BPs in SR[4..2] and TB is SR[5].
So, the protection shouldn't work as expected on this chip. Could you
please check this?

Thanks,
Takahiro

[1] https://www.winbond.com/hq/support/documentation/downloadV2022.jsp?__lo=
cale=3Den&xmlPath=3D/support/resources/.content/item/DA00-W25Q01NW_1.html&l=
evel=3D1

