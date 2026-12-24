Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C5D606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=URZObKLh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=gQxuBdVp;
	dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=Du07eH9K
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 40DD340BA1;
	Thu, 24 Dec 2026 15:02:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nF7K3uzedDO3; Thu, 24 Dec 2026 15:02:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B9B0540B7D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124534;
	b=Ozk6+YdW9rct2BtxU3q+ZxSmqfTC6XJ0MbGaHu435fACAT7BZ83JgH1YlHnAKddn7IN8
	 7ZYYsQy18SbEoasdOKrDLvv/pp9/G6a8vR602xRMGIr/vHKfqMrJt/XPSxiLBwbrLpir4
	 bVfbPCoYwwXyHbbfW3mjEIrJkqA0F9O9GcD8+fY1ngODO47/6G66NcsDMdMmbo6FoEF8r
	 EEzPAqBpZBYZqTeOj8UMcX+64QQ5UKH31ORPIahhKPCJmV7+XuG34WZPiit6+FpP0kpOL
	 Jrn94LAl2hTFCEHjlTKAJJ4wC2F1zocWji5Zoiep0jnkI1vBFgtDWhShtVGSOVmllMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124534;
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
	bh=TP9QWS/VU5xfZJd5EaOGtvAmHnyXPZaoT9NK0pgvJ1Q=;
	b=CyCoU7EtrLNcOhhR+U3Z3GVMtKr/8Ge7M5f/g2qsX2a2z5Kq1NB3CSURSKEm1kchOQv3
	 0muheHQOhwSz9AAUu0upQnlEkzWrERXPHMCEqkXYdXPEdXwZI4uX6KgASFYwajzQgAKqi
	 oQDGXPmKOC0gcIzNIqEpNyQAzPRmpgsylXRGM78CuKOk+nPKmyOMcannhw35NHLoW7s9G
	 TZR9OAeAYfT4YRnegjs2UGEF2wa8Gue8elSeGiXdE/Frlbsmu7TzZwO++N7CizLEtBzah
	 IcdnptTAH/1noLbqg6Fr7MgCsCymZbTDXFM/b1ISGylHMOt95VhLfCb6jORbjLC5OQg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124534;
	bh=TP9QWS/VU5xfZJd5EaOGtvAmHnyXPZaoT9NK0pgvJ1Q=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=URZObKLhOPrSKsUceO7Rm26+imXg8KhJUhqq6MZd9Fz7CeUF7Q9f7oVrSf+yTGwYG
	 0dRC+85/HydBzOKCdNMlkT98wKpQ6x311HtmddrTsgipVTZmbRCik9iELqf/bsf/OU
	 V59Qcg9dQnCmhV6GqhdxgpqiEcBGysUpfiGwFxT7rMTvXqp55pZNgoI7Gdntm/0+X+
	 frpjxCcuWFLIFjtX7um6QaSRFS2Qm0mSqfGmM2/75Pw170f0cBY9r5E1tnVTnfk+PK
	 0mWk/n+U2B/1qT/SA00uCXAIl0gjTp9BKRY8nbd9UstjsH+7DuOwGMMkkMKaLA8pce
	 y0s7k5QIPHLoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B9B0540B7D;
	Thu, 24 Dec 2026 15:02:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F8C71A6
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:21:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3409D60B8B
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:21:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jk9IFbeRTT8R for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 06:21:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C6EA160B71
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=217.10.52.204
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.10.52.204;
 helo=smtp9.infineon.com; envelope-from=takahiro.kuwano@infineon.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=infineon.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=infineon.com
 header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=gQxuBdVp;
 dkim=pass (1024-bit key,
 unprotected) header.d=infineon.onmicrosoft.com
 header.i=@infineon.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-infineon-onmicrosoft-com header.b=Du07eH9K
Received: from smtp9.infineon.com (smtp9.infineon.com [217.10.52.204])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C6EA160B71
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
 t=1798093289; x=1829629289;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Up+d1dqPYIXrwSoRbwzLWU9by8tXM1rkO1T7A+UU4hE=;
 b=gQxuBdVp/Luc4Lm4PRY63uzFiLxCwkV7T4H3MJTFOdbNcxu5ngE82BuB
 8k2YE9Q0Se3t/cQuiEE8OEAW0tURk2/wrx+INfES1pHUchWATICQN6mp1
 qSwcEdssLNgOHVKXvk2uz9/EJDGunT505lqznyQYht48mg/po9TjHTzY6 w=;
X-CSE-ConnectionGUID: TX8w7ElSRAyUMRUtmeR53g==
X-CSE-MsgGUID: Mea/mh7aTcGYBbNOm3IXVw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="123625770"
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; d="scan'208";a="123625770"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE822.infineon.com) ([172.23.29.53])
 by smtp9.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 07:17:26 +0100
Received: from MUCSE891.infineon.com (172.23.7.75) by MUCSE822.infineon.com
 (172.23.29.53) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 07:17:26 +0100
Received: from MUCSE837.infineon.com (172.23.7.109) by MUCSE891.infineon.com
 (172.23.7.75) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 07:17:25 +0100
Received: from DMUCS0010.ifxdmz.net (10.32.24.68) by MUCSE837.infineon.com
 (172.23.7.109) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 24 Dec 2026 07:17:25 +0100
Received: from DB3PR08CU002.outbound.protection.outlook.com (40.93.64.80) by
 ifxsmtp-edge.infineon.com (10.32.8.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 07:17:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TP9QWS/VU5xfZJd5EaOGtvAmHnyXPZaoT9NK0pgvJ1Q=;
 b=Du07eH9KajVDYnzZka1dqIj0JhgNV9OB9FDEcRazB41b7HEBciwcu5eXigVwf7h4pko9KoZc4K39lxH2db/ExrKp6t63xnZi9/Q8q6OBO6zzwlyjtQUErGppZDDFlVxSEQh7ongdDtEuxST/om84sW28LMiP2yGBt/flqbE8S2w=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by GVUPR03MB11665.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 06:17:23 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 06:17:23 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <joshua.yeong@starfivetech.com>, <u-boot@lists.u-boot-project.org>
CC: <trini@konsulko.com>, <vigneshr@ti.com>
Subject: RE: [PATCH 5/5] mtd: spi-nor: Build sfdp.o only where SFDP is enabled
Thread-Topic: [PATCH 5/5] mtd: spi-nor: Build sfdp.o only where SFDP is enabled
Thread-Index: AQHdiJpElaiDaUnmskOKKRFSXjWNz7dry0kg
Date: Thu, 24 Dec 2026 06:17:23 +0000
Message-ID: <MA9PR03MB67243870A3B8B7690E91A5BF119326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261210113203.2109221-1-joshua.yeong@starfivetech.com>
 <20261210113203.2109221-6-joshua.yeong@starfivetech.com>
In-Reply-To: <20261210113203.2109221-6-joshua.yeong@starfivetech.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|GVUPR03MB11665:EE_
x-ms-publictraffictype: Email
client-request-id: 353d6b73-496b-4570-b9b5-07a93fd69554
request-id: 48508de2-3623-4282-20ef-08df61859330
x-ms-office365-filtering-correlation-id: 48508de2-3623-4282-20ef-08df61859330
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|1800799024|376014|23010399003|4143699003|11063799006|56012099006|22082099003|18002099003|38070700021|261026140227099003|261009223027099003|261022105027099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: 4iq67R5O8RiIkfYQcHAmRh2HF1wmosNIWIz5httxs29YkVMTGMcMgzuQOqWqagT03sW7d7IDLwzIwZELUImVAU76AbvMmm+pZ9NbxcMcY6NJbN6nLkIGuzBk1iXli2KWGJjBm9T1Bh+v0chEgs3EZVyQN7s5xC74x8agfC0x+NoUr4UqL91auspaLr6leZRHTAi5vC+kzMg+quApUrjRCxk29hcWOLijoi/VE86UTO6ggOv5kR8ypFhHP3sUtRMF0cuB6flQMUb/cUpRnI3k71uwnn3jf9dDW349Ucy/PS5Ykk8Zd2+mLbqMAvUaiuwmF91P8gNjvlSgqVuQT3nynqdVKwk+OgBZcE6J8zuomWvg6A14S2zplnMrc/zIH46ddeN6Tntmd0hyHvPLkWYXENyOd0XiXLv/rPdBXxJo7O2z846gpA8cO/nZYrpCpQ73jugGBLEwOUHqEkFjw3aBWf85WbYZTnKr9fsmcpjrLDpAJdnlL7nYfko0Wk8DEvzAj8Cq695mY+8w4SW+J6O3xMX3KiK9yk5zvvlSuvUsDjSqAsu/xyNcyzsSSM8y6QKp5iLrKUtSHpSijIfYXBZeD1PSNaqNklxGhNkCikEc0oXAa6zgImdgG8eoxMCh0bPb3bxnwaeCTC3PEADguVHYF74o0INH0i9dKV4YHATmZLq27KACf0Y42vSKobX2JKIX3wCB1vOMdg5JueWvvohRLMqe9W/ydB23TpMzAMAim+4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(1800799024)(376014)(23010399003)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(38070700021)(261026140227099003)(261009223027099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?CzDbqkjr9s8uaQT87sfSF0jcb3GIYwQir0VAszux9cZtDvRxwtBDDE6vnSsL?=
 =?us-ascii?Q?b432qrIq84DPxa6tFg1z1A5s71wdO7jL6z7xZVOvIQucTp88zi72GqBVFuPv?=
 =?us-ascii?Q?kLkIZuuFAezAIGtpU/i30iNL7HwPpD/lMRR5Pv+3yeTqdQK+gDgO4kO7d1OR?=
 =?us-ascii?Q?raf9bsySCy/hstp3FGWtMEGltx3xEIyrinV104o+YCYTz6k4UcDDP/uAdmwD?=
 =?us-ascii?Q?spnJ0704gHI50IoJ94VcRfUn7wr1cnx/LHUwft06KsGFp82oSrbFj8/xfmM1?=
 =?us-ascii?Q?BinNFWCQmpqvunzjXLlHp+f8S4ABmD4Qgq8j1qjsyLND2Bb5hb2we8lvACEI?=
 =?us-ascii?Q?Gb1VpGL7cpcRgkCJdfaNsCzXSTFG50kzhpJxqx7W9CbCtkeYc/rQIDWoW0vW?=
 =?us-ascii?Q?NCCdsO+5DPlaele+SvP2Ig6yxzHdkdUMdL+xFgAeX3mTRTCbX+TS9qH1Els0?=
 =?us-ascii?Q?sSCyoYj9qvtWJsYKGM5jfew4vkxwLGSeT5cP+LHvEQAvAa+j7I6bzwm/NE2W?=
 =?us-ascii?Q?IfqnZ3NdYtMpIk9sKaRe/3fqJdztBmYA0LlA/q9NHqKn+3ky7sCUAp/FPVUI?=
 =?us-ascii?Q?Yx/Y9/hi/lIz97fRG1kNFbTgqHqRhS11u5emhAavFxGQszAPXFBt3T5rTMgi?=
 =?us-ascii?Q?CD5WmsgnWQWXvnMkz0e09qCUtC7ALMsIwO0nDKDCQQzuB93c6oYU0ReA3pfE?=
 =?us-ascii?Q?yLedpj8FAfkuNM7TiyiYvTgX+PmNM9i4h3b+Im60Nvzo7zbbR7LAlHhNK0YT?=
 =?us-ascii?Q?StxmVB1dvw8mnVLYad8pI2RTNENLP1fbZ0/9q19FLEtFthanT4BpMCgNE1UX?=
 =?us-ascii?Q?68MUaqb1YRBaga4vE8ubYMJ/HRlDC5ZaI2ffY591f1fZmfQq1RUAXYmGZL1q?=
 =?us-ascii?Q?GmC/nxKy1k6OsZdqyKKbWsUk9HYC/7wxy4TdWmR6vLuiTjJNEqxWv7ilGPoq?=
 =?us-ascii?Q?sGfjs6g4nauAS+He3H1j2+AkvO5T6bAdHN0CNFGws+hWHl0Q6sWOqTc43IPs?=
 =?us-ascii?Q?UdyVNwEphednyKpLM0YNdWHBqwD040rAleEu2JdCdYNN7A8/OYv5+P/NBmIE?=
 =?us-ascii?Q?r9DVjlc7+t7GnEiAUMrNmCiyR40OMLiWgkgwwWuA4/VhX/dsE+sSAQ6dtF1y?=
 =?us-ascii?Q?lyTmmf2r4xFog3+wrpJOnqW0Flroq4ESKEkIiT678dLVH28udsOahEhD6FIK?=
 =?us-ascii?Q?ffwTbRLxxhbyxUsdLOh0bigUzTSiJe5PVJlWi/UxjYNTAa1bKdZFnnO4z3sM?=
 =?us-ascii?Q?UoukRni9WlnCIfQfh2dmRcwsLR8DMH3z5IJsUMEp7c/OsAn1dGFkS2Fgvt7D?=
 =?us-ascii?Q?IPogpXJKgGvB0bPPBG3jwLZ3g6308lHV/samA13zIAxp9jZUomGBjWnOokyo?=
 =?us-ascii?Q?+5oXzmnuerYffBLqtS9ySnuoA7SrTpHe4QI6v90FeM8w7YfnsiyNkiQCdEhD?=
 =?us-ascii?Q?XtLSMBLk0969+/z2Zhv5ntMC/eVDluQ5bmQ4xdHiV1MHhUZgrE9K8XPwO2eL?=
 =?us-ascii?Q?NlK/tgksBcZ6sDpjHrS/4TQLV+BavDA6qKBz+39/d4RLPuD+L3w8Xr56BmKl?=
 =?us-ascii?Q?hJWBwJ+PqUBG6gpZC9BsEFOLuv4w7suCN+N6WjcXOmL4soaUUThMUU+c3Gwz?=
 =?us-ascii?Q?gQD5w0nn5cEtYdJL1IdcxjE8MYXtyrOUyUfSjh70PZPO1aMz5+yDJbOo0RVy?=
 =?us-ascii?Q?Fq/MqM45yH5ny1Fz0ufdZoJqcnuu6/aC4LQ/7b96IZ2rzJbWYhs+ELnyzx1v?=
 =?us-ascii?Q?JrLxunlBspOLcnvu4TjIvvU4rY9Of1s=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: nYc0lYF6w9vyi6pYhF1/HJVsVXN/GTdE1pmNGsqcwYROHN64D8k2tc+F4QqVXFtZ7D8ZRiwXkEHJPOKwP/vte17fmwAShdq6UWe13s+bxOcly72pOzJlSoGiFrtzvfUq3dAg+aKFREtcs3KhaAwX7h1+gUMUmeQZAdS7QyGK/n5OF0LmIVNLb3797PUtXm5ZeVh4N7UioqSQ5Le5keFNUcLVsq6svARu3KgYb+YGLin4fZhVKLFdHzeHMBvN+z4DXTisoPpdUYn2/TGjKYF7ADETF9jFQA6PXd6yRcd/EriAPLksBO/9K4GiewTHEDOCLKtxpQhdzIB8k1zzwlQEdA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48508de2-3623-4282-20ef-08df61859330
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 06:17:23.7660 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NZ4i1Sgm05b8wWPcYtXFsYsRr1t/MePwZmy6MtIU8nt1WjeQAMJXoLSg3F6cZI9TTrtmFLSgYDqYWsqVOEU47VpTplyUu4AY0fTsv3HYMqM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVUPR03MB11665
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The Makefile adds sfdp.o whenever CONFIG_SPI_FLASH_SFDP_SUPPORT is set,
> but sf_internal.h chooses between the real spi_nor_parse_sfdp() and an
> inline stub with CONFIG_IS_ENABLED(), per phase. SPL fails to build
> whenever the two options differ.
>=20
> With SFDP enabled in U-Boot proper only, SPL compiles sfdp.c against
> the stub:
>=20
>   drivers/mtd/spi/sfdp.c:603:5: error: redefinition of 'spi_nor_parse_sfd=
p'
>=20
> With SFDP enabled in SPL only, sfdp.o is left out and the SPL link
> fails with an undefined reference to spi_nor_parse_sfdp().
>=20
> Use CONFIG_$(PHASE_)SPI_FLASH_SFDP_SUPPORT, so that sfdp.o is built
> in exactly the phases that enable SFDP.
>=20
> Fixes: 0359eebb0875 ("mtd: spi-nor: move SFDP logic out of the core")
> Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>

Reviewed-by: Takahiro Kuwano <takahiro.kuwano@infineon.com>

Thanks

