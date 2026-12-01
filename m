Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5944E606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 10:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ogjMPwGj;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FaNz+zee
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 335F080C35;
	Tue,  1 Dec 2026 10:54:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4DZVGjTdmim5; Tue,  1 Dec 2026 10:54:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7B90180C64
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796122460;
	b=T0dK8cpvQS48LvzsnzZu0lMJkrwWE5ygsv02O+zar5Js66Lkpd/DBqbEuw//yPkqXAv6
	 gc6LOk/TMpEYONXD6UaPeCFpG4f0oBGfKoAggCrjKIBXmRUp3P9oiOBO2Id9cllb44UgC
	 JuSAy3XncHe0k/lvKxdma9u5TPE2CtGwJSq3wHOpVtPelhmRFYatL2pGjUFfHB/i6p86k
	 KM5NkPSFH6LZrNBNxyoDMMba1Aty4pEC7Tfj1/IExywhUlzETVXmCSZrgL2a+YS5REnme
	 sQSr8nnE1Qii3+3KX9tILWMOPigXcGUFTWCengY3a6o60CadMl4Nezd6V7vdpSZcpbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122460;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Message-ID:Subject:From:To:CC:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-Originating-IP:X-ClientProxiedBy:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=A0GwgoIXUjbkKVKUZX0zPY86cCxFL5+DJ5UjAwzi+D8=;
	b=jbI9F8u161zBh3E6/03sybgBAZsW9T/oFGXCBqF1OWaJmEJsJrR5oECP2TpCmQLPZjm/
	 isWDoXR6hWBG/YhZQLDaO8rZPIjBM9jyAgY5rMJp+JhJ3AxoaB72DfkO0Fd/IljPjAw+h
	 90jJr05dnu8Qb5pkjGtQSHaa/yyNN89MvueO61UrM2j2QnKvWPIBRSAPbLIID0/G9h8qn
	 AZv/lJzTj3ARqI82Jv7ykHsHyjU9vKyCBb7Ds/GUSpkojInm0J04cqSLVfM8+t2WLrLEv
	 SjMuOUNoWEcKQaBSj+naOCgmLJpLK+O4CMQOePjLvSpbFTQltQW+Iu5Em+j8BGuqTUw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=FaNz+zee;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796122460;
	bh=A0GwgoIXUjbkKVKUZX0zPY86cCxFL5+DJ5UjAwzi+D8=;
	h=Subject:From:To:CC:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ogjMPwGj9v4+p773Latg7iC5U3EIys6WPsguFLHwOJPtApltY5tbgXWLcRw32sl2V
	 ZcKOdCMg2ziYz6Yi6XB2KqSmplpYgmN++bizdMs965Ga0LgY8X/xaSzM/bPKuSNWp/
	 rrE0/N57OQwCwamrGMSjCtipA2/v77E55eT6EJG0xyp/+G7P1llpAJRLnaW1lKxMmI
	 RXExzm0hIAvszjHjjyyb8Hbc+KCVLdhJdWES8wqlfo4fybXp9ArxRD7ncIaSTctQI0
	 kSk9VCprwVUD2t+ph4PeGR06WwOwC1mvyso72iCPVxeD+Df5wVLTRQ3pBAZ4i9WDRB
	 TFj0M78AUv2bw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7B90180C64;
	Tue,  1 Dec 2026 10:54:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id AF987D1
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:54:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 950B780C64
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:54:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PiR599WT_q1b for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 10:54:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D0EB880C35
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20f::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20f::7;
 helo=osppr02cu001.outbound.protection.outlook.com;
 envelope-from=antonio.borneo@foss.st.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256
 header.s=selector2 header.b=FaNz+zee
Received: from OSPPR02CU001.outbound.protection.outlook.com
 (mail-norwayeastazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20f::7])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D0EB880C35
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 10:54:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A0GwgoIXUjbkKVKUZX0zPY86cCxFL5+DJ5UjAwzi+D8=;
 b=FaNz+zeejYrA33WkGASYCBnIKJgUNoLB2eD0fKp8w7e9vyfAzB6wpXAW4Z+/Zf99W+pDoLX1axMytEgMws1yYrfWs9taz1hO9eMBsL70gmfN37ZOnAXx434xgTQ2sNACEFJQ2QT1pU+GE7PqiseXOAJvwOU8ktbTwLLy1tOm9iW1VRgOCJXxrUWdU4AhiqWk8YzNPbQFf6m7ughW7dg4beYPZbLyHE9Je0XcLLXLO0Zen9XWftvYtRelDRj8Wz5/RUWavKivF6s3kTnI6msOPT+8lHx4D6O2wUtEng8L3IVQxNuNKZXGzpFSS6kDvsABsw8+I64WlbsotBHA000BCQ==
Received: from PR3P192CA0017.EURP192.PROD.OUTLOOK.COM (2603:10a6:102:56::22)
 by AS1PR10MB5746.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:47d::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:54:08 +0000
Received: from MAD0EPF000008C4.eurprd05.prod.outlook.com
 (2603:10a6:102:56:cafe::74) by PR3P192CA0017.outlook.office365.com
 (2603:10a6:102:56::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 10:54:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.60)
 smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.60 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.60; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.60) by
 MAD0EPF000008C4.mail.protection.outlook.com (10.167.241.200) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 10:54:07 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpO365.st.com
 (10.250.44.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 11:55:24 +0100
Received: from [192.168.8.15] (10.48.87.124) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 1 Dec
 2026 11:54:05 +0100
Message-ID: <ce5b62e188bb24a008aa10ec51df505654d994ee.camel@foss.st.com>
Subject: Re: [PATCH 2/3] ARM: dts: stm32: disable iwdg2 in
 stm32mp157a-dk1-u-boot
From: Antonio Borneo <antonio.borneo@foss.st.com>
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>, Patrice Chotard
 <patrice.chotard@foss.st.com>, Tom Rini <trini@konsulko.com>, "Ilias
 Apalodimas" <ilias.apalodimas@linaro.org>, Lukasz Majewski
 <lukma@nabladev.com>
CC: Thomas Bourgoin <thomas.bourgoin@foss.st.com>,
 <uboot-stm32@st-md-mailman.stormreply.com>, <u-boot@lists.u-boot-project.org>
Date: Tue, 1 Dec 2026 11:54:03 +0100
In-Reply-To: <9e4b7c4a-380e-4e1f-a8dc-41f4d4daa4ab@foss.st.com>
References: <20261105165253.587809-1-antonio.borneo@foss.st.com>
 <20261105165253.587809-2-antonio.borneo@foss.st.com>
 <9e4b7c4a-380e-4e1f-a8dc-41f4d4daa4ab@foss.st.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.48.4 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MAD0EPF000008C4:EE_|AS1PR10MB5746:EE_
X-MS-Office365-Filtering-Correlation-Id: 4fbbdb10-2b22-4d5c-4478-08df4f996c3e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|22082099003|10067099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: TQy5NaSRMWglQcV6gVbKN7d7JOfjgK/ncQ09EZmdhRwJ36XruMbFMpLCRMd3CQcTlZdb+utzBRqpzsadMPNS9LrfGT/0jsDRq0UOKtNxIIJW9JP49VxYdNEr86XxF0W/pyuDI39+0DD0eWj0ZSRs7nZrCaSlhM/NSPYT3fsZRWDodIR7jq4GVkqfwWX31sPbdF2w7XOn+uBaReHG9uQlA5rKvK53D9wxi4KQTHkL8058ppGWUy2dkbmW43KVS+M68ev0K1TNrAgGveo0z4RcStWnx9CUdB6kNG3FX0VcW/AvAH9ns6U1UKGlmMgHRwulfRGdFKpIjLu2vKaup/fJyWwV+8MfhdPvq8GIyj15NFUAMCxUYlnh9Oql9HZiFoFv4dFBbBv1uXHTbYZQ3u2jtFJify4vrxbtzYt+ontj5UrwuluauNpiAPNHLWacTtwtSaowwh2nCZDPB3nFWE9sYysnvSEAnovma65g7ZWQ7V+w85JbyAiEhh6yNS+R5weRPMM7sP3bWPlslznK/kgi+oHmNFhLhFAMlJm+KHXqallVQoDGhi7aovP0+Td5mMkOTmAcgB2hma0QvYxp+mipig+Cm83adcxaUKsb1Dc8qQg6k9TnvQi7+2ErbwQKToIbU8hnLeyAlvPVh6jE2CRdgttEbso1x+RtD8N6A51PlBJmwAEa3PukYuI9U24oWQlmEsNRVltMUgE12gtTqaRx7A==
X-Forefront-Antispam-Report: CIP:164.130.1.60; CTRY:IT; LANG:en; SCL:1; SRV:;
 IPV:CAL; SFV:NSPM; H:smtpO365.st.com; PTR:InfoDomainNonexistent; CAT:NONE;
 SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(22082099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: EQNA9LxubPVXlEicspNGHtL1Cq/j+WHK1wEYBbNFRF2LnEu3CTjbktToIs95yXkppNLzcVvsAnZLWK8jmxpXN3VtcrF7UjoD/fOB7UT/jV1o+SfMExSFtUm9USSyVv3Bu4iizdVb05hLxSMKw3GV7nlgw38aGcAzfg9NQL0QgsHS5ZpUuy67hasxNuse4nZ2p+7SQJfh/g4zjS3ryfxj9QRp0cxBNkuxUT+pTriKhb32UIBhIkUZmvcryIx7HbM55/PKXTwox5lUq41PX4D096JzUs0XA1aHqMs1rTOe60f6CXWXhNU2BC/dk0BqNfCLLpyUTHYnkwGJvdqJ5kmnG/U96fnp5yl6bK3W//go1HTpckRugR8puMfPup9jv4XwqzOziQKhWGkNyUH7EQMWQ+KCUligbZNJFUTcw8CIXSCY23kezr1I0nK+vWvPy/r+
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:54:07.3356 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fbbdb10-2b22-4d5c-4478-08df4f996c3e
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f; Ip=[164.130.1.60];
 Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource: MAD0EPF000008C4.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR10MB5746
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-11-09 at 11:45 +0100, Patrick DELAUNAY wrote:
> Hi,
>=20
> On 11/5/26 17:52, Antonio Borneo wrote:
> > IWDG2 is not used by U-Boot, but its node is enabled in the device
> > tree inherited from the upstream Linux kernel.
> >=20
> > Disable the node to prevent U-Boot from starting the watchdog when
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0CONFIG_WATCHDOG_AUTOSTA=
RT=3Dy
> > as in stm32mp15_basic_defconfig.
> >=20
> > Signed-off-by: Antonio Borneo <antonio.borneo@foss.st.com>
> > ---
> > =C2=A0 arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi | 4 ++++
> > =C2=A0 1 file changed, 4 insertions(+)
> >=20
> > diff --git a/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi b/arch/arm/dts/st=
m32mp157a-dk1-u-boot.dtsi
> > index 78ebc3d3ea3..4ed747db6be 100644
> > --- a/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi
> > +++ b/arch/arm/dts/stm32mp157a-dk1-u-boot.dtsi
> > @@ -88,6 +88,10 @@
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0};
> > =C2=A0 };
> > =C2=A0=20
> > +&iwdg2 {
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0status =3D "disabled";
> > +};
> > +
> > =C2=A0 &pmic {
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0bootph-all;
> > =C2=A0 };
>=20
>=20
> It is preferable to don't deactivated the nodes activated in Linux=20
> kernel device tree
>=20
> in u-boot specific device tree (Add-on device tree =3D <board>-u-boot.dts=
i)
>=20
> because you change the expected behavior if Linux kernel is started with=
=20
> U-Boot device tree.
>=20
>=20
> As you just wait avoid to automatic start IWDG2 in U-Boot, you can=20
> use=C2=A0=C2=A0"u-boot,noautostart;"
>=20
> and the expected behavior is handled in UCLASS function=C2=A0wdt_pre_prob=
e():
>=20
> - by default : autostart=3DIS_ENABLED(CONFIG_WATCHDOG_AUTOSTART);
>=20
> - UCLASS override=C2=A0autostart=3Dfalse if=C2=A0=C2=A0property "u-boot,n=
oautostart"=C2=A0is=20
> presen
>=20
>=20
> So I propose to change:
>=20
> +&iwdg2 {
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0u-boot,noautostart;
> +};
> +

Thanks for the review.
Agree on the comment for this and next patch.
I've sent a v2 for review.

Best Regards,
Antonio Borneo

