Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92256606A32F
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 11:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EJAFt3I7;
	dkim=pass (1024-bit key, unprotected) header.d=toradex.com header.i=@toradex.com header.a=rsa-sha256 header.s=toradex-com header.b=RV5hhVvd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7037C606EE;
	Mon, 14 Dec 2026 11:30:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7vcURqgLcc-2; Mon, 14 Dec 2026 11:30:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B17FC606DB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797247823;
	b=h4DvL5MzjePEH43yoJQWcmpwE/7JklN4d1PjF/Ltj43cttfIj9dkvy0zu3GUruZcNNrH
	 dEUF98Vz0zVoFvrYvrs/LXnBsXlGo7XP+OAw6Q6fy4Qe0ds9E2VuNrw5FbcXCVsxWJ3EY
	 KBQgFTI1d+DzN1eaAPizA7JGq2+cdnrghA47gzNrAWwusWyH4n5DzxPWyw+b6AuQ+69wW
	 jpFQbObbz3Tehq9k5Rt7K0JsrN0NUAHE/N3sBnGzJlTrfAVq0SpiiV6HDv4OfgF7XLrVK
	 k6BLsC6HE/SezI2I7LyiE6erDI79xlHYVGpI/i3/dNt22Yc7hHCioa7dnbymYY8bAng==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797247823;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+hQ5GSghjojLhxOrhKRelHx8cthiRxv02cp6Xmi8n1E=;
	b=ZlgCRht+dN+nnxX0JESeiZ/cpq/MU4iPSaoaun+Rvk5MEAt+GbS/dNc9hqXYQpPUuZB9
	 SJANtAl2IyozCZhny5GEGMyAwO5pGfLAcoOAcWGtMhhFUxaavtE91EGxfcORHVuLssQYb
	 9pXEyVLTbNFn1mO/y2PxjlDwAVpKsrdYt9S9vg+7DWeP+84Ej4p6FdFHjtSisTCDE4mdl
	 QbLkO14Gy9jvtkorsnjBy7ybxqZueAJNQtGULki9u0IRUJaKBFQWJ2+JTzdwIYji1uxVY
	 Ia+8LR4dHVCURHd1aoCaSiUpFlo81M46/I6C4dkWsjDqx5OICC07DgGJ+tkw4Dn4ztg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797247823;
	bh=+hQ5GSghjojLhxOrhKRelHx8cthiRxv02cp6Xmi8n1E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EJAFt3I7R68NZnDfSxO4ix/rO4EFhBUKcfpAG2JcFb3c6KmpqhP841gK9op7mIR5Q
	 SLSnxaE6SlMgXZZHzjs/sMDbAcMp1mbWGGsKpFWDb5Fq1fTVQvjwLN8XHzmH1O5o+8
	 DHs9eQGPf1Iwjy/kx2vXZclDMmHZpVvqfc71se1uLfdJz7TGUD40Rwd0i0MIqTAxiu
	 ljMwV/CaKHQaIzR5M168rJk7/+2MI+gZVRn4XRS0I+zGdqN47Rmdu3rZfFnowfFVQC
	 yH8MOqbobQPR2kF3rDLdJlotJ/9bUx+yhL17K6tUNjKBfCAW59Itaz7bnGuT8BqYN4
	 dutNLZ3RuUEYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B17FC606DB;
	Mon, 14 Dec 2026 11:30:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 43955778
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:30:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4059A80E09
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:30:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OnN55NOXFjCR for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 11:30:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E088F80DAE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=194.104.111.113
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=194.104.111.113;
 helo=de-smtp-delivery-113.mimecast.com;
 envelope-from=francesco.dolcini@toradex.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=toradex.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=toradex.com header.i=@toradex.com header.a=rsa-sha256
 header.s=toradex-com header.b=RV5hhVvd
Received: from de-smtp-delivery-113.mimecast.com
 (de-smtp-delivery-113.mimecast.com [194.104.111.113])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E088F80DAE
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 11:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=toradex.com;
 s=toradex-com; t=1797247817;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=+hQ5GSghjojLhxOrhKRelHx8cthiRxv02cp6Xmi8n1E=;
 b=RV5hhVvdUXraLPz0hCM7+kieW9WMVCkof/1O0/cyE+Ro+DeXKXX8F/JGJrDELUUw3Tiqt1
 Tfl5h8f8AsRbVqJbUFYtTa6VT45jvmZ6zEkszYZmUKeQSDU7WhFXdUcQsOXQSVrvZOADEz
 f+uSd3Sf/Wofe3O0by9XypzWE88waoc=
X-MC-Rep: binary re single
Received: from ZR1P278CU001.outbound.protection.outlook.com
 (mail-switzerlandnorthazon11022126.outbound.protection.outlook.com
 [40.107.168.126]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 de-mta-66-SJ2ozmUJOgeF0hiuoGXO1g-1; Mon, 14 Dec 2026 11:30:15 +0000
X-MC-Unique: SJ2ozmUJOgeF0hiuoGXO1g-1
X-Mimecast-MFC-AGG-ID: SJ2ozmUJOgeF0hiuoGXO1g_1797247814
Received: from ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:2e::8) by
 ZR1P278MB1088.CHEP278.PROD.OUTLOOK.COM (2603:10a6:910:5b::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Mon, 14 Dec 2026 11:30:12 +0000
Received: from ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 ([fe80::88:6821:13f5:a5b2]) by ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 ([fe80::88:6821:13f5:a5b2%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 11:30:12 +0000
Date: Mon, 14 Dec 2026 12:30:09 +0100
From: Francesco Dolcini <francesco.dolcini@toradex.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>,
 Fabio Estevam <festevam@gmail.com>,
 Lukasz Majewski <lukma@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Stefano Babic <sbabic@nabladev.com>,
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>,
 Tom Rini <trini@konsulko.com>,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 u-boot@lists.u-boot-project.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v4 5/9] colibri_vf: use the VF610 clock driver
Message-ID: <ax_TQauO83GK7PS7@francesco-nb>
References: <20261214105542.2553543-1-mehmet.fide@gmail.com>
 <20261214105542.2553543-6-mehmet.fide@gmail.com>
In-Reply-To: <20261214105542.2553543-6-mehmet.fide@gmail.com>
X-ClientProxiedBy: FR3P281CA0114.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a3::6) To ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
 (2603:10a6:910:2e::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZRAP278MB0495:EE_|ZR1P278MB1088:EE_
X-MS-Office365-Filtering-Correlation-Id: a4db02ed-b78a-4b21-00c2-08df59d59de0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|7416014|366016|18002099003|22082099003|10067099003|261026121527099003|261022075727099003|56012099006|4143699003
X-Microsoft-Antispam-Message-Info: 3V5nsm5KDIO4rWR5t52JP0Z9XuNOSytPX9TtxV5kGNVHFUvOwEGvCyIezksfEEqJw+j6LEElM3sFCDFAAEAuo4QeDuE8tjm+EW1uPh9htouM4o8+HM4Ds0fwjm+A6xS3kLpofwrVq8UboUY4D7TpYZorl3QuoqLJkSKYXgAeykOYNlDcarkz0VPBia5kzjugCH557N+VOUeZ+Ti0+vSOZn4jwVLh598dJ9j1bG2epM1YbfveD/f25JcU/3j4LWQkcnZHLfqRKJAlZCCYDO84gEBTI2JnWE+pgXxmP4qajaXE7pVFt25kBma3dcZyy7Er+CuEQfkgfrOT/GltwfUJ9WQGeYcfuh4vW3XTMkJJhqZJHO7s2WfYyKL1lo8MSecvO7MlnkGoOS9DsBCom4e1Sj2uJ0ynt8Z5z58dc8GluVs7wVG6ZgtqZZsB62Vl5W46yhF9EUbatoNzQZYA73vfImol7eVT94w/05rUUVRs0X18ySP5bvPZvMBgmAmuJPtxU/U3t7ok2UhR05oPLzRqwbORBJhUuD2x4DC0OssnpkOb4nZ+QpW1xRyx1kdhXMU/vgamX3I84mI3ve4vx+n8co+5mPrIsnuE6QqP5qPfmM5+4C5JI5vl/I4V0NqQYixOZVYaZWcy/SSWX4WVQenzCbYYHTY5LakO2CdtO6f0Wy4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(366016)(18002099003)(22082099003)(10067099003)(261026121527099003)(261022075727099003)(56012099006)(4143699003);
 DIR:OUT; SFP:1102
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xTCuYP9HSqGlLGhSxjQm2b+0/QCyOTnoY/FtVV5VRz4/aUEMOfXMI+ucQ7tI?=
 =?us-ascii?Q?B06ZAbTNHnDuOwvWolPndMBFk0j1ZaaoQHUBBTbiF9fKAp5X7kaPRMjLc7ou?=
 =?us-ascii?Q?jD+rP/jkGlowe26c6/j49R+OCjR3EfBzjEXe8JR+Q7pWgx1EFvKdw7bVJv24?=
 =?us-ascii?Q?6i8bIUGi1LUSu17txPtMIh3y0ik8qoE6MIYmEd8ayuqJq31QEnNRpCEX8K0R?=
 =?us-ascii?Q?di7EmMhodHVXcmb/YQHfZkbM2GeRpQd62FGFyh9voairwg+Dz/StoquhzXf+?=
 =?us-ascii?Q?CQRjIDkqpx9zKtNQKRdzmedm/mSiErR/JlObc+2r+lNQqK6bVUc21bD8DVq2?=
 =?us-ascii?Q?E43hOAjz+Vkw7Mx3EVnRRJDTP8zs394Qf/Bj2VGHUFM9yRM4EOIHYFEbLJPF?=
 =?us-ascii?Q?cG/jJ9OqIPUHO6mJP8CR5F/tnciLiYMNfThPlJ+IpRmrEKL8vbtz0whmyH5D?=
 =?us-ascii?Q?1M3LSSWU824WtJxjR7jukVb90JeZUb7DW9XpswhyO30ltPnQ/kes/EnTJgfr?=
 =?us-ascii?Q?uXX1m5ghgZFqCP69pH0V/GD0S1b2OIpqFRgiek64BdEeTxvQDpNRUTBJNQqs?=
 =?us-ascii?Q?o5EgfIrTVdOOP2jls5TKgT3gpQ40fyXoNS7aBqqz16P8QwOFYoKqP+kvMDKZ?=
 =?us-ascii?Q?yMmnmymcpBDGGp60Ho6pIjqJZKBks4yoOeIFgjCFA4cYqhYl4E0Sz699MAW5?=
 =?us-ascii?Q?Dvh8U3zklTqaTZ7B3OKzLWbgG8SgscfwfWx/P5lO1sR/2353fwgUEw9uKsvz?=
 =?us-ascii?Q?LdJH9PwAvipnaQ5u/HRoihJiFSdPvFQHWABqyiLAXGg4tgzJSHBOVARsTIwO?=
 =?us-ascii?Q?RiiJpn3w0f37rhBkPawGXln6zGV6olkWavToGGptpIWKsGIK7n+g0wh8iGzj?=
 =?us-ascii?Q?fz4QVQObeQfhHkOWqVunrb+IEjuohnLrWNa6BMZ0XKDc60q7QRK32rIvfbIz?=
 =?us-ascii?Q?zN/AhDHYUKhCo0c8/+BPs3Yc0h4f9w3wfo7HJ8WHLaslsLkaQGThG9GQ61bl?=
 =?us-ascii?Q?++I6tt7Rcp3tFEe69+r/OLUsQR9UyDyrb3LqHW+H+4+jIO4jjUY5CHjJeUnP?=
 =?us-ascii?Q?d+9WCDJBoHDEsE4BW3ABjBMlNmyB4bX6YXiG+CLfAGtxWZ94sZ9paCp+vITr?=
 =?us-ascii?Q?X6g2xtZUD4Yyj1oPXLITnQytT3qE0gh1tGQtDjun6SB8s8tj0SNQDlm7HWg7?=
 =?us-ascii?Q?R+lL24jjNqEUsgt7a/D6s0zYcoqSfh3spee/+DIG1dIllUYCvcEzT7qcv1fK?=
 =?us-ascii?Q?a5gI0nDxma/9ZFJ7QzmzODSFt1Nfzb3Ymc5gxiScHAc5i3IWP/DLTZ/qj39A?=
 =?us-ascii?Q?QGrjRdnBGGAk7yxX81DgxC4PPQ+bzz4D5eMpIOzvMjiLPoeebPWQ20eJDzwN?=
 =?us-ascii?Q?tHR+n1pE9GLi+3o8bsPA5SaszflegCLzd+ilCgWZ92tIUFLKatQ0iz39MTrf?=
 =?us-ascii?Q?/LoWJj0Y7oVjIk1YIMXhX1QsxbcRbNfRaYA8KKHeYlfqgNVVPcLa/KEibvTr?=
 =?us-ascii?Q?C+7jFMa9m3SfPmUlH/lxwcJ4shPAJr1wyBfJ1rT8AqlBqHgklEAK5EJZIGfq?=
 =?us-ascii?Q?iEX5jDO9rlaKDyxhCd9iSGaxAo2vhF9XDNmRyFnpggn9nMgffuc3ELY0f9P+?=
 =?us-ascii?Q?XpbZOoao5NgF3va97bi1zbJl+4/LV9FpZd9q8SLu55zDOR5UB3JOqtC0m5H3?=
 =?us-ascii?Q?qttqOy+wRzkKxIBZ8s3WPlC5yEjQz+RPF3jh1puZbbbrvJZtDSIyCks4ycan?=
 =?us-ascii?Q?TUnMmgK88RQlvvVhTATQO+YHrHEmoRk=3D?=
X-Exchange-RoutingPolicyChecked: OgKpusY0uPxR4bOQi07xiesXaKTRdsjwTRSZk94Xi2Wc0/vFxt15NYHIWY1UOy6QSR+3kgs/Zk/ml/s1qer8IpRKao2S+YJhQFuh7w2kamJB179FSrHR2OZg0FjOP4AvRcjSY/oM/1HvTZEH2R1sI4QjtToUvQxTO+IVReJ+Y4D90F1wI59LZi6Sv6W+LU3tCCG85IgttVLrdmJM5JDg+zLpjMMkR8VtXA6nzHgYGiPGPl0YeBOrZqr3/by+cuiF2CEHVUVbS6cqRwfAgJx5OWj4FjPW+coTCS33GTJEmCac1lT9Pe2WHYd96LX5wG6OhfrmL0Z7K6HMTBvoRTaqcw==
X-OriginatorOrg: toradex.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a4db02ed-b78a-4b21-00c2-08df59d59de0
X-MS-Exchange-CrossTenant-AuthSource: ZRAP278MB0495.CHEP278.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:30:12.3012 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d9995866-0d9b-4251-8315-093f062abab4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TDCXlhcZ4keExFlx3iizWI1wHaNPU09v4mCpcYyKsXqvm6F9f/U7LwsgP1UaWVfWsGXOrtjKbdAyBlXAbGc5+Vz0TK2aGTFJEFpJztmVP+8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZR1P278MB1088
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: H_xM2z-nMNENVIr14JPh7W7xwgSwzhwV9MOu6ic5OGo_1797247814
X-Mimecast-Originator: toradex.com
Content-Type: text/plain; charset=WINDOWS-1252
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:55:38AM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>=20
> Enable the clock driver, also before relocation, where the console asks
> it for its rate, and give the early malloc area room for the clock tree.
>=20
> Drop the 50 MHz NFC rate of the device tree, the VF61 one, so that the
> board code keeps setting it per module. The other assigned clocks now
> apply as in Linux, which moves the FEC timestamp clock to the 50 MHz
> ENET clock.
>=20
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> Reviewed-by: Peng Fan <peng.fan@nxp.com>

Acked-by: Francesco Dolcini <francesco.dolcini@toradex.com>


