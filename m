Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B5AF606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=RXNWkbkS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=Cv8P+adl;
	dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=ClOU8rWE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3597260B69;
	Thu, 24 Dec 2026 15:02:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gKa9UQuhaqnA; Thu, 24 Dec 2026 15:02:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0446260BFF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124554;
	b=rbqWz4cetqeCOyI8/QVKCOTaTsQTo3to1KQRGOmV2vwkWJ9GVw/eLeO9Zat08t2ijVXS
	 gokK2E4zPHBsi5km2YoGSjd5ETk0eWqtr+yRZ3/j9zqHa3tWbTVmQ5KlaUVUWxNQECtl0
	 5KgaZJMOx0VJn08vFLQdJtfrb+W03vbxLVUgt+YVjp4wVUAeVnWqAB3QXQAhySRW6rovo
	 myh9XDQIF76d/pk/WQSHvtBgKWFWWaBPT7NOmAGkkDZS2SJ6qccFhbmnl3DTE+HRiuTnG
	 7TDWgoqmRtTtvPq0QP9HaH3g79gkMJe6Z+uRcTkj0R1eDgm2SKaNy2FCDGYUHjvSPQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124554;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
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
	bh=MkjyEkn2qRT4ixydspKFDFXeenPtctRvysspXImNH30=;
	b=QaFC70Yk2qHFh8BeTkQTKh9bQywP7MEstdCMPp3q/uQcRP9GUKH05jYTDmxT0RB4P2DS
	 lZiRe4PlsV/5TG1S2PtYa2p2Qnq5hDy+vTm6xvOMCT8pA4/bIe2uqg7pctFbfG33l2d2g
	 SoV+obzld9XozkWX9XcbNCKKOWS+QO3bnMYD8CAvNvkqswVf93PrGxaDbwL5w5nnQRKEI
	 xvHz0c1KwhMH2dVUHYRM63EQYxA7Y2Y5Fh2dTecPZa0uUJAEcLpqwhPD27sDDHBa0mee7
	 DQvxSIZEC0cIzgVXJxu57PLVGvZlMlYMA1BI7FVBxAzk14w9oTIvEwxGamFEBnopp8g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124554;
	bh=MkjyEkn2qRT4ixydspKFDFXeenPtctRvysspXImNH30=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RXNWkbkShtENbsNPsW/j6tcnv5HysbbFe8fK5AMM8e5CeKYMYYzsTsAcbgp3MgO7W
	 BvBEJ5zYb2lzl16fXkQchETphsJBGSVRCCseHIjTq3Rcwxr4KQLyXc+9JGKS0aDTTY
	 mXcINfQgQmod18Q+kEcSAV0v2CU4i36ZnB38K5I617jbv/I8D6G9h9IfOEdVZYhohw
	 9BkgyfIaWGRoZwPgoIW5uDKyjdec4oGawGB4DGPAVN1ivSGGFcBEe0X99YaUDzByHy
	 77b3mNom7FjSNgjMGdOZZYH66p4sqdIoObXwZfxeXiyNdo1b86Tnh+YV9IKgEfNFKP
	 fx3OmoZtpZG+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0446260BFF;
	Thu, 24 Dec 2026 15:02:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 76A26345
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:25:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5C36A40BED
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:25:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0ky_ZlGdCNIB for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 07:25:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DFD6A40BEA
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:18f0:1e00:4::6"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:18f0:1e00:4::6;
 helo=smtp14.infineon.com; envelope-from=takahiro.kuwano@infineon.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=infineon.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=infineon.com
 header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=Cv8P+adl;
 dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com
 header.i=@infineon.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-infineon-onmicrosoft-com header.b=ClOU8rWE
Received: from smtp14.infineon.com (smtp14.infineon.com
 [IPv6:2a00:18f0:1e00:4::6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DFD6A40BEA
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 07:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
 t=1798097117; x=1829633117;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=vjPaEM2MS2yY0SnxSgUMwYsJ82wPmWa73DBjcDMeMqw=;
 b=Cv8P+adlLKlocCpXuOhVngwntSsq/z8+/g9VgOvs3UxD16vRu+bXDaN0
 2T7VmxboXXlKJf+eDpic3gV7nQ16G0z9eWo8shZ2W5EMmiCZft0LrKGmb
 58Gx25z9bFmPhNZiYAKaH74J50LQy6W0u2rB+BpG95PEwGraB4d9fAK8W g=;
X-CSE-ConnectionGUID: runo5CiPRLeCpliokd/9Ug==
X-CSE-MsgGUID: EGN0HqVTTd2TWDcjotyROA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="161941600"
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; d="scan'208";a="161941600"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE812.infineon.com) ([172.23.29.38])
 by smtp14.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 08:25:13 +0100
Received: from MUCSE826.infineon.com (172.23.29.19) by MUCSE812.infineon.com
 (172.23.29.38) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 08:25:13 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE826.infineon.com
 (172.23.29.19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 24 Dec 2026 08:25:13 +0100
Received: from DUZPR08CU001.outbound.protection.outlook.com (40.93.64.69) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 08:25:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MkjyEkn2qRT4ixydspKFDFXeenPtctRvysspXImNH30=;
 b=ClOU8rWEUnFKlp4lM30S/r+TUD9cSgCxHEh0RQLoHbNPK4eV/Sace5UajN3EbS/HdpXYBmynsnUh/lpQn1wosUUi6XWTkM5RFwL7xA8WU5VB53P+R4ZzeRP2M8d/mYtTp2IYHPbyKBirasqPtc0tO9TTtrgKvniLcyslhbxzUQA=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by DU6PR03MB10941.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 07:25:11 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 07:25:11 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <padmarao.begari@amd.com>, <u-boot@lists.u-boot-project.org>,
 <michal.simek@amd.com>
CC: <git@amd.com>, <vigneshr@ti.com>, <trini@konsulko.com>
Subject: RE: [PATCH 1/4] mtd: spi-nor: Read both flashes in dual-parallel mode
Thread-Topic: [PATCH 1/4] mtd: spi-nor: Read both flashes in dual-parallel mode
Thread-Index: AQHdiJny3KX2iTaFIEm99JkK/+tR97dr2gdQ
Date: Thu, 24 Dec 2026 07:25:11 +0000
Message-ID: <MA9PR03MB672438B9870AF8D7FB55412F209326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261210113026.1288481-1-padmarao.begari@amd.com>
 <20261210113026.1288481-2-padmarao.begari@amd.com>
In-Reply-To: <20261210113026.1288481-2-padmarao.begari@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|DU6PR03MB10941:EE_
x-ms-publictraffictype: Email
client-request-id: efe90eaa-b4e3-408e-9366-46acd99c4760
request-id: 57117084-0005-435a-3e3d-08df618f0b93
x-ms-office365-filtering-correlation-id: 57117084-0005-435a-3e3d-08df618f0b93
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|376014|23010399003|366016|11063799006|4143699003|38070700021|56012099006|18002099003|22082099003|3023799007|10067099003|261021121427099003|261009223027099003|261022075727099003|261102123227099003;
x-microsoft-antispam-message-info: /AVDdGBqNSVy4zCdJhxwrLaiJ8boG1HalIJ9seaiJM2g5RTmKkW4X3XnuSjwDdNnk5GDBpE4ZUSAVNFcqyMdDNlIhZPdkHl0puqkIsvqAuegewKdCGXnssFao0owkpclIxjA0/nHI0heO8USok28Plz18lMcyHV29Iw0tsS6w47c9bFcGsAEmxV0/yQChb65BdZl404nEALPjuebLW5YUPreeo7otxjvveab9zBJsEXob7oD8t9VSfs6E4XDI3aX5zDbQSDV+Qf0PwOzndGSAXF4l2GBn5ij63ANTslDLwRqYpX3Hifx18vF05yHOflAJ9wVFSJqJh8v9VGM+M5Krq3EXJCS7WBQ4kGqWlEYg7p/pjWkpE9IMbTKpciBBioyd85CR0MpAuTrIzctOs4Wr0iAplaf8p8muTJrpl+KZgKTGJooaa83MkUykdnLJx01MJH0jeGiYWKcu+sLcTkzw704z6wy8/kKC0BmbpMsXNYqKKtYuWLXeyI58DkSFGHbwtsd0XBXbuMeR1m/fIr+G0Yi5I4CnDmuxLFKciFlkJM6BQZIfBzhzKqrfS3ZL5sU1+mkcdOLSYiJ0oqkRFWpZW1EcvvCoF4MCYrdp1qakIR+2ZMGyCYN+xUr4yYsrMrytCfP/08IfYQfglaTHa8KwP5RVQIza4OHPrTf51K8LnQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(376014)(23010399003)(366016)(11063799006)(4143699003)(38070700021)(56012099006)(18002099003)(22082099003)(3023799007)(10067099003)(261021121427099003)(261009223027099003)(261022075727099003)(261102123227099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?ih+GwFFZI/oJSD6YkPqtatR2b8uZ73yOGc4/htCa/3+z8o3kaRNDYhjXdPv7?=
 =?us-ascii?Q?iAXkO4856fgKZm3ka6txTNacWUUrnnKKSrt7lqU7Ioztr4E/4ZzXoHYRKouQ?=
 =?us-ascii?Q?aaX9BikGsGoZeULWcpNt5JXZ082fugaTLsUzjgVuBRDpNotAsnd1S3h0I4ZB?=
 =?us-ascii?Q?jTiot4e2r6/zmD0fMzxtdo2MH3b99UGxHfV1FCN1Bh4iYX4biZltwVxBqwhH?=
 =?us-ascii?Q?DgBcbKjsrT4BINcP+EOE85tBdvmuUp46rNgxrX02om6GpwGrAvkptNYLFNUs?=
 =?us-ascii?Q?BNioUsCXXtGmiU6nzyDe0wf9x+6r6bU8+6ICKh/p7PfdnOLWPhzTo0VF0hz8?=
 =?us-ascii?Q?R6Hro2CwydDhHn5Tk+6oL/w7KwimGwr64uI+XaH86e9JP+JItvIZQ2E8ALQC?=
 =?us-ascii?Q?Cjr0hWKS4U9OO9++zmVvp6JsjwbZjdFrr0SL3EaHBVcB6Pj6jR7da7DHim/m?=
 =?us-ascii?Q?1sT3LhoAfL1UUv4yZD7t0XLAXqTYzqo9g2vs7dadwHlqM+8knZh93mCdxdy6?=
 =?us-ascii?Q?WTOyoPrseccTs7yWaf9tccUjqxr3fkWKHgG/PVCvRaAxsy3+d5+BhwVXgnKp?=
 =?us-ascii?Q?7RE78WAQc5h+1fjktttaAqB+suu1n4ua0x9YY2zM2xB99ScWFeritNe6X0js?=
 =?us-ascii?Q?CtI+dFsOuenf8eRoO/LwB09TKEjs+gMhVzZ+vMEXJyfTipaXOmqHCqmV1vsr?=
 =?us-ascii?Q?ktoqX+p52rkfuKYjjC8Nn+vO/NZvHHkN06OqXSdY7d4m/EstQuc0SN7vQq09?=
 =?us-ascii?Q?AF60liRMZZ6H6LFloO3e1pee0TlzjGteUNWY6JmsNDANrAnAKbPaZkOD6s+W?=
 =?us-ascii?Q?qh/43If81bbcI3RcqX/kbZHd2lcplbeS+vgfXAFDaHIlCIS92eGnWL/0PVrI?=
 =?us-ascii?Q?4IyqTSE+PsqETKEsssiQllq1y/yjMCakDQBE4Kaq8jcl+jw74w2CGCMaxxgv?=
 =?us-ascii?Q?T7gZEnHfaWJB0YRhiMPWXH/SRwiBTEHDFwtFN6Qi2tD2o8HUgBLxdbRCvZXV?=
 =?us-ascii?Q?te951PqQHgfsp5dcw2QKctHheuQoPYzEJBnQA7vzntg4tVcmBvsrL6mL1oys?=
 =?us-ascii?Q?H8ittHmwLjCI2HBW41qcfEwe21AkzqY4IOQ+Af+GBj1fYGKKG8yivOU6TyiU?=
 =?us-ascii?Q?YzTtTggdLP6UOg0e/Y5+SMLipuEBL3pGU6pD+uXRS2pPghCcd7A0tQ7NikH+?=
 =?us-ascii?Q?mfTqovBUvxPoyel7JEgYZBZ2CRsIN8JAB8p3xFp4LDF2a7VampGOjAnPAv9d?=
 =?us-ascii?Q?k7fkgZAAVRq/bo7lDj7rdS2qGBfnoDW+gCEbLerQk0E2Pzu7viAesheFCeBS?=
 =?us-ascii?Q?LscyE5459jnkjuTJUdKWv8I1QQHw/AMrAQ4gj6g1oIxf7RUf9B12AAEJC4IC?=
 =?us-ascii?Q?Lf4Ut+0I1pIdlqrKlBz1BvHvwxuzdkqrtzlVlX5/dw3gxBNjsDa5KB9LO1yO?=
 =?us-ascii?Q?0FqZ0ET0QE1iFRaf/o84C+cLFPUMdQng1BM6F6P1reC5t6Dvj8xMNbGTopHO?=
 =?us-ascii?Q?wFR5gIgRcYVFQ77QjoU/Ofu4yUogUcshNcOJ90WmVd1E1Erm99uc2HLKZftW?=
 =?us-ascii?Q?yOg4cqifqN6yN6HPoGD6UBV+TUvXH9hcuV+0yuAN7oh3OTnp4BQaJzywLMhe?=
 =?us-ascii?Q?cDQrQqh2FdUI2Wla8EUMTxTcG2QPnTmzilD8EzbQ3YoEJbBvv76teG6AX7nA?=
 =?us-ascii?Q?/zd7ov02gdVs9/8wbi1zc16bp2cBxuw/kabn3Glf6A6UnsOBxkDzgM9MopFC?=
 =?us-ascii?Q?GrE3xK5HoTQLtFX/M8bKPYO8aJkp2eE=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: XMht7OATiMZWMDhe9U9jnWmOZtjnZ118uuIgMWGHab4pQP7gg3Ga0MnTwtD87s0ybIxjCBgw9v5QGVr0OotyYkOw1NW9F+6DQ6cT2e1fEbsWdSp5EbLCpS1FqqXDbqLzNc2mjAlPwWKkjOW/96Lw3RlcjkrsnjxCFQ8Zjs6w1+2PARXF0g2wmglQcmUWDElJ08S81MOjwYfALPFt8FpcHW9KF24xWm8gqFLMOtBmx2Ef70arSByAHw3EXCLwfeN9BTYQtcmEp/1xUOIqK+KS2P5DzgiaFXRLW1VSQIDwIXlYrhQv5c2SiAyGFyBMNx6K+0ZlVxb98ZM9XvZ2KBZARQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57117084-0005-435a-3e3d-08df618f0b93
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 07:25:11.2179 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: sC209hJ36QD0mB8NSm8c2/TFBrK3VqKndeRsCD+CE9iHiGUD+3N4krttfo6r6Lk/QPubjTg0eeW79pFo/rFN/A63qlCOcIAPv1jlVS3vmbw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU6PR03MB10941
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

Hi Padmarao,

> In dual-parallel mode the Read Any Register command is striped across
> both flashes, so a single-byte read only captures the register value of
> one flash.
>=20
> Read 2 bytes (one per flash) and AND them together so a status bit only
> reads as set when it is set on both flashes.
>=20
> Signed-off-by: Padmarao Begari <padmarao.begari@amd.com>
> ---
>  drivers/mtd/spi/spansion.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>=20
> diff --git a/drivers/mtd/spi/spansion.c b/drivers/mtd/spi/spansion.c
> index 1dd38667062..fd0a7281f39 100644
> --- a/drivers/mtd/spi/spansion.c
> +++ b/drivers/mtd/spi/spansion.c
> @@ -104,11 +104,22 @@ static int spansion_read_any_reg(struct spi_nor *no=
r, u32 addr, u8 dummy,
>         if (spi_nor_protocol_is_dtr(nor->reg_proto))
>                 op.data.nbytes =3D 2;
>=20
> +       /*
> +        * In dual-parallel mode the register read is striped across both
> +        * flashes, so a single-byte read would only capture the value of=
 one
> +        * flash. Read 2 bytes (one per flash) and AND them together so a=
 status
> +        * bit is only seen as set when it is set on both flashes.
> +        */
> +       if (nor->flags & SNOR_F_HAS_PARALLEL)
> +               op.data.nbytes =3D 2;
> +
>         ret =3D spi_nor_read_write_reg(nor, &op, buf);
>         if (ret)
>                 return ret;
>=20
>         *val =3D buf[0];
> +       if (nor->flags & SNOR_F_HAS_PARALLEL)
> +               *val &=3D buf[1];
>=20
>         return 0;
>  }
> --
> 2.34.1

As we discussed earlier [1], we should isolate stacked/parallel first.
Could you consider moving forward with that?

Thanks,
Takahiro

[1] https://lore.kernel.org/u-boot/PH0PR12MB7470C5D5A869FCE89139C00DEC2E2@P=
H0PR12MB7470.namprd12.prod.outlook.com/#t

