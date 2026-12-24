Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06C1606A31A
	for <u-boot@archiver.kernel.org>; Thu, 24 Dec 2026 15:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vwTnoXCU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=infineon.com header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=eCWICzfI;
	dkim=pass (1024-bit key) header.d=infineon.onmicrosoft.com header.i=@infineon.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-infineon-onmicrosoft-com header.b=seY6/HlR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 781BE60ADE;
	Thu, 24 Dec 2026 15:02:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YelrlFZQMjBj; Thu, 24 Dec 2026 15:02:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7D54860B6C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124544;
	b=XeDwdS/aW0sMJcGBO2UykxBr+8zumLD31fUQRGe42GUS9s0e5RjqEsj6IseuMujxttY3
	 ZHLhHCgYWC+kd5vwRItlClO//qalj54nkbN4XwRuYpxApCAEYA5gjOgfyL+AcBNixD6+D
	 A5Lc7x8NBxza4o4MxjW3YiBgRi2BPrBZN/miMXuXbzXmQCIfrostZ7oUMz3gU0t527ScE
	 0zCZ/Ad4n6S9oCZfHQF94MQ7Rw2KbsjKOlJpmwEM2L7/DEYbozSRHfMj5cm6NeXRssbZa
	 rCfwTq3hc/7G1ltIqrRbvRXTnGLvqJVVI6A+DFhRP04GDfIz7jtegjmtIPYWRp2TvIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124544;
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
	bh=Nf7oRfkPT848hmW1Lf3ZgbnbHRwgE/Cld4ieDWBkQPs=;
	b=qV5dCN6y3+RaKlfvNJa+wRpdwrMhGAUWPLer5jO67gxE8ZnjfLrSC3EsaoYeydHwGcFx
	 qFVa6fuhhkm1CssoVZ5HjTqzmG9wFPeTYjzX8tFjZ+zc1FkMvuZ/wPJu74eXyegISYAXI
	 Gb40GcCeu+ONFJy5g6JIRu2SFax6dXlCpmj3FXdeK20zH7WMYkyV6e1rpGJc2fA4VlADc
	 SQjGOI14xvtMepVPR09bRn4pfxqU9Xunw8qfrhkN+tdAtlOazGkAVtvdFWeLq5ZBHRJvl
	 3gMXfVFZYI9mvmqwsUNF9TagoJkxqpivLzIUVVaI0nXLrfajKuPEUk2TfPUySEqJRUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798124544;
	bh=Nf7oRfkPT848hmW1Lf3ZgbnbHRwgE/Cld4ieDWBkQPs=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vwTnoXCU8filPrC7DSMlFR0PRAO3a2Oo7R2ru3TJoBLMMS7Ap6atrXH1WZQTDPgbt
	 p8RvtwaBNtDiuYZ8U+94d40i12Xty4AxcdynI9zmRx4t43uMAq+jEfNCDkPmS0yj6V
	 YXSHAkmzreyW/ccG0nDp9AMzGcUZb2VH2fDopdhR5dsvvsADto7p13qTzTIrJeMJml
	 XQmRZAy72zE9Ugg0K84PK5Fu9CwIermCVRXelcdRFMyXmgFD7JnF+PaJQ7QoXh063F
	 0uPTcW6PxHNPwAkC5jhFYEhoXWsNIgZk1F/9KgrohMQElJzSrZaqfa8jJb9+pWM5yA
	 Sdz4BBiB2JbuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7D54860B6C;
	Thu, 24 Dec 2026 15:02:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F01753A4
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:49:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E15DD40BE8
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:49:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dPmfc2TL0_5A for <u-boot@lists.u-boot-project.org>;
 Thu, 24 Dec 2026 06:49:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9EDEE40BE3
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:18f0:1e00:4::4"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:18f0:1e00:4::4;
 helo=smtp2.infineon.com; envelope-from=takahiro.kuwano@infineon.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=infineon.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key, unprotected) header.d=infineon.com
 header.i=@infineon.com header.a=rsa-sha256 header.s=IFXMAIL header.b=eCWICzfI;
 dkim=pass (1024-bit key,
 unprotected) header.d=infineon.onmicrosoft.com
 header.i=@infineon.onmicrosoft.com header.a=rsa-sha256
 header.s=selector2-infineon-onmicrosoft-com header.b=seY6/HlR
Received: from smtp2.infineon.com (smtp2.infineon.com
 [IPv6:2a00:18f0:1e00:4::4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9EDEE40BE3
 for <u-boot@lists.u-boot-project.org>; Thu, 24 Dec 2026 06:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
 d=infineon.com; i=@infineon.com; q=dns/txt; s=IFXMAIL;
 t=1798094972; x=1829630972;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Nf7oRfkPT848hmW1Lf3ZgbnbHRwgE/Cld4ieDWBkQPs=;
 b=eCWICzfI1qc6xPLCmPsjCbXkmXugy2OPMj0AzwkAI6BdmhH1jv//iyuY
 qVaHEq2tqG63c2FBVx6CoU5ubFuYRIIXgkiYY/pbhXrDE8miOWNzVzWpF
 9NcwxuicJblm0FtN3nzhGEwBi6QebyUdXtO4B9Lh9TOHQSBT6DbY7WnuJ 8=;
X-CSE-ConnectionGUID: qbLRbuLGRzC464U28k9Fuw==
X-CSE-MsgGUID: SIfjdvqcSrOZLHIDSQ6L8w==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="197388970"
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; d="scan'208";a="197388970"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO MUCSE819.infineon.com) ([172.23.29.45])
 by smtp2.infineon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 07:49:29 +0100
Received: from MUCSE812.infineon.com (172.23.29.38) by MUCSE819.infineon.com
 (172.23.29.45) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 24 Dec
 2026 07:49:28 +0100
Received: from DMUCS0011.ifxdmz.net (10.32.24.69) by MUCSE812.infineon.com
 (172.23.29.38) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 24 Dec 2026 07:49:28 +0100
Received: from DB6PR07CU003.outbound.protection.outlook.com (40.93.64.93) by
 ifxsmtp-edge.infineon.com (10.32.8.117) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 07:49:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=infineon.onmicrosoft.com; s=selector2-infineon-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Nf7oRfkPT848hmW1Lf3ZgbnbHRwgE/Cld4ieDWBkQPs=;
 b=seY6/HlR1GtzhrcYmBIVuUemgyoeZVepMk9JNtAQnmsJvhDkzGz5EKQlZ58ryHz8GoBeDE+3yTe8aXsNPvIR2POA097Ys/l57Lmbz7lv4c5gZbkZ0W/hUaV+Bcf0UIXDTtzOoC7HkKP18O4ib6/stluc+GJdsMYxMdplP1TnrPQ=
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 (2603:10a6:250:101::14) by VI0PR03MB10566.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 24 Dec 2026 06:49:19 +0000
Received: from MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18]) by MA9PR03MB672438.eurprd03.prod.outlook.com
 ([fe80::bc79:b6b8:9e94:bb18%3]) with mapi id 15.21.0731.011; Thu, 24 Dec 2026
 06:49:19 +0000
From: <Takahiro.Kuwano@infineon.com>
To: <trini@konsulko.com>, <vigneshr@ti.com>, <gigadevice2025@gmail.com>
CC: <u-boot@lists.u-boot-project.org>, <teng.wu@gigadevice.com>
Subject: RE: [PATCH] mtd: spi-nor: gigadevice: Add support for GD25/GD55
 series flashes
Thread-Topic: [PATCH] mtd: spi-nor: gigadevice: Add support for GD25/GD55
 series flashes
Thread-Index: AQHdh7nzB/CwsVmiMUKRHB6Ojf8KardjZdQAgAhrZaA=
Date: Thu, 24 Dec 2026 06:49:18 +0000
Message-ID: <MA9PR03MB6724382E1D9638F4B49176078D9326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <c03010a7d5ab426f875a75ae23c586cd@gmail.com>
 <179763099233.1640626.3587769104057394019.b4-ty@konsulko.com>
In-Reply-To: <179763099233.1640626.3587769104057394019.b4-ty@konsulko.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=infineon.com;
x-ms-traffictypediagnostic: MA9PR03MB672438:EE_|VI0PR03MB10566:EE_
x-ms-publictraffictype: Email
client-request-id: 8a210596-b02c-4a12-a376-28fe5874738a
request-id: 244ce8a7-9f7f-4531-03ec-08df618a08c8
x-ms-office365-filtering-correlation-id: 244ce8a7-9f7f-4531-03ec-08df618a08c8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|1800799024|23010399003|366016|10067099003|261021123027099003|4143699003|11063799006|56012099006|38070700021|18002099003|22082099003;
x-microsoft-antispam-message-info: LrtyAO6kYt2gPJQ58OIgeWAGAA2VQAGKhEU93qPP5T34LerXD+qooQ7U0b+aB+IWbBJpvwVvkI90YoHbM8yxdlvwNO9OQ46LIJCtPsJZCLDKvLtKdszVLtANJlC8sOvieOUgLycxAoTFdSMtqvQJ6Yn5FdZa4tS29wXjYBNyy35ruaC1lm6Z0kzJ9jUGh9Bd5Bwk011toJj8yZd1YBAaHCAnGLZ2BAVeYuKk76p02ml1lCofy22Kws77FIM/dJaPctE/RD9BwC61Ry4eoFQJd5XqUWu3Ps7GRzK0CX1+k7gEuwwY4CGHag9sp8jHelX9IyNFJtFpadJUSNBKRwm+W/ebSlO9FbKW4+j/ZiubAadOBnOiC6DoF/jaQCVpT9aaAj5ae3ulJV8EjUtvtSR5b/x4d6m6yPb/He89OWT5/5KJiZCCMjSISQ+e1L+x1WkwrjENRHkaVH/zfT9fHLPas78bZ7jAUsJocEJVelIOX5T8OAvmh6AkgjIivHxphqXyBVc82x+N/hWneE3rg3ymjrUdOT+PMvf2HlnY0G+OdnbsUxtV0cDjZSoXgMVBC738DeWB4YGDscoYIt+1SLxW86dl3PyqVArzFghJPmNsfy3Z+QEi1Wh6yENKAz4rrdhIS0LexvJyPa+QqES+zrsxfnffe9WZYjfoAzphvZf18kQzIqfnpNuMOSvyghueWAybcX2mbTbzx2vWzvSjgC2aPWSw59fWcTomVhTeG8HkS4E=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(1800799024)(23010399003)(366016)(10067099003)(261021123027099003)(4143699003)(11063799006)(56012099006)(38070700021)(18002099003)(22082099003);
 DIR:OUT; SFP:1102; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?anA5dHJOTlBnYytheGhjbGN0emZWaDlGOUtqR0pIRXJkQytmVERMNGVBWGU0?=
 =?utf-8?B?YTRWWDZPWTNQaDVWTE9mdlh3ZjMxelpZNThSbWFFcURjTW1PZlEwcWpmVWU3?=
 =?utf-8?B?OVdPb2E4MDlBMXhrOHJHbXMyamhpb1dmcHBCUEEvTENjM1VpUlRjaEN1N2pv?=
 =?utf-8?B?UlZCSnhyRDRxaVdJTjM4NGVhVUZsYjhUdWNLaERWSU5BWGNhUDQ0UGNRVmt5?=
 =?utf-8?B?R3daaUR5MU9HbTZHUm5hcTJodWYxVUhsTmFGNmc1SVZNcUpYUk12TTZjYTJX?=
 =?utf-8?B?YThkUHUzUFM2b080SGx2VEo0LzFLVTR0TmlrSXgrVkpyZldtTi80NzRHaUhF?=
 =?utf-8?B?OUJLa2wrdDJVa2lyb0I0NFRFWTkrb0o1WlNOQUd6Znp3end4N3Q0WEdjeFhx?=
 =?utf-8?B?TnZzZDZ1ZjlqTHZWQUt5dzZtM1ZVWTlwSjVmNjVnRHJ1TE1SajdUM05DUkx2?=
 =?utf-8?B?STJxUnhLWjFxQTBORTBUc3haRmxXbmhtdHluc3JPTTlBWnlvb2xOdWhjeUU0?=
 =?utf-8?B?SDMyQ3hMWEdqcnpKT0VVdXhEU004azhpRm5NZU1UNk9BZTBRMDgwUzhucmNX?=
 =?utf-8?B?eEdNWU5lSC9vMlNtcUhRVzkzb2JJTVpuREVZOUNYN245OHdheGpRNi9ZSkxk?=
 =?utf-8?B?RDVtenBDWlgxbXBERk5jSElVaEFZejczMVdiajhwaC9DRUgrNDB1cC9uZ0F1?=
 =?utf-8?B?VXlhN3lKSWJHWmdZZzRGQmRLOUxKRi9lQXVEdmZOd1FBamwxeHNaZy9RR21x?=
 =?utf-8?B?RjJoaTNaY3NBLzgrL0NUeDZ6SzNpQldFSTJWV0hrZng1S25pL2c5L2pla1BG?=
 =?utf-8?B?cmgwMFU5bkNGM3BscS84cGlQSlMrd0dFRHcwK0tVdnZybkJvWGVGZFdUSVp6?=
 =?utf-8?B?WHF3cDhQL3d4M3FwY1pMYS96c3NlcWpwbmVIS2UwK25sYzFlQVVtaHZ5WVVh?=
 =?utf-8?B?T3FUT3VEaXVwbEJpd04wL0VqbGxCRWNwUFhXOHRpaXpTS29hVDlkOU1WTnhq?=
 =?utf-8?B?cmIxL3J4Y1Q0bG40c0tpY1hVekNTWTNDTUhRVUpFUzY4ME1FS1VlSWZ3TlVy?=
 =?utf-8?B?SjUwZVY1U0hNZ3FTUFI2c2ZQd0NQdUk5SktUdzIzMFJUREo1Vm0wY1RRdTcr?=
 =?utf-8?B?V3ovMlFUUGk5eGNKeEhhYkhzVCtsZldNdlhTTitHR1RTdGNWaVZFZWlqcEtF?=
 =?utf-8?B?OHJtbDNiVTN0Q0VyOHlEMGVYRDlXQzIxS3ppQ2pKZnJoODFhRmlQZnZ5M1Jz?=
 =?utf-8?B?R1dnQU91dmE1elRIc3dUTGtoQ0tBWDBjQlp2cDh3eGRqdzZnRWRyTldiS0N0?=
 =?utf-8?B?SEd6Qk9wdlhFUFdHU204NjlMcUxDQ3VEVllINnhLdHpmOExRKzd6dklLQTJW?=
 =?utf-8?B?djdxVXZocWJTWHpra2NXMWl2NEFMVVBVNXBZbmlQSVNPVHI2ZWI0UnZyNXZ2?=
 =?utf-8?B?T0FZVWdQNVBmMlloL01NN2FiZHFkazlibjRVME81amp4RFBQSFpIUUVBSkNR?=
 =?utf-8?B?WFZSZWFiNzJQQm5iUXpMMG1UV0RmNkV4d0RGc3lHUHhKR05FVExZeXB1Ykgz?=
 =?utf-8?B?NmpmWEF4MHlPV0tscFQxVytxdUpVa1RuY2hxcVRVUlBsbWhMZmMrSUVaaGRo?=
 =?utf-8?B?ZzBwa0lmeS9QNVkyMnYvWm4xeEN6eE9CNVl2bEJheUV0UHhXYmxCZ2dZUWRK?=
 =?utf-8?B?bTBidzZXTW41OE5oSEt0aUxxWmFwbGk4SkI0QjRjMHp4Mi9naU16YmN6c3dI?=
 =?utf-8?B?YURJQVB1ZUNZVjhLZHpxRGIzbElYZjg1WkdGM1IybzRSZVBKNUtmbWRKdWRn?=
 =?utf-8?B?WTZaYmNKeTZlVXQ0cUpLOTZzMk5oQ1VKbExMQzhYd0VVUy84dXBLbEdCTk1O?=
 =?utf-8?B?Qi9nektZNVpMNnNvY1VvVWRRRXdycGRMWmJXekY2eklpL09XMENjcUc5cXNi?=
 =?utf-8?B?QmZnTldTTGRXZ3ZlUTlwOXVPQVdjVGlxcGpNOXhqTXExVXJYaU1hcG5XME9z?=
 =?utf-8?B?UStIN3p5M2NjRmVIclR4c3JwN2FybW9JbVo0WXE5MXBRc3UzYnlrTlYxQkQx?=
 =?utf-8?B?ZlFDZUQ2SnptcnFrQzZlN0NLOW5vcnZ6ZUNQSmo3bEJMWHp1dEMzYllqVytC?=
 =?utf-8?B?YXI3VXRnTXdHOVRrWFdCdWorbWZGa3NhL0NyRUkybGhzWmZ6RzhTUkNCa29Q?=
 =?utf-8?B?T3VZM2dtM09jK0pReFcxbllTQmVEbGtKR25VMU4zSktCSDZTVmFaT0pJOWti?=
 =?utf-8?B?VEZ5WGdtc2pSK2k3WmtpNjVGbUhzdld2QnNFU25FSUN5em5yc3ZFYzdNNUxq?=
 =?utf-8?B?Wmg4enRkempoN3VnYlhHdFhoQjVqV1BwSnVjR25QNHJxMTR1Zll4Nko0ajJs?=
 =?utf-8?Q?wRphyZ3jFcgZlIl0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Lk2Zi6BhyCjwHnvKJQ8ay4g7Bmw4BXsI6u+pTU9KWrKkZXzsWYZkXnKDEIcv7KH/6oUWUYv9HR9EaNs7qjxZSG1g/mVMtyUbyQ4G1S6RiWdNXcFHByUmzaMhW2Tk83Y5ZWefdOro/p/QoyFxfOBD/vRO0OuKpHoHcYQXBcLmFA9vyeeEtnV2t5qxZaBpNLYw7sJyFThl7B7xTPVXHvpc32zIQWDoYTDpMFuBvZydUIwUEC9dtVYz8fuMovGITKytAb5c8BUlB2gFXe4dL4Tmwm1U3Rw6yH5n9XIHjP+1iUucj4Hg0b1H748nM7Ccw5EY5skb9kw43c2tCQibT5O14A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA9PR03MB672438.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 244ce8a7-9f7f-4531-03ec-08df618a08c8
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 06:49:18.9510 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: eeb8d0e8-3544-41d3-aac6-934c309faf5a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YzTzXHBUM7US53e0X0Dyj074YHgvaw/oZRufYzU39bvXbsYwH6joRZ2JiYA6w5R4HFLMKnBJ/exW1cdOd80O6NuEsrJ78+pSO0aGCq1Ll84=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR03MB10566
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksDQoNCj4gT24gV2VkLCAwOSBEZWMgMjAyNiAxNjo0Njo1NSArMDgwMCwgVGVuZyBXdSB3cm90
ZToNCj4gDQo+ID4gQWRkIGZsYXNoX2luZm8gZW50cmllcyBmb3IgdGhlIGZvbGxvd2luZyBHaWdh
RGV2aWNlIEdEMjUvR0Q1NSBzZXJpZXMNCj4gPiBTUEkgTk9SIGZsYXNoZXM6DQo+ID4NCj4gPiAg
IC0gZ2QyNWI1MTJtZiAgKDY0IE1pQiwgIDMuM1YsIDB4Yzg0MDFhKQ0KPiA+ICAgLSBnZDU1YjAx
Z2YgICAoMTI4IE1pQiwgMy4zViwgMHhjODQwMWIpDQo+ID4gICAtIGdkNTViMDJnZiAgICgyNTYg
TWlCLCAzLjNWLCAweGM4NDAxYykNCj4gPiAgIC0gZ2Q1NWYwMWdmICAgKDEyOCBNaUIsIDMuM1Ys
IDB4Yzg0MzFiKQ0KPiA+ICAgLSBnZDI1bGI1MTJtZiAoNjQgTWlCLCAgMS44ViwgMHhjODYwMWEp
DQo+ID4gICAtIGdkNTVsYjAxZ2YgICgxMjggTWlCLCAxLjhWLCAweGM4NjAxYikNCj4gPiAgIC0g
Z2Q1NWxmMDFnZiAgKDEyOCBNaUIsIDEuOFYsIDB4Yzg2MzFiKQ0KPiA+DQo+ID4gWy4uLl0NCg0K
U29ycnkgZm9yIHRoZSBkZWxheWVkIHJldmlldywgYnV0IHdlIHNob3VsZG4ndCBhZGQgU1BJX05P
Ul9IQVNfTE9DSw0KZmxhZy4gSW4gbXkgdW5kZXJzdGFuZGluZywgdGhlIGxvY2tpbmcgc2NoZW1l
IGluIHRob3NlIGNoaXBzIGlzIG5vdA0Kc3VwcG9ydGVkIGluIHUtYm9vdC4NCg0KVGhhbmtzLA0K
VGFrYWhpcm8NCg0K
