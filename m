Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78331606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yqqzXvyS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=eCH+rRBU;
	dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=lYEiQ+Oo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3BD9560D6C;
	Thu, 24 Dec 2026 15:02:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iiWRkWkddhB3; Thu, 24 Dec 2026 15:02:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8037560D5F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124563;
	b=Vx/9qPnbnHgM/oWnnYkJrHIas5JDnVVgjp1j6wuTr3wRIfeXOQjRH3t9uA1SkGT3qAPw
	 4YPQcQzTG1w16Og/0+gSLS1xVcn0TZQs9IR7KVbJYChwYFw1p5gzasuEx6+pz1tKsyivH
	 IAZcI7u1KPfa/t33xc3r74AIT11mffBuwb+pW7g5VBIqXrRb1sxVqFxmeZXZqf08a79zX
	 NDHXiFHQdBvfpqt1g1xJk/IHcy9hhIb5iYYphcLlcPNFwdjLmDYUUhSQFqJPxVsKSE6zU
	 U3qv5DdqWP6oHKjV65M1j7+nl8dVLXckkYqlgH7KkBeKHd6NV0T1BRB7oAk8tixEeCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124563;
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
	bh=O5L0brhYYRnpcMFY5ODWyuC78e0891WJtJkbWypZNXA=;
	b=Cku+c+ZVdv4jDzlwAzSkg6WReCnTP6+3HWH7UG68Nm1Fybh+ATeLsRMMAL68nyXrPHSp
	 LgzltZyNZJzPCr0j85CSVajKeiW2aKfr4c9UE+iEqyytXxYm7FON5CsTm7oaeVOEAh5Pn
	 cRrbUXNKv6rbJMPFESSz7TBqknu/+60N7buOx8Bw+VKGRsy517uWDbd7iSOLXJtM8PDPq
	 SrU3vYgdL1GDg1se2x+ZKtx6P+UkJxc/8YdqgN/s7eQnWuyN80AYuO/QvBOGeb8s9VFxD
	 N+hMlaKvfWt9KP7NX8HPw+nGeehwJ0GpL+1DTUj/1PnDj311/u6+eDmYwuVhrSrwpsw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=infineon.com;
	dkim=pass header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=eCH+rRBU;
	dkim=pass header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=lYEiQ+Oo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124563;
	bh=O5L0brhYYRnpcMFY5ODWyuC78e0891WJtJkbWypZNXA=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yqqzXvySM6OYv8JNKH8TUavlA+nu6TwZs/95+gn/mlm9R4ZijEoDHTp/Fc+qv7q/u
	 zdeMcDRzjZAH1WQ02m/AJK02pEOS4++zr1kaTNvx/0tdZXUAXwnDtXGMP3upU/GCQm
	 QElFR1uwyV9fRtnUkRbVUMbuFazu1XqQ8WwtObXaBkGbsqEQ/q2O27NdeKKjXadcaN
	 dl20LIOM2Qdx+VV/6F8VyVNfFu8XEjSnQZTS6T3RM6AJ7gVswdnj560yKoFA7poXLq
	 l8c41ebZNL1M5xU42zr00zOXRscnuhJ99dQB6Zj1winaU92m4NRy6ju6LlDkqTKO6m
	 vSk4CDV6Xntbg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8037560D5F;
	Thu, 24 Dec 2026 15:02:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F278D3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:56:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E8EB260B19
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:56:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uDF52ttdouCi for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:56:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B8EC860B16
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:18f0:1e00:4::5"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:18f0:1e00:4::5;
 helo=smtp11.infineon.com; envelope-from=takahiro.kuwano@infineon.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=infineon.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=infineon.com
 header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=eCH+rRBU;
 dkim=pass (1024-bit key,
 unprotected) header.d=infineon.onmicrosoft.com
 header.i=@infineon.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-infineon-onmicrosoft-com header.b=lYEiQ+Oo
Received: from smtp11.infineon.com (smtp11.infineon.com
 [IPv6:2a00:18f0:1e00:4::5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B8EC860B16
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
 t=1798098965; x=1829634965;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=hUj8bGSntQxMr6EV/egHrxd/yb8lhljHx7/uGOsIB38=;
 b=eCH+rRBU9TfXZQruX288fdHi7X0jVUSW+ZRyLXAVXrAZDZUCXZMlnbgV
 BNzHlzJEDSGHGO6/EqhOJuIkdupjMJqS+cOxArHBS7jioXfEREaQIlc/O
 dxjixgF4bsFD1VN2AIXig8WT72PZ4z1zrh/Dx61GKB6pqKxfs00l5UlA+ Y=;
X-CSE-ConnectionGUID: EjYh9VnxRIuIy8Id9UjUyA==
X-CSE-MsgGUID: KkXWUPq8Q8KvleoocM7lhQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="176300503"
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; d="scan'208";a="176300503"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE803.infineon.com) ([172.23.29.29])
 by smtp11.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 08:56:02 +0100
Received: from MUCSE844.infineon.com (172.23.7.73) by MUCSE803.infineon.com
 (172.23.29.29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 08:56:01 +0100
Received: from MUCSE821.infineon.com (172.23.29.47) by MUCSE844.infineon.com
 (172.23.7.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 08:56:01 +0100
Received: from DMUCS0010.ifxdmz.net (10.32.24.68) by MUCSE821.infineon.com
 (172.23.29.47) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 24 Dec 2026 08:56:01 +0100
Received: from AM0PR07CU002.outbound.protection.outlook.com (40.93.65.71) by
 ifxsmtp-edge.infineon.com (10.32.8.116) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 08:56:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O5L0brhYYRnpcMFY5ODWyuC78e0891WJtJkbWypZNXA=;
 b=lYEiQ+OoCBrAlfE7G2HZQq8U+qDczLz2atoUd8C8gFef0XoZuGp2z7nKoBmIbAGQHWh8pLOdAlu15v9KJr1+r4CMojyGh5po0kPf5k3a5QPy4hQ9fn3+0UthHh3yI0PfzBSEeacwJVLYsSw1FkyJHSxQ6n7tOHdMI2ezIWMf9G8=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by BESPR03MB911570.eurprd03.prod.outlook.com with
 HTTP via P2P; Thu, 24 Dec 2026 07:55:59 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 07:55:59 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <padmarao.begari@amd.com>, <u-boot@lists.u-boot-project.org>,
 <michal.simek@amd.com>
CC: <git@amd.com>, <tejas.arvind.bhumkar@amd.com>, <vigneshr@ti.com>,
 <trini@konsulko.com>
Subject: RE: [PATCH v2 4/5] mtd: spi-nor: Add Macronix MX66UM2G45G flash
Thread-Topic: [PATCH v2 4/5] mtd: spi-nor: Add Macronix MX66UM2G45G flash
Thread-Index: AQHdiI3SAKhFJcFZoEG7mks29iFpmLdr5U/w
Date: Thu, 24 Dec 2026 07:55:59 +0000
Message-ID: <MA9PR03MB672438DE0762BE25950C654F9D9326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261210100300.974419-1-padmarao.begari@amd.com>
 <20261210100300.974419-5-padmarao.begari@amd.com>
In-Reply-To: <20261210100300.974419-5-padmarao.begari@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|BESPR03MB911570:EE_
x-ms-publictraffictype: Email
client-request-id: 7a842ac8-b5d0-49d1-8a70-6a53023a0de1
request-id: 54eec6d0-4b4e-4124-95c6-08df61935944
x-ms-office365-filtering-correlation-id: 54eec6d0-4b4e-4124-95c6-08df61935944
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|376014|1800799024|366016|261021121427099003|10067099003|261009223027099003|261028144727099003|4143699003|261022105027099003|261026140227099003|261022075727099003|261102123227099003|261026121527099003|11063799006|56012099006|6133799003|38070700021|18002099003|22082099003;
x-microsoft-antispam-message-info: kskrqpBqlmHU9JMQnCP1HJmBnTPlLyyVi8jvzGkGol9X1JBOdjWi0hgrTMUpNc5IBxl7Y1kSTJJ/fc9hi7pOjcaRMMjpyQ/y3R02j67PzIGjdsTp7aup4PnScAMqFfmgz5OnY7SR+NBEnTiLVBTVUISlhZ0LWuH+EdHgbFIcOUSUuWHTM0A9Sxnop6o3qggmq3kY31M6NtC+0WQiq5CUTThVthJERsE/67TAP8eSEZq/0ns5zAwHNF5U7jMAM1zE11FQg6g2dzjFq9rZZo6okCH8iVMYHJldNdRqAc4bgUHqnpwfqR8i45V7EUYAIwz3JPojzkAclAVuy81Qb6Rs8g1G8XAg04dh7FobW8eCprB4NoD+NT8aDgK4H9t2gQXeFmEtz1btyXV/OJBdirLLUOWj5+TEPnjcNnjyJJGN4FOnvRp6rRTPs/3Yyvf7ztdKowD3utif4YWydJv5PwWxgK1l51h7F4/ek8a3RFeCcaE7LQf7URpFGr29RaOiVCHlcDp3PR3GD0egY0gjD3sjWPjEJLRA4UkKZlxoaY8/eBjVET+5i9g9rzYGF3qYDbv6YcsQYRavj9OVZCmImbaJnW1FprBFCZVfurCg1oABGL8RfwUso3wdtSPmn7+s6pdqrpBc3ONxGBdbwJ8ZMV8Dq5Gfof0zeinP2k0Q3Eh3TJw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(376014)(1800799024)(366016)(261021121427099003)(10067099003)(261009223027099003)(261028144727099003)(4143699003)(261022105027099003)(261026140227099003)(261022075727099003)(261102123227099003)(261026121527099003)(11063799006)(56012099006)(6133799003)(38070700021)(18002099003)(22082099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?hlRfjOlZPzyXitFNp/M9rb/AWnZA5TNgvOweY6+sXu45HGLHvakrb/B0fiyT?=
 =?us-ascii?Q?BASRYBaBXl2PSG0Hnu2T9OFeYD3OiXWDKt2GVKOjGa26PS9cFFPwjQ6xCbFC?=
 =?us-ascii?Q?NiXqjgU/jMCctTDCDxRYyOYjSF+5x+FqCqaPzvHQ6gqR9T3iX5b/02xh0qxI?=
 =?us-ascii?Q?kN1i8C+mepoQFBRuQ0VNnO3CnR/zAEDHOsAw0ojz8XcVRV3xAyErFZQJ30ac?=
 =?us-ascii?Q?iuJKicNXtHFlsxXCmQ1PgPM3HnEbvqDo2avUcu4Ta1oIMka8SOHzR32Vs653?=
 =?us-ascii?Q?rkC2OOdqhvZi7zkc8oK89NccQkWmkB2HMqDO0IGFcffHRjixgcz7cu++NKTj?=
 =?us-ascii?Q?Rdzk0RLG48tJEFn5X31JsUH1S4zEnIG19PxRt5QJrnezxuwuoq7UABpM6mnN?=
 =?us-ascii?Q?BD3hLDbmRgz1lChMeaJ+7Gh40rEgy76BV+o9m2GCANcQnSNtAIr8jp7XlEn1?=
 =?us-ascii?Q?wC+C8rvFtaVXHhMBbAV0dW5bZqwgF8ypRyVO+8Re63ppxAzJtNqs1NqUqnyw?=
 =?us-ascii?Q?W32uWUxqIPNJK6fnQ7/XKHeTp0LNkBPbatsxtrxU18fmLfBQQOMb+nhVWldm?=
 =?us-ascii?Q?A/HdvhO3Fo6nS84Hk6tOrFdOfDobzHWAECQiw+6obgPm75jpbPZpY7Fdm7aY?=
 =?us-ascii?Q?4GU+X1p21+OloGFWsU5992NAtEQysKY9mfuR9kvYFp7+/ejqh/YSNY6XZpMr?=
 =?us-ascii?Q?1sK20zUzfcwoqE4wPXtEGSYxZrFevAF1aUnHCJPZVqFPn3ZBaT/IrhDuw5JC?=
 =?us-ascii?Q?w6v2MPG1dR/nSchfHhBwzMPIRbSkRWyjzbFY5Ne+ogk1UMBU74JWz7gSGbqL?=
 =?us-ascii?Q?LxOettJGVac1E7dFfGU0DKd/fgyPuKC1hYHFaHNWbJ6pi8PDCsq9vrK03RZ6?=
 =?us-ascii?Q?Q7fLU8O6Knuhv3e+6f6oUirsHGjyLghLRPz6llpICFX9Upc5h4ovA64n3X9f?=
 =?us-ascii?Q?nONnOutHVe42Sb1vCPbWoqvSpshn+O4nZpQFFv9/7ocf6CQr2phvH2O1y2Be?=
 =?us-ascii?Q?EsRTYHEY9LQPwrsNHAHuzEGu9qdOH9/P16IoiH2aPrnysYNjjzT6EBJDrJ27?=
 =?us-ascii?Q?iRFC5YE0ezE/mjaNze6H6naN2HYxlqruESqcsPzAxXuoJ1WicQk0M9KDxJNM?=
 =?us-ascii?Q?8ueGVQXVXY9IWZqqmL/6wVMwACuzB9xDzb+EyD99uA+4cu/yCnhK4Lz0bISt?=
 =?us-ascii?Q?wM8yDR16M0dm9LK9Ljj3TyUhl8Bpc2SXgSy/fDOxfvOhovLaTdfrfj7ZEU3J?=
 =?us-ascii?Q?jTkaBG/KUfbgOCTCNRHABtge2wgdPRw9PgLuQj0c58spnq5cq9pX4FJb+hdf?=
 =?us-ascii?Q?UANfNfUrv8GOeE2R1YP8E6D5MkP3ev8vOQPANvQT+hrG0yp6ZAHBPvx8m6KZ?=
 =?us-ascii?Q?TV2W3d1uyXR5V3Vnq67HDI6JeuTogtfCLhmgQL879IOBuRCNdrgbRegcwLKf?=
 =?us-ascii?Q?GYKy0sorzNwnIqSZISxtJK5uXQSMGoqA+C3F8qTtWWtZqpmVD6wDyJhj/Hlc?=
 =?us-ascii?Q?b6v48Njx0E4fCsPxZli7DngEfJyTdqNKC8RsYm5r5eOse9sZNO4uoFOpLtba?=
 =?us-ascii?Q?oPCOJJoji1bRP7+ZqdAyGGfqI5dHnF8EY2trJWBJeIe+Q2amD7fKzvOtJVoq?=
 =?us-ascii?Q?5jblSFeGfM3B4BOeiCjYdsvvlnnhIDVzC9WkS1fqB6a3Z8D51aMkcELi7KIm?=
 =?us-ascii?Q?BnvH/HyaCo4P2pD4hA9FcfahcG8oVfc69kW79iUzYofum3OGJ7Kf+XKduW5j?=
 =?us-ascii?Q?gM70ZkHivUY1dd8NIA6zlAFLgAnmlwU=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YVKEbTbVyG3CBS26UcAy/i+zaNr4K5JiRGPoAkiFAGTH6aW04T21DyuOgKSA4/Jm+M1Q1vgyr07wGOWh9p/VzODAqYtMxVMBUkPlULCx3LRhGFWeaDCkm0cs/5Yjzep1wJhFAv3tfGXJvcsx9rZJ/aBB70lzL6i35kgW7gbBEnvyiBHuLAnlfnU/VkN/Ov49dRR4N/jTw9uct/3jXPwMVUN395G0+8Dt1YPcCCnCcgiqXESZjLJ/Kv0nK+/rxW10/cPghQz/+XMApqCToEMzCa0UZbe9j8W1J29zVJ4TCNXmH4z6nP8oHGgbYeq0eqz3iKI/MhU+d0r0jTRg2uhIEQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 54eec6d0-4b4e-4124-95c6-08df61935944
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 07:55:59.5167 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pe0z/CdYx3sjbDtQW31nIBYNqWI466pIGI4Uc1zqiKYpm4E0VjRw6SXYyt7Yd8RrEAfVmw4I/kMoh+fy4s3//ZxW59jr32fxFde+UgjX8Cg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BESPR03MB911570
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> From: Tejas Bhumkar <tejas.arvind.bhumkar@amd.com>
>=20
> Add the Macronix MX66UM2G45G octal flash. It has been tested in STR
> mode with erase, write and read back.
>=20

The datasheet is available in vendor's official site [1].
Please add Link: tag.

> Signed-off-by: Tejas Bhumkar <tejas.arvind.bhumkar@amd.com>
> Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
> ---
>  drivers/mtd/spi/macronix.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/mtd/spi/macronix.c b/drivers/mtd/spi/macronix.c
> index 9ca55fc4f99..8b3d23ed80d 100644
> --- a/drivers/mtd/spi/macronix.c
> +++ b/drivers/mtd/spi/macronix.c
> @@ -40,6 +40,7 @@ static const struct flash_info macronix_nor_parts[] =3D=
 {
>         { INFO("mx66l2g45g",  0xc2201c, 0, 64 * 1024, 4096, SECT_4K | SPI=
_NOR_DUAL_READ | SPI_NOR_QUAD_READ |
> SPI_NOR_4B_OPCODES) },
>         { INFO("mx25l1633e", 0xc22415, 0, 64 * 1024,   32, SPI_NOR_QUAD_R=
EAD | SPI_NOR_4B_OPCODES | SECT_4K) },
>         { INFO("mx25r6435f", 0xc22817, 0, 64 * 1024,   128,  SECT_4K) },
> +       { INFO("mx66um2g45g",    0xc2803c, 0, 64 * 1024, 4096, SECT_4K | =
SPI_NOR_4B_OPCODES) },

Don't we need SPI_NOR_OCTAL_DTR_READ?

>         { INFO("mx66uw2g345gx0", 0xc2943c, 0, 64 * 1024, 4096, SECT_4K | =
SPI_NOR_OCTAL_DTR_READ | SPI_NOR_4B_OPCODES
> | SPI_NOR_OCTAL_READ) },
>         { INFO("mx66lm1g45g",    0xc2853b, 0, 64 * 1024, 2048, SECT_4K | =
SPI_NOR_OCTAL_DTR_READ |
> SPI_NOR_4B_OPCODES) },
>         { INFO("mx25lm51245g",   0xc2853a, 0, 64 * 1024, 1024, SECT_4K | =
SPI_NOR_OCTAL_DTR_READ |
> SPI_NOR_4B_OPCODES) },
> --
> 2.34.1

Thanks,
Takahiro

[1] https://www.macronix.com/Lists/Datasheet/Attachments/8709/MX66UM2G45G,%=
201.8V,%202Gb,%20v1.0.pdf

