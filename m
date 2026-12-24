Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95AE606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cXV53YEu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=DKgciu+H;
	dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=fWlzb7kU
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9283860D58;
	Thu, 24 Dec 2026 15:02:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L4a62TH2s1QA; Thu, 24 Dec 2026 15:02:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C290D60C21
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124560;
	b=cPgXdlOryTpNaR/HxW3JF3JhsooSJkw0iNe9BKJx+UUj8kyPw2d4TteIHlA+k7GT5/SD
	 jr72XAtM3sZg5ipq3JFEiV4JhsagQkXkpNPixH6fRoCWpKRh4QGyf7X9f4Nw2W4QZ1mXa
	 dEohJtOl25yii/xX7J0/cYeVlCHv5OM0pGZ9/MHa4uGHqQDyxHCC0YEPbHYAV788rgHiD
	 SGs2YOrlGWDtIryEUzEuMjU1wzMpqttFq/Ff3JDpm1+20aaVJeBpSChKkXYsnT5ojYbR2
	 LYhVLF2BA8yo3W4Mm/EmCi3COuowIiCFx2zjIVRXT7Ai1IrePZL0NfLl9Gr5eyfSg1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124560;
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
	bh=RvL21v6LKvPHfqhS4ievGTHTWhCYsToarb3vUVwmpZE=;
	b=KiQAu1C/WPyh01sKjlR7unrs2jPjCoznosMNvfD93B803BRkSAERsN4fFT4EZgDsbi+f
	 suEUs+e0d3CrpuybLlNuV1aOZCECT6LxFXcLQpdKv+aV1WdxBwTdSFNSkWQBWba8N9+Iv
	 auUqRLHM9ZqREIGGq4SdUBD5obeYr4rz0h7Hp0b36WG6YP+SskEXL4MRRoaUBXY+J4zU3
	 09pWrcSnoRbf2IlY45UCLEq2h4HpZHdkEsZZjhXLQmSrEKk55Hi+rd2jczqphAS8Ka0PG
	 G18KAlT1SvObusDH0LTFWUw0TcqimFx2hy8slwnBpyYc1dt+FkbDtAyAbILrX7sCqmg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124560;
	bh=RvL21v6LKvPHfqhS4ievGTHTWhCYsToarb3vUVwmpZE=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cXV53YEuBsZ8IYnGrHjOsa8TkFq06Tc29WlGIhUw+Vr6DZ5E2hbDh+EYzOvmJJbrU
	 C0MLuWnabsqFu2EBK+2qOrrjggYPVj4qGYI8eOc1328XcNoeEwaQ9GckIW7uAR9XpX
	 RPSwQQ+anCU7RhOd7DGi1vGL6Z4IPdTvJvlTrI9L7mkUJxb+fSno6DFmV6gRstExD3
	 4io1BHnSju+LCt0MGSQsuTW1k8g6KXpWmMvjO3t9O7O2qb/P2gqHN6RQSuYBupN6to
	 hBNdYO2ayV24UmnlgwmHK0bz7807pVnvY1xICfrDldDRseGDBsybn0vdRXw1wWlA/G
	 XQCFDYo6pJAgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C290D60C21;
	Thu, 24 Dec 2026 15:02:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A48ED3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:47:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EFE6B40C55
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:47:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X7kyImmv2O23 for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:47:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8C04240C45
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:18f0:1e00:4::6"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:18f0:1e00:4::6;
 helo=smtp14.infineon.com; envelope-from=takahiro.kuwano@infineon.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=infineon.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=infineon.com
 header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=DKgciu+H;
 dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com
 header.i=@infineon.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-infineon-onmicrosoft-com header.b=fWlzb7kU
Received: from smtp14.infineon.com (smtp14.infineon.com
 [IPv6:2a00:18f0:1e00:4::6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8C04240C45
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
 t=1798098437; x=1829634437;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=yA1m0HLuQWsCOYA5oy6ojf4pl5LY2W4KLrGw7QmMfhI=;
 b=DKgciu+HF1eIDAseoBc5ZqXXbyx7KkO3AeiwQ7866FcG8fEl3IjBq1f8
 cUJ5WAwh6TLjZdwoB7F03zZS7xrMSgD87eGxRbW4Lj3w4aKxsYmW6d/or
 PyLZPNdYmolapjB8WaPfqipETG6Oz7LVZtHIue38HPLhb81nU3JIS7S57 4=;
X-CSE-ConnectionGUID: Ocl5ayCHQDS/JKueim+hKQ==
X-CSE-MsgGUID: AVmDEFpqQwqwFYUhgYz1CA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="161943505"
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; d="scan'208";a="161943505"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE803.infineon.com) ([172.23.29.29])
 by smtp14.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 08:47:14 +0100
Received: from MUCSE834.infineon.com (172.23.7.106) by MUCSE803.infineon.com
 (172.23.29.29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 08:47:14 +0100
Received: from MUCSE826.infineon.com (172.23.29.19) by MUCSE834.infineon.com
 (172.23.7.106) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 08:47:13 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE826.infineon.com
 (172.23.29.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 24 Dec 2026 08:47:13 +0100
Received: from GV1PR07CU001.outbound.protection.outlook.com (40.93.214.102) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 08:47:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RvL21v6LKvPHfqhS4ievGTHTWhCYsToarb3vUVwmpZE=;
 b=fWlzb7kUVaM60vP+H89iNLtYpLAeOFDPQ3rXcBtzyH4LLeosiNNUXvbb6+Wbayp5WUuR7ltq+4mIkK8A+SH0hVonmZpdowESwX5QFfJeXgSoxyBj0qvzhMMAWdeUzlzeWqbI83mMApeLxvWBrIFqXMUqEMxbc005gVh4Ld3G9BQ=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by AMBPR03MB820340.eurprd03.prod.outlook.com with
 HTTP via P2P; Thu, 24 Dec 2026 07:47:12 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 07:47:12 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <padmarao.begari@amd.com>, <u-boot@lists.u-boot-project.org>,
 <michal.simek@amd.com>
CC: <git@amd.com>, <vigneshr@ti.com>, <trini@konsulko.com>, <han.xu@nxp.com>, 
 <jagan@amarulasolutions.com>
Subject: RE: [PATCH v2 2/5] mtd: spi-nor: Match mt35xu01g before mt35xu01gaba
Thread-Topic: [PATCH v2 2/5] mtd: spi-nor: Match mt35xu01g before mt35xu01gaba
Thread-Index: AQHdiI3JUrji38mts0u6jE6j9c9Mgrdr4FpA
Date: Thu, 24 Dec 2026 07:47:12 +0000
Message-ID: <MA9PR03MB672438B9CD968809FB7AEAFC7D9326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261210100300.974419-1-padmarao.begari@amd.com>
 <20261210100300.974419-3-padmarao.begari@amd.com>
In-Reply-To: <20261210100300.974419-3-padmarao.begari@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|AMBPR03MB820340:EE_
x-ms-publictraffictype: Email
client-request-id: 60722e6d-f36a-40d4-8ec5-a5539792aeaf
request-id: fd23c99d-bb03-4201-f7b1-08df61921f11
x-ms-office365-filtering-correlation-id: fd23c99d-bb03-4201-f7b1-08df61921f11
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|376014|366016|10067099003|22082099003|18002099003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|11063799006|4143699003|56012099006|38070700021;
x-microsoft-antispam-message-info: As8oIpXONPJyOB57S1fkKlXYCrylky6NIohI6deg7EUTxyKfZgBB2zhEbRPBdfNkpah7QAHIhmWZQd17WHjMVCq8bvC+FIrCLa0coaTV8r0qcoVOPjy1VPIusYJFEHD9hz2WUGKUpOiC6BOrxRdBhQ3/nlvCsJEKF2BPv6jxjxcGu45KuqGtdnQvqbIBph/mD35llHKYY5s4UOGBMwHsbX8+BT8Dgik9prnWa5UN3q8pfqaK4bWR3VyutQNjZC3MvmoahQ4P5UWo/8RdQClGWcReM1XLhKw/2vV4G37mmboqcnTjBpZfvu4PnsZxZBaQdhet7sC9/OKqTZUNX8sV7zvkAuH8huhDGt9z7wX8N1180cIlI+yxVDBNl6unNriiDtIZBCBonjBF4OA02dYJHqN2U6K6M8PpPwyubmLI286yxwk/vL6pVVxC8ZwJ3c/8l0H54ugmCMoJ4tmSmix3FwoPTxlkOQWZ8MWjoh9uTzTDJI1cl/zrj/0pazdNJftkSeYOu4+5XCgGiXIc5qc/GP646182Zl6vXyuebzf/+TrhRRGK/tmUGnMhSeNwdzmgagk44NEUs1CCFVzRPrU0C/kzckM8wBs9CKtW+nKMfNik6zQppUlu79Wm6YEhE+9vpr8uQMJCfvUVFGH0fzxbaIiacPgBr3N7KVHY7nh01POBOzqY05iyw6rgut/koRgXwYLMwu/Rtyo/y9nzOu9RqA==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(376014)(366016)(10067099003)(22082099003)(18002099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(11063799006)(4143699003)(56012099006)(38070700021);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?+T+WRRV47rUkY+C46GL0s3S3ai7IVaHpH3n2QNnAIM5TZswU3etUCyWy2BlN?=
 =?us-ascii?Q?qHfJlgGuTp1FlTGDdTXiEZYf8DCwzBSTpKwTVarbn7z4Nw0uC61dyyAD/81s?=
 =?us-ascii?Q?LWbfFtSfLvavEAqxuXL9eCsyHgTjy7gAWx1XiUGn5AMzXlKMFqKSm6WTbnIo?=
 =?us-ascii?Q?4gYKtwGpj6Ls6IPBlxRHGTiayf+p7xQTCVHgOfuRSQUX9MxZrjudsEbjM9Sn?=
 =?us-ascii?Q?8qB8XOiZuex6HOhkaWfxve5pp4zqa0oG5nB+Mu7cHduealkTUadIjXe28ILx?=
 =?us-ascii?Q?2eF2qF4gXVbzj6WYGZpJ5wEMIQAKwKkpYIT0rd45OH8zWlMZHCRr0RhZJcVH?=
 =?us-ascii?Q?tb/FJvEMRTMmVR2telPLq8cISu3SnlNP19JBeKzYbzYFKgPuvll7cPS0Nha0?=
 =?us-ascii?Q?eyGapDIvz2sIT/4c/Uh6rSSDCAPYzZWOiCS5Nq5WVp0S31GNHZwJtRDMBS4j?=
 =?us-ascii?Q?l3mR4ruFO2Cy3Lp1y17aBg+tZ5DUi1zKmdGeWPJrumfhAXdGrYGGAz35pImU?=
 =?us-ascii?Q?P2YoijmwtyIECUHXEHC2tVgv/RbvgiNZfEgGBUKni5ZDC/8CuhMNWAaDva2g?=
 =?us-ascii?Q?X3LGvZCaFzgZEEdgKlosmCptHNm5yciBAOHpbERIb7aKEn9VKjSaezOofywY?=
 =?us-ascii?Q?xD+Pb0NDOR0WMC8PReYynbWuv9ZzRoj6cjMWS+FDlocnjh7MrZ6V+QzXrEdJ?=
 =?us-ascii?Q?z4Gp1WyuHH3Lp4iczD3rvWnILRKMLug+2MtnVi7xPbmcXin7svoe1W70fkNp?=
 =?us-ascii?Q?AjM78YYkF0Tfm8DL7ZrR9/RM+pfeVOuvLtUZ9XHxdYmaOF0GyVs1oH5YPtMw?=
 =?us-ascii?Q?k2H3oBU4FVgjTfAw0eCXWRgevvhXURi3VbSPSOU5A9/I4BovyaA9RRK/bXJe?=
 =?us-ascii?Q?6ruyB2WCNbwNusfA875vN+8b61f/9NO5V1b28YPVpw+4ymuoNm6ytiDY4FxY?=
 =?us-ascii?Q?DPOH5CGeLo/TZtzUpZc1TVTpucgyitACv5q1xgc7OCgc67+M9+JdJ4zLiQjO?=
 =?us-ascii?Q?XRebzlSDVwZ43kojRog3KyN/m44ci/9JeRrsGpsFfaej/sKBkZwDJzbthU79?=
 =?us-ascii?Q?wxPN/w1bYJaY3bhGG6z8XZh7uH6uFujSqS/RHl4CEIDOgcFaLAN6yklgnHe3?=
 =?us-ascii?Q?rWQVTc8mDE5ViwpoV97ONQ4eNafvSSTnqcLscXW+JqVQOh3o6j4jr0CBI105?=
 =?us-ascii?Q?DQ7exRo0ApsqFXfmVr0ZjvSvVB4OxaGITKxKmPlgcsZIiquAZMb0CpfoOpnr?=
 =?us-ascii?Q?L0CMq07qdHUQN+nsfmS6OTpSfxH9gMzjusDgOqhkMigHZc+5FFCa4uBYRYhb?=
 =?us-ascii?Q?xZqhXt3hmMLlH+sgE/6kSTiiyhnog5EGZ+Roflasn4jvBydpn/yQ86/GN/xq?=
 =?us-ascii?Q?gdvpG8x8d/83iZjOLO7N9YfJ1dNqVV25BDwTyz5PIo05OARGbOlGq4mcwOhM?=
 =?us-ascii?Q?DR0IvstwgNYdpNFU9aj9O34WFILZXn7MrjdQvMJyzAsg4Uw7ALpOJE1Xg2qD?=
 =?us-ascii?Q?5pPdptU+lEEw1kzf+7RdcoORAI9WBthaLvSIhO3Lxoh2C3aeZAxUBdhFarHp?=
 =?us-ascii?Q?nggrZT0Va7WSodB3q19YSnT+K5C8q8bZUoHxIPMLwnsob5w/XoEo2R0pm8sH?=
 =?us-ascii?Q?WvGppnOmy9EJuJCX1ZJzOUgZJJNa2u9PypcrvoqhrX8q4rKSv5dhBgOYw0A8?=
 =?us-ascii?Q?W+mZ0EiG62orv9HaoOlWRN61anI+9d4J4nYg6t/eXQqLpg+BOxZCLBTPtaaO?=
 =?us-ascii?Q?yvfZbQKFTm0jd0BD+GQsLwfWdwjbdlo=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: dpeq4xpReos3FUn6HcSlOOULu0tGS3Qqj3iCo1yMt5VfBhbMTGX9gAZnXF+px5abyqQ/KVHIPDNYudIpwyYIHKmtmZ5yraMYWworNKA3CSXwFIMDwETaapwfx+7cuSqZAEO6zcZqmK3P949yjQLQvSVFLOfRKjFcNJ8SwAfpVEfIingNIPpF3bJ7stcXWn8YMI1mKMzHG2vXfB4HG/K1WONA3VsLXmO+PD/MBlqb7z/h2SGWYDkRWEv26UioU+HFlB62xIsdmOeKW7aiePf/8Wwxt9T19KGhxcOLVUQYeYxs2HfKP2WwnIAGVxYAAo84XIPzxgEYyjRAQ9Rd64k6hQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd23c99d-bb03-4201-f7b1-08df61921f11
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 07:47:12.4147 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: R7OJ1EV5PsYbbpINzDFcwcdm2DEE2bDYYKCJVwlk1D6nSg0Pyf+lFJn4ukygjq+XAPkS72H+edW53Ni33iuWTZpxPaaejxOIUhGXA8WpwNc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR03MB820340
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

Hi Padmarao,

> mt35xu01gaba uses the 3-byte ID 2c5b1b, which is also the start of the
> 6-byte ID of mt35xu01g. As the first matching entry is used, and
> mt35xu01gaba comes first, mt35xu01g is never detected.
>=20

What are the functional differences between mt35xu01gaba and mt35xu01g?
I think all Micron MT35X (Xccela) family supports Octal DTR.

> Move mt35xu01g before mt35xu01gaba, so that a flash with the full
> mt35xu01g ID is detected as mt35xu01g, while any other flash with the
> ID 2c5b1b is still detected as mt35xu01gaba.
>=20
> Fixes: a3384940edf3 ("mtd: spi-nor: Add mt35xu01gbba octal mode SPI NOR f=
lash")
> Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
> ---
>  drivers/mtd/spi/micron-st.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/mtd/spi/micron-st.c b/drivers/mtd/spi/micron-st.c
> index 994709d1b6f..97f64e64fca 100644
> --- a/drivers/mtd/spi/micron-st.c
> +++ b/drivers/mtd/spi/micron-st.c
> @@ -37,10 +37,11 @@ static const struct flash_info micron_nor_parts[] =3D=
 {
>  #ifdef CONFIG_SPI_FLASH_MT35XU
>         { INFO("mt35xl512aba", 0x2c5a1a, 0,  128 * 1024,  512, USE_FSR | =
SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES |
> SPI_NOR_OCTAL_DTR_READ) },
>         { INFO("mt35xu512aba", 0x2c5b1a, 0,  128 * 1024,  512, USE_FSR | =
SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES |
> SPI_NOR_OCTAL_DTR_READ) },
> -       { INFO("mt35xu01gaba", 0x2c5b1b, 0,  128 * 1024,  1024,
> -               USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CH=
IP_ERASE) },
> +       /* Must come before mt35xu01gaba, which matches the start of its =
ID */
>         { INFO6("mt35xu01g",  0x2c5b1b, 0x104100, 128 * 1024,  1024,
>                 USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CH=
IP_ERASE | SPI_NOR_OCTAL_DTR_READ) },
> +       { INFO("mt35xu01gaba", 0x2c5b1b, 0,  128 * 1024,  1024,
> +               USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CH=
IP_ERASE) },
>         { INFO("mt35xu02g",  0x2c5b1c, 0, 128 * 1024,  2048,
>                 USE_FSR | SPI_NOR_OCTAL_READ | SPI_NOR_4B_OPCODES | NO_CH=
IP_ERASE | SPI_NOR_OCTAL_DTR_READ) },
>  #endif /* CONFIG_SPI_FLASH_MT35XU */
> --
> 2.34.1

Thanks,
Takahiro

