Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955C7606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 11:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kHCSEu+M;
	dkim=pass (2048-bit key, unprotected) header.d=sttls.nl header.i=@sttls.nl header.a=rsa-sha256 header.s=selector1 header.b=tFfkG7a8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 65B22605EF;
	Mon, 30 Nov 2026 11:44:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ga_ih69cFGFw; Mon, 30 Nov 2026 11:44:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F32CC60603
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796039079;
	b=Tkv1evhRKAZdMqKSsys8con/62teIlL0Q1h7IjmBimmQmoZrE7Ls5PUieOtLgDemaE6q
	 c4Q7m/FRMvxj3iK3ngeZcxyVYyRa8imguU7ZqEVBsGAVsbV5IXJjU0vb9zyA1+29wotJZ
	 MwrENs3saBvkZ7wPi8DK0t2o+vEYYNE+F0mZdK0FtkBen5TWJb+KjG5Z4DL3N5mSimEpd
	 7LDBiC5VVprIWHslngKtRse96pAyDpRc3S7jqVlRuUTjutytqKsl5ieAzHvXrd3v7tmwY
	 Yr4jXZZIZ1wQQc2RFlieadjdN6duwREic2ChQ70CotuEF1Sj8ylcTjlNC2Ixe8fszsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039079;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:X-MS-Exchange-Authentication-Results:
	 Received-SPF:Received:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 Authentication-Results-Original:x-ms-traffictypediagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-CodeTwo-MessageID:
	 X-CodeTwoProcessed:X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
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
	bh=LY+R2eTtUDrnzPZ6VT39ipZ5s3QT+ax08puX7qLK4Kw=;
	b=WCJ2fFtl8eH8myRjsud0mtJ5USB9dofBuYFKc+f7g+14RP9lfv1TlsnDs/sVz1eLhFzR
	 5FDREHxDjzGPHSi+CQiAucbTKe8ReJ9TnEaoFgLNAt7zdu5xQFGzrIIyRi9cBQUTcwFS+
	 p+aDzl8dH/1o5PPBfxD4IZCew9iEL8vFxjQUifqdDODjupNg/3UOwJS397T+/mnfXR08z
	 RVViUM9sEYkS0G5cTfx/fnFtcr4TpPyEdjNSuBWWyFDn5xJjGkgfTYESGquPQF+ORhE/w
	 0iARfX7uwB5IYLsLY32EQIQb7aDjlTJQTzVynMPFlay5WhFB+0uYpDr8agZzDWk6oOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=sttls.nl;
	dkim=pass header.d=sttls.nl header.i=@sttls.nl header.a=rsa-sha256 header.s=selector1 header.b=tFfkG7a8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796039079;
	bh=LY+R2eTtUDrnzPZ6VT39ipZ5s3QT+ax08puX7qLK4Kw=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kHCSEu+MCA2myI3EKfmUDaBhqpRVr+19uwGfe0oLA+LAztJYQmd143y0Sg7bULsiW
	 d1kRtJ5VW45R0Ll/LAnbkQNdkFepAgoSHFXjPnHkv0Gaal2hBCU+5CvNaWtiRxUFML
	 vsTBwPaT7qyVIoLU7Jtc5k2kl0BBHJQK+QCtczvM1xNiLAZVKPeuvQ+ZtDEwy3rPgd
	 xbioY+RPz6oVQ4xGEnzuCdwQ+qKiVoJu/N/uuuA/v9SqnMzEWcULn+27LpljqKuntA
	 Mw/S1IwZ43t3aOXfS1IpFinNNHAI1I1b7F1Mh9fXmiYwChfSXPmV6KeipIh85wSMuU
	 3fA0utrY3eY3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F32CC60603;
	Mon, 30 Nov 2026 11:44:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 93C3226D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:44:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7911A60603
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:44:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UobwpJvLhN-Y for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 11:44:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 834B8605EF
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a01:111:f403:c20a::7"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:111:f403:c20a::7;
 helo=pa4pr04cu001.outbound.protection.outlook.com;
 envelope-from=maarten.brock@sttls.nl; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=sttls.nl
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sttls.nl header.i=@sttls.nl header.a=rsa-sha256
 header.s=selector1 header.b=tFfkG7a8
Received: from PA4PR04CU001.outbound.protection.outlook.com
 (mail-francecentralazlp170130007.outbound.protection.outlook.com
 [IPv6:2a01:111:f403:c20a::7])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 834B8605EF
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 11:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sttls.nl; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LY+R2eTtUDrnzPZ6VT39ipZ5s3QT+ax08puX7qLK4Kw=;
 b=tFfkG7a8aDyp8dnFlmXY3TzGv2QCeXMXG553FCkEpIPd9ln84e7HaHYWE3S76IK/FVxYbjqRh9teCv7PIyR5APKkqlm3+3W+1i1kP7EU+4F6vqlYAmjGP+k/2YKDm/Pu0ysLGXWaC3hSX5to6stSez616OrMvoz6CzlTySSfBqp7EzP3xP4o9kWtyRlPThhZOEQEUIS34VnmjomZ/23UJthWGdXtF9UoZ4hPOQaTevcUWCg4iqB7xLcL8u1q4GTi/vAsw2K90PSLduTy7CLeLmMHsAnDR/b7EowUg9yUiq9JqauE/6jyoohbbDQtVX/gCTW2TcoasDqFU2xsvza9Bg==
Received: from AM9P250CA0018.EURP250.PROD.OUTLOOK.COM (2603:10a6:20b:21c::23)
 by PR3PR05MB7051.eurprd05.prod.outlook.com (2603:10a6:102:66::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 11:44:29 +0000
Received: from DB3PEPF0000885A.eurprd02.prod.outlook.com
 (2603:10a6:20b:21c:cafe::98) by AM9P250CA0018.outlook.office365.com
 (2603:10a6:20b:21c::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 11:44:29 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 20.93.157.195) smtp.mailfrom=sttls.nl; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=sttls.nl;
Received-SPF: Pass (protection.outlook.com: domain of sttls.nl designates
 20.93.157.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=20.93.157.195; helo=westeu11-emailsignatures-cloud.codetwo.com;
 pr=C
Received: from westeu11-emailsignatures-cloud.codetwo.com (20.93.157.195) by
 DB3PEPF0000885A.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 11:44:28 +0000
Received: from AM0PR07CU002.outbound.protection.outlook.com (40.93.65.66) by
 westeu11-emailsignatures-cloud.codetwo.com with CodeTwo SMTP Server (TLS12)
 via SMTP; Mon, 30 Nov 2026 11:44:28 +0000
Received: from BR0PR05MB049132.eurprd05.prod.outlook.com
 (2603:10a6:2c8:48::23) by DBAPR05MB7431.eurprd05.prod.outlook.com
 (2603:10a6:10:1b0::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 11:44:25 +0000
Received: from BR0PR05MB049132.eurprd05.prod.outlook.com
 ([fe80::9b49:1b04:b999:aba0]) by BR0PR05MB049132.eurprd05.prod.outlook.com
 ([fe80::9b49:1b04:b999:aba0%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 11:44:25 +0000
From: Maarten Brock <Maarten.Brock@sttls.nl>
To: Sune Brian <briansune@gmail.com>, Michal Simek <michal.simek@amd.com>
CC: Tom Rini <trini@konsulko.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, "u-boot@lists.u-boot-project.org"
 <u-boot@lists.u-boot-project.org>
Subject: RE: [PATCH v2] arm: zynq: Add missing handoff script to XSA flow
Thread-Topic: [PATCH v2] arm: zynq: Add missing handoff script to XSA flow
Thread-Index: AQHdcm1+TSNkalsR3k+TkcIVAfC6XrdGXbaAgAA0kICAAAaI4A==
Date: Mon, 30 Nov 2026 11:44:25 +0000
Message-ID: <BR0PR05MB04913253E4BFD86AC00E25D6A3834E2@BR0PR05MB049132.eurprd05.prod.outlook.com>
References: <20261112061704.357241-1-briansune@gmail.com>
 <1c755e18-e79b-45f5-9eab-3f0a2d77aba8@amd.com>
 <CAN7C2SD1-32KmrHouwF-aSspvgomCnynB4hnuUHsVZx_VT+_Pw@mail.gmail.com>
In-Reply-To: <CAN7C2SD1-32KmrHouwF-aSspvgomCnynB4hnuUHsVZx_VT+_Pw@mail.gmail.com>
Accept-Language: en-US, nl-NL
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=sttls.nl;
x-ms-traffictypediagnostic: BR0PR05MB049132:EE_|DBAPR05MB7431:EE_|DB3PEPF0000885A:EE_|PR3PR05MB7051:EE_
X-MS-Office365-Filtering-Correlation-Id: 861aa556-599a-46d5-dc94-08df4ed74abf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261021135927099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info-Original: a9zhZ+ccD73VFmiJwvY6bx6epOp1DU+uLHNxSAOJ2RbsvPOudQgf3tvRkBl+3GhHTrqk3cT7DIJ1e9M854jad3q0HxKSMf/4tSb/Dljir3QfJziAlwmcT8AfBHrR1Tv2j+uQp/28GhctwBwj7+0v7IrOqfAo83Vh8/J77hDPvxGmtmGlvJKgKwd7hDzqaLGFBbnUmP4h5bD2BKxRtICFXDqpvDi/jux9TrfX6n/qeLdOWPnjivjOKnPxH+Pp+kScgxsjnhl1Tl2yHNRI2dFNIA0SnbedjvMGWuq92zBM9nNvcDP6TGgepS8fFQgvFFHxbcOrUZRRifJNbRZgJU3cxc2wZU4xceuK/cBr/YbmhS+BBaLpl0yDWfGQOi4N9H7fLUUEyu3V0BbWNHBvFEBfF/lObo71P9Bq7/KL9WfSEZqFoWgwWqHe2oIya+v/FDSrSJPEbz/2qaGh2wGw2cit9egPxBGm1GI0ea0vWOqil6mqdmoC9nxBXcynn4/VCXeZiXLsySCDx+1Vr0odzYdw//jH2bBnIQ5Ogki4CKUg1U3WtG7Lvizy+QD2Z6ccGoTHxQiglNWsFM122SwKDIi9fQaPzSkag5gPyFRjpo/e182xc8F8orxTtxjjM5GC8Hq/tlzA1mP2J0O7c1D2F2+cVauUuBPZeBHLwFmquCveKcI=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255; CTRY:; LANG:en;
 SCL:1; SRV:; IPV:NLI; SFV:NSPM; H:BR0PR05MB049132.eurprd05.prod.outlook.com;
 PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261021135927099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1102; 
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gAWCAKhTTe+/xcB43uHcUJJUC7VAMVPCgWHwYUrSA/mC8cgiEM/Us4nsns3pC13kNu6YqouO8wDFUkIC6L9CzkHUtOWDLoenhNSpPVTPG4LSYAkzF4kEN7z24+zH8/+fBWPuTAmHJncHaz1rE/bwbJVp49WvGijCERY4jkHAhRwiFotZ+UBavhVoGAmdDqSkynuDxgqZN/7RoajJ5x0GOcsQm/B6LVK8L+PAhcYa5EIzpiBKtfMz0EUzCwEjBSTx3j4LhTZv+eJ38yGRo2O6HA1BL9iTbp9kApkagG8vyNsA1elMKySZwDpQhBRV4JlTw39HeE3BPLzmlU7v50NaZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR05MB7431
X-CodeTwo-MessageID: 2877d2b5-09d2-4e77-9437-1ec1b716d2a8.20261130114428@westeu11-emailsignatures-cloud.codetwo.com
X-CodeTwoProcessed: true
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 9ef30858-8a00-4fdc-8264-08df4ed748ea
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|1800799024|35042699022|376014|14060799003|36860700016|4143699003|6133799003|22082099003|18002099003|13003099007|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261021135927099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: f6FO+A0zAz85KWi1z5qHvLlBdqqC0yIAefaDR0SAY1EKmTEMgnPuU3FO/nAYo4S3gWGAtzYtzOG5gWFvz9Yv9OJynz313X13FJXl40xyLxOLf6KHPcpQje5KZu/1+wiXItIJxea6lX0y8BZeQbJB/Ul+qeMkBDFGo8xFIUnc5H26mKRBwExHCCT1mg7oubJU1bzfE/EKwXKiYrLc9XGnpAm/h+4D7Fb6yzIgtPMtBhDZo3mr5pG5cwVwDgdrcpvpz66nSJkihoe021wB8tE9NEZwbqQBrCLYaMQNGGpbagY6TVd51kNhon8YhuQ6s5TAk8jMX4ztNiMbIPuGCxJNZrne+TUF4g/b6YVUXCHkx9rxUSy4n4WHSq+n6ETzO4JC1agPctHuCZy5oi5hv4dmFSQc1nccgkguD41eHhi5Hn7Se19GIfKxk392O2c8TeZtI2SlM3i+Fo46SUC26tuL0/sk0TUG+ML04AmUVonfKAWodUdK+se8lFiBvDgWrv9ntBE59Cl3kpp+eObzkOPKZCEuKJD0X4VM8GDqHNzukqiDpTqV5M0ryMTxqWr8bVNphEDzyI/2Ry40flnowVIZw+yTqDXTSe/yQ2Sbvl2Nk6JOKT9t+vmeCIlY+apa+epKRTovv1X4fC5+p1BHUlNTGienuEcbWt602lymX05WXhI=
X-Forefront-Antispam-Report: CIP:20.93.157.195; CTRY:NL; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:westeu11-emailsignatures-cloud.codetwo.com;
 PTR:westeu11-emailsignatures-cloud.codetwo.com; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(1800799024)(35042699022)(376014)(14060799003)(36860700016)(4143699003)(6133799003)(22082099003)(18002099003)(13003099007)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021135927099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1102; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: +9fjpag/1EsQP5loLwOrRhmm8RIfAjirksJc/mpKWD5e5Gi/jYnvcByRHIZh6Jcsm3mW2ANZmo55BH/Weltfkd8/mfh4wK2wP0YTvxDNsvRAe6Vn+ptphYK4Xa1RtvY7Q1D5xrIhfNKwL2yvjEERkVxLCPmyIqq41rk7awzFP2rn6eMssFlp66qVW7WZIxDrsv5KcWDZQixlqGayj8fJklbx8Mkz7BClej9QWjCBJ2ydOE5bTEH6dx9fUTtRHukbGxgbbRUMGgF8ncJi2u2xxM4mAq90xYKF1UuJFgh7EPBAG6WuhWsZxJipuKOhGELkYVX3ChlnNW5xWxswXYVnSTynFIlCk+YugBUUVShkzjNYHq0ZLxt4pjO1XkA/voioiSD+Hj4hyTKlVlknOwZJviFV5TpmKIEe94i6FjsjQFMPgUKc9ywd3kBtPYzb2KPa
X-OriginatorOrg: sttls.nl
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:44:28.7724 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 861aa556-599a-46d5-dc94-08df4ed74abf
X-MS-Exchange-CrossTenant-Id: 86583a9a-af49-4f90-b51f-a573c9641d6a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=86583a9a-af49-4f90-b51f-a573c9641d6a; Ip=[20.93.157.195];
 Helo=[westeu11-emailsignatures-cloud.codetwo.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR05MB7051
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8gU3VuZSwNCg0KSSBmdWxseSBhZ3JlZSB3aXRoIHlvdS4NCg0KPiAtLS0tLU9yaWdpbmFs
IE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBTdW5lIEJyaWFuIDxicmlhbnN1bmVAZ21haWwuY29tPg0K
PiBTZW50OiBNb25kYXkgMzAgTm92ZW1iZXIgMjAyNiAxMjoxMg0KPiBUbzogTWljaGFsIFNpbWVr
IDxtaWNoYWwuc2ltZWtAYW1kLmNvbT4NCj4gQ2M6IFRvbSBSaW5pIDx0cmluaUBrb25zdWxrby5j
b20+OyBJbGlhcyBBcGFsb2RpbWFzIDxpbGlhcy5hcGFsb2RpbWFzQGxpbmFyby5vcmc+OyB1LWJv
b3RAbGlzdHMudS1ib290LXByb2plY3Qub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjJdIGFy
bTogenlucTogQWRkIG1pc3NpbmcgaGFuZG9mZiBzY3JpcHQgdG8gWFNBIGZsb3cNCj4gDQo+IE9u
IE1vbiwgTm92IDMwLCAyMDI2IGF0IDQ6MDPigK9QTSBNaWNoYWwgU2ltZWsgPG1pY2hhbC5zaW1l
a0BhbWQuY29tPiB3cm90ZToNCj4gPg0KPiA+DQo+ID4NCj4gPiBPbiAxMS8xMi8yNiAwNzoxNywg
QnJpYW4gU3VuZSB3cm90ZToNCj4gPiA+IEFkZHMgWFNBIGhhbmRvZmYgZm9yIFpZTlEgY29yZSBt
b2RpZmljYXRpb25zLg0KPiA+ID4NCj4gPiA+IFVzZXIgbm93IGNhbiBwbGFjZSBYU0EgZmlsZSBu
ZXh0IHRvIHRoZSBib2FyZCBmb2xkZXIgd2hlcmUgYXV0bw0KPiA+ID4gZ2VuZXJhdGVkIGZyb20g
Vml2YWRvIGJ1aWxkIGZsb3cuDQo+ID4gPg0KPiA+ID4gU2lnbmVkLW9mZi1ieTogQnJpYW4gU3Vu
ZSA8YnJpYW5zdW5lQGdtYWlsLmNvbT4NCj4gPiA+DQo+ID4gPiBDaGFuZ2VzIGZvciB2MjoNCj4g
PiA+IC0gQWRkIEhBTkRPRkZfRVhFQyBnYXRlIHNjcmlwdCBydW4gb3Igbm90DQo+ID4gPiAtLS0N
Cj4gPiA+ICAgYXJjaC9hcm0vbWFjaC16eW5xL2NvbmZpZy5tayB8IDEwOCArKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKw0KPiA+ID4gICAxIGZpbGUgY2hhbmdlZCwgMTA4IGluc2Vy
dGlvbnMoKykNCj4gPiA+ICAgY3JlYXRlIG1vZGUgMTAwNjQ0IGFyY2gvYXJtL21hY2gtenlucS9j
b25maWcubWsNCj4gPiA+DQo+ID4gPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm0vbWFjaC16eW5xL2Nv
bmZpZy5tayBiL2FyY2gvYXJtL21hY2gtenlucS9jb25maWcubWsNCj4gPiA+IG5ldyBmaWxlIG1v
ZGUgMTAwNjQ0DQo+ID4gPiBpbmRleCAwMDAwMDAwMDAwMC4uMTI2MzY5YjM3OTINCj4gPiA+IC0t
LSAvZGV2L251bGwNCj4gPiA+ICsrKyBiL2FyY2gvYXJtL21hY2gtenlucS9jb25maWcubWsNCj4g
PiA+IEBAIC0wLDAgKzEsMTA4IEBADQo+ID4gPiArIyBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjog
R1BMLTIuMCsNCj4gPiA+ICsjDQo+ID4gPiArIyBCcmlhbiBTdW5lIDxicmlhbnN1bmVAZ21haWwu
Y29tPg0KPiA+ID4gKyMNCj4gPiA+ICsjIEhBTkRPRkZfRVhFQw0KPiA+ID4gKyMgLS0tLS0tLS0t
LS0tDQo+ID4gPiArIyBVbnNldCAgICAgIC0gc2tpcCBoYW5kb2ZmIFhTQSBwcmVwYXJhdGlvbi4N
Cj4gPiA+ICsjIFNldCAgICAgICAgLSBIQU5ET0ZGX0VYRUM9ICwgc2tpcCBoYW5kb2ZmIHVwZGF0
ZSBvcGVyYXRpb24uDQo+ID4gPiArIyAgICAgIEhBTkRPRkZfRVhFQz0wLCBza2lwIGhhbmRvZmYg
dXBkYXRlIG9wZXJhdGlvbi4NCj4gPiA+ICsjICAgICAgSEFORE9GRl9FWEVDPTEsIGRvIGhhbmRv
ZmYgdXBkYXRlIG9wZXJhdGlvbi4NCj4gPiA+ICsjDQo+ID4gPiArIyBIQU5ET0ZGX1BBVEgNCj4g
PiA+ICsjIC0tLS0tLS0tLS0tLQ0KPiA+ID4gKyMgVW5zZXQgLSBCb2FyZCBwYXRoIHdoZXJlICMj
Iy54c2EgbG9jYXRlcyBhbmQgInBzN19pbml0X2dwbC5jIiBzaG91bGQgYmUgcGxhY2VkLg0KPiA+
ID4gKyMgU2V0ICAgLSBDdXN0b20gcGF0aCBwb2ludHMgdG8gIiMjIy54c2EiIGZpbGUuDQo+ID4g
PiArIw0KPiA+ID4gKyMgSEFORE9GRl9LRUVQDQo+ID4gPiArIyAtLS0tLS0tLS0tLS0NCj4gPiA+
ICsjIFVuc2V0ICAgICAgLSBDbGVhbiBwczdfaW5pdF9ncGwgZmlsZXMuDQo+ID4gPiArIyBTZXQg
ICAgICAgIC0gSEFORE9GRl9LRUVQPSAsIENsZWFuIHBzN19pbml0X2dwbCBmaWxlcy4NCj4gPiA+
ICsjICAgICAgSEFORE9GRl9LRUVQPTAsIENsZWFuIHBzN19pbml0X2dwbCBmaWxlcy4NCj4gPiA+
ICsjICAgICAgSEFORE9GRl9LRUVQPTEsIEJhY2t1cCBoZWFkZXIgZmlsZXMgYW5kIHJlbmFtZSB0
byAicHM3X2luaXRfZ3BsLmMuaGFuZG9mZl9iYWNrdXAuPHRpbWVzdGFtcD4iLg0KPiA+ID4gKyMN
Cj4gPiA+ICsjIFZlcnNpb24gTG9nDQo+ID4gPiArIyAtLS0tLS0tLS0tLQ0KPiA+ID4gKyMgRGF0
ZSAtIDIwMjYvMTENCj4gPiA+ICsjIDEuMC4wIC0gSW5pdGlhbCBSZWxlYXNlIFhTQSBoYW5kb2Zm
IGZvciBjdXN0b20gYm9hcmRzIGFuZCBleGlzdGluZyBib2FyZHMNCj4gPiA+ICsjIDEuMC4xIC0g
QWRkIEhBTkRPRkZfRVhFQyB0byBnYXRlOiBpbW1lZGlhdGVseSBlc2NhcGUgb24gSEFORE9GRl9F
WEVDID0vPSAxDQo+ID4gPiArIw0KPiA+ID4gKw0KPiA+ID4gK2lmZXEgKCQoQ09ORklHX0FSQ0hf
WllOUSkseSkNCj4gPiA+ICtpZmVxICgkKEhBTkRPRkZfRVhFQyksMSkNCj4gPiA+ICthcmNocHJl
cGFyZTogenlucV9oYW5kb2ZmX3ByZXBhcmUNCj4gPiA+ICtlbmRpZg0KPiA+ID4gK2VuZGlmDQo+
ID4gPiArDQo+ID4gPiArZGVmaW5lIENPTU1FTlRfQ19GVU5DDQo+ID4gPiArICAgICBGSUxFX1BB
VEg9IiQoMikiOyBcDQo+ID4gPiArICAgICBURVhUX01BVENIPSQkKHByaW50ZiAnJXMnICIkKDEp
IiB8IHNlZCAncy8oL1xcKC9nJyk7IFwNCj4gPiA+ICsgICAgIENfRlVOQ19IRUFEPSQkKGF3ayAi
LyQkVEVYVF9NQVRDSC8ge3twcmludCBOUjsgZXhpdH19IiAiJCRGSUxFX1BBVEgiKTsgXA0KPiA+
ID4gKyAgICAgaWYgWyAtbiAiJCRDX0ZVTkNfSEVBRCIgXTsgdGhlbiBcDQo+ID4gPiArICAgICAg
ICAgICAgIENfRlVOQ19IRUFEPSQkKChDX0ZVTkNfSEVBRCAtIDEpKTsgXA0KPiA+ID4gKyAgICAg
ICAgICAgICBDX0ZVTkNfVEFJTD0kJChhd2sgLXYgc3RhcnQ9IiQkQ19GVU5DX0hFQUQiICcvXlx9
LyB7aWYgKE5SID4gc3RhcnQpIHtwcmludCBOUjsgZXhpdH19JyAiJCRGSUxFX1BBVEgiKTsgXA0K
PiA+ID4gKyAgICAgZmk7IFwNCj4gPiA+ICsgICAgIGlmIFsgLW4gIiQkQ19GVU5DX0hFQUQiIF0g
JiYgWyAtbiAiJCRDX0ZVTkNfVEFJTCIgXTsgdGhlbiBcDQo+ID4gPiArICAgICAgICAgICAgIHNl
ZCAtaSAiJCRDX0ZVTkNfSEVBRCwkJENfRlVOQ19UQUlMIHMvXi9cL1wvLyIgIiQkRklMRV9QQVRI
IjsgXA0KPiA+ID4gKyAgICAgICAgICAgICBlY2hvICJbSU5GT10gQ29tbWVudGVkIG91dCBsaW5l
cyAkJENfRlVOQ19IRUFEIGFuZCAkJENfRlVOQ19UQUlMLiI7IFwNCj4gPiA+ICsgICAgIGZpDQo+
ID4gPiArZW5kZWYNCj4gPiA+ICsNCj4gPiA+ICt6eW5xX2hhbmRvZmZfcHJlcGFyZToNCj4gPiA+
ICsgICAgIEBzZXQgLS0gJCQoYXdrIC1GJyInICcgXA0KPiA+ID4gKyAgICAgICAgICAgICAvXkNP
TkZJR19TWVNfVkVORE9SPS8ge3Y9JCQyfSBcDQo+ID4gPiArICAgICAgICAgICAgIC9eQ09ORklH
X0RFRkFVTFRfREVWSUNFX1RSRUU9LyB7Yj0kJDJ9IFwNCj4gPiA+ICsgICAgICAgICAgICAgRU5E
IHtwcmludCB2LCBifScgLmNvbmZpZyk7IFwNCj4gPiA+ICsgICAgICAgICAgICAgVkVORE9SPSQk
MTsgXA0KPiA+ID4gKyAgICAgICAgICAgICBCT0FSRD0kJDI7IFwNCj4gPiA+ICsgICAgICAgICAg
ICAgaWYgWyAteiAiJCRWRU5ET1IiIF0gfHwgWyAteiAiJCRCT0FSRCIgXTsgdGhlbiBcDQo+ID4g
PiArICAgICAgICAgICAgICAgICAgICAgZXhpdCAwOyBcDQo+ID4gPiArICAgICAgICAgICAgIGZp
OyBcDQo+ID4gPiArICAgICAgICAgICAgIEJPQVJEX0RJUj0kKHNyY3RyZWUpL2JvYXJkLyQkVkVO
RE9SL3p5bnEvJCRCT0FSRDsgXA0KPiA+ID4gKyAgICAgICAgICAgICBpZiBbICIkJEhBTkRPRkZf
UEFUSCIgXTsgdGhlbiBcDQo+ID4gPiArICAgICAgICAgICAgICAgICAgICAgZWNobyAiW0lORk9d
IFVzaW5nIG1hbnVhbGx5IHNwZWNpZmllZCBoYW5kb2ZmIGZvbGRlcjogJCRIQU5ET0ZGX1BBVEgi
OyBcDQo+ID4gPiArICAgICAgICAgICAgIGVsc2UgXA0KPiA+ID4gKyAgICAgICAgICAgICAgICAg
ICAgIEhBTkRPRkZfUEFUSD0kJEJPQVJEX0RJUjsgXA0KPiA+ID4gKyAgICAgICAgICAgICAgICAg
ICAgIGlmIFsgISAtZCAiJCRIQU5ET0ZGX1BBVEgiIF07IHRoZW4gXA0KPiA+ID4gKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgZXhpdCAwOyBcDQo+ID4gPiArICAgICAgICAgICAgICAgICAg
ICAgZmk7IFwNCj4gPiA+ICsgICAgICAgICAgICAgICAgICAgICBlY2hvICJbSU5GT10gVHJ5IGF1
dG8tZGV0ZWN0ZWQgaGFuZG9mZiBYU0E6ICQkSEFORE9GRl9QQVRIIjsgXA0KPiA+ID4gKyAgICAg
ICAgICAgICBmaTsgXA0KPiA+ID4gKyAgICAgICAgICAgICBURU1QX0RJUj0kJChta3RlbXAgLWRw
ICIkJEJPQVJEX0RJUi8iKTsgXA0KPiA+ID4gKyAgICAgICAgICAgICB0cmFwICdybSAtcmYgIiQk
VEVNUF9ESVIiJyBFWElUOyBcDQo+ID4gPiArICAgICAgICAgICAgIFhTQV9GSUxFPSQkKGxzICQo
c3JjdHJlZSkvIiQkSEFORE9GRl9QQVRIIi8qLnhzYSAyPi9kZXYvbnVsbCB8IGhlYWQgLW4gMSk7
IFwNCj4gPiA+ICsgICAgICAgICAgICAgaWYgWyAteiAiJCRYU0FfRklMRSIgXTsgdGhlbiBcDQo+
ID4gPiArICAgICAgICAgICAgICAgICAgICAgZXhpdCAwOyBcDQo+ID4gPiArICAgICAgICAgICAg
IGZpOyBcDQo+ID4gPiArICAgICAgICAgICAgIGVjaG8gIltJTkZPXSBYU0E6ICQke1hTQV9GSUxF
IyMqL30iOyBcDQo+ID4gPiArICAgICAgICAgICAgIHVuemlwIC1xIC1vICIkJFhTQV9GSUxFIiBw
czdfaW5pdF9ncGwuYyAtZCAiJCRURU1QX0RJUi8iOyBcDQo+ID4gPiArICAgICAgICAgICAgIGlm
IFsgISAtZiAiJCRURU1QX0RJUi9wczdfaW5pdF9ncGwuYyIgXTsgdGhlbiBcDQo+ID4gPiArICAg
ICAgICAgICAgICAgICAgICAgZWNobyAiW1dBUk1dIFhTQSB1bnppcCB1bnN1Y2Nlc3NmdWwuIjsg
XA0KPiA+ID4gKyAgICAgICAgICAgICAgICAgICAgIGV4aXQgMDsgXA0KPiA+ID4gKyAgICAgICAg
ICAgICBmaTsgXA0KPiA+ID4gKyAgICAgICAgICAgICBpZiBbICIkJHtIQU5ET0ZGX0tFRVA6LTB9
IiAhPSAiMCIgXTsgdGhlbiBcDQo+ID4gPiArICAgICAgICAgICAgICAgICAgICAgZWNobyAiW0lO
Rk9dIFByZXNlcnZpbmcgb2xkIEdQTCBmaWxlcy4uLiI7IFwNCj4gPiA+ICsgICAgICAgICAgICAg
ICAgICAgICBUSU1FU1RBTVA9JCQoZGF0ZSArJVklbSVkXyVIJU0lUyk7IFwNCj4gPiA+ICsgICAg
ICAgICAgICAgICAgICAgICBmb3IgZiBpbiAiJCRCT0FSRF9ESVIiLyouYzsgZG8gXA0KPiA+ID4g
KyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgWyAtZSAiJCRmIiBdIHx8IGNvbnRpbnVlOyBc
DQo+ID4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICBlY2hvICJbSU5GT10gJCRmIC0+
ICQke2YlLmN9LmMuaGFuZG9mZl9iYWNrdXAuJCRUSU1FU1RBTVAiOyBcDQo+ID4gPiArICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBtdiAiJCRmIiAiJCR7ZiUuY30uYy5oYW5kb2ZmX2JhY2t1
cC4kJFRJTUVTVEFNUCI7IFwNCj4gPiA+ICsgICAgICAgICAgICAgICAgICAgICBkb25lOyBcDQo+
ID4gPiArICAgICAgICAgICAgIGVsc2UgXA0KPiA+ID4gKyAgICAgICAgICAgICAgICAgICAgIGVj
aG8gIltJTkZPXSBDbGVhbiBvbGQgR1BMIGZpbGVzLi4uIjsgXA0KPiA+ID4gKyAgICAgICAgICAg
ICAgICAgICAgIGlmIGxzICIkJEJPQVJEX0RJUiIvKi5jID4vZGV2L251bGwgMj4mMTsgdGhlbiBc
DQo+ID4gPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICBybSAiJCRCT0FSRF9ESVIiLyou
YzsgXA0KPiA+ID4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgZWNobyAiW0lORk9dIFJl
bW92ZWQgb2xkIEdQTCBmaWxlLi4uIjsgXA0KPiA+ID4gKyAgICAgICAgICAgICAgICAgICAgIGZp
OyBcDQo+ID4gPiArICAgICAgICAgICAgIGZpOyBcDQo+ID4gPiArICAgICAgICAgICAgIHNlZCAt
aSAnc3wjaW5jbHVkZSAicHM3X2luaXRfZ3BsLmgifCNpbmNsdWRlIDxhc20vYXJjaC9wczdfaW5p
dF9ncGwuaD58ZycgIiQkVEVNUF9ESVIvcHM3X2luaXRfZ3BsLmMiOyBcDQo+ID4gPiArICAgICAg
ICAgICAgIGVjaG8gIltJTkZPXSBNYXNraW5nIEdQTCB1bnVzZWQgZnVuY3Rpb25zLi4uIjsgXA0K
PiA+ID4gKyAgICAgICAgICAgICBGVU5DX05BTUU9InBzN19jb25maWcodW5zaWduZWQiOyBcDQo+
ID4gPiArICAgICAgICAgICAgICQoY2FsbCBDT01NRU5UX0NfRlVOQywkJEZVTkNfTkFNRSwkJFRF
TVBfRElSL3BzN19pbml0X2dwbC5jKTsgXA0KPiA+ID4gKyAgICAgICAgICAgICBzZWQgLWkgJ3Mv
XnBzN19kZWJ1ZygvcHM3X2RlYnVnKHZvaWQvZycgIiQkVEVNUF9ESVIvcHM3X2luaXRfZ3BsLmMi
OyBcDQo+ID4gPiArICAgICAgICAgICAgIHNlZCAtaSAncy9ecHM3X3Bvc3RfY29uZmlnKC9wczdf
cG9zdF9jb25maWcodm9pZC9nJyAiJCRURU1QX0RJUi9wczdfaW5pdF9ncGwuYyI7IFwNCj4gPiA+
ICsgICAgICAgICAgICAgc2VkIC1pICdzL15wczdfaW5pdCgvcHM3X2luaXQodm9pZC9nJyAiJCRU
RU1QX0RJUi9wczdfaW5pdF9ncGwuYyI7IFwNCj4gPiA+ICsgICAgICAgICAgICAgc2VkIC1pICIv
Rm9yIGRlbGF5IGNhbGN1bGF0aW9uIHVzaW5nIGdsb2JhbCB0aW1lci8sXCQkZCIgIiQkVEVNUF9E
SVIvcHM3X2luaXRfZ3BsLmMiOyBcDQo+ID4gPiArICAgICAgICAgICAgIHNlZCAtaSAiL2ludFxu
cHM3X2NvbmZpZy8sXCQkZCIgIiQkVEVNUF9ESVIvcHM3X2luaXRfZ3BsLmMiOyBcDQo+ID4gPiAr
ICAgICAgICAgICAgIG12ICIkJFRFTVBfRElSIi8qLmMgIiQkQk9BUkRfRElSIjsgXA0KPiA+ID4g
KyAgICAgICAgICAgICBlY2hvICJbSU5GT10gTW92ZWQgbmV3IEdQTCBmaWxlLiI7DQo+ID4NCj4g
Pg0KPiANCj4gPiBJIGFtIG5vdCBjb252aW5jZWQgdGhhdCB0aGlzIGlzIGdvb2Qgd29ya2Zsb3cg
d2hpY2ggc2hvdWxkIGJlIHdpcmVkIHZpYQ0KPiA+IGNvbmZpZy5tay4gWFNBIGlzIG5vdCBjaGFu
Z2luZyBhbmQgaXQgaXMgcHJldHR5IG11Y2ggcHJlcGFyYXRpb24gc3RlcC4gT2J2aW91c2x5DQo+
ID4gaWYgeW91IGRldmVsb3AgbmV3IGJvYXJkIGl0IGlzIGNoYW5naW5nIG1vcmUgYnV0IHRoZW4g
aXQgc2V0dGxlIGRvd24uDQo+IA0KPiBJIGhhdmUgYSBkaWZmZXJlbnQgZXhwZXJpZW5jZSBvciBt
YXliZSAobWF5YmUpIG1pc3VuZGVyc3RhbmRpbmcuDQo+IFhTQSBpcyBib3VuZCB0byB0aGUgUFMg
c2V0dXAgd2hlcmUgdGhlIEFYSSBtYXN0ZXIgc2xhdmUNCj4gaGlnaC1wZXJmb3JtYW5jZSBjb3Vs
ZCBiZSBjaGFuZ2VkIGFjY29yZGluZ2x5Lg0KPiBCYXNlZCBvbiBzdWNoIGV2ZW4gdGhlIHNhbWUg
Ym9hcmQgd2l0aCBkaWZmZXJlbnQgdXNlciBhbmQgYXBwbGljYXRpb24NCj4gd291bGQgdW5kZXJn
byBhIFBTIHJlY29uZmlndXJhdGlvbiBvbiBiaXRzIGFuZCBmbGFncy4NCj4gDQo+IEJhc2VkIG9u
IHN1Y2ggYSBiYWNrZ3JvdW5kIEJvYXJkIFggd2lsbCBuZXZlciB1c2UgdGhlIHNhbWUgWFNBIGZy
b20NCj4gZmlyc3QgcGxhY2UgZXZlbiBpZiBpdCBmaW5pc2hlcyBkZXZlbG9wbWVudCBvbiBwYXJ0
eSBBLg0KPiBUaGVuIHBhcnR5IEIsIEMsIEQsIEUgZXRjIGhhdmUgaXRzIG93biBkZXNpZ24gYnV0
IHRoZSBzYW1lIG1vZGVsIGRldiBib2FyZCBldGMuDQo+IFJlbWVtYmVyIHRoaXMgaXMgc29jZnBn
YSBub3Qgc29jIG9ubHkgc28gdGhlIGZwZ2EgaXMgd2hhdCB3aWxsIGNoYW5nZQ0KPiBhbmQgb2Yg
Y291cnNlIGFyZ3VlIG1heSBzYXkgdGhhdCBsZWF2aW5nIEFYSSBjaGFubmVsIG9uIGlzIG5vdA0K
PiBoYXJtZnVsLg0KPiBIb3dldmVyLCBhIGNsZWFuIGFuZCBwcm9wZXIgc3lzdGVtIHNob3VsZCBh
bHdheXMgc2V0IHVwIHRoZSByZXF1aXJlZA0KPiByZXNvdXJjZXMgYW5kIHR1cm4gb2ZmIHRob3Nl
IHdoaWNoIGFyZSBub3QgbmVlZGVkLg0KPiANCj4gU28gdGhpcyBzYWlkIGFncmVlIGFuZCBkaXNh
Z3JlZSBoYXBwZW5zLg0KPiANCj4gPg0KPiA+IEkgdGhpbmsgaXQgY2FuIGJlIG5pY2Ugc2NyaXB0
IHBsYWNlZCB0bw0KPiA+IGh0dHBzOi8vZ2l0LnUtYm9vdC1wcm9qZWN0Lm9yZy91LWJvb3QvdS1i
b290LWV4dHJhcy8NCj4gPiBhcyB5b3VyIHdvcmtmbG93IHBhdGNoIHdoaWNoIHlvdSB3YW50IHRv
IHNoYXJlIHdpdGggb3RoZXJzLg0KPiA+DQo+IA0KPiBJIHRoaW5rIHRvb2xzIGFyZSBnbG9iYWwg
c3BhY2UgYW5kIG5vdCBib2FyZCBzcGVjaWZpYyBhcmVhcyBmb3IgdS1ib290DQo+IGFuZCBhcyBt
ZW50aW9uZWQgdGhlIFhTQSBoYW5kb2ZmIGl0c2VsZiB3aWxsIGFsd2F5cyByZXF1aXJlIHRoZSBz
YW1lDQo+IGJvYXJkIGJ1dCBkaWZmZXJlbnQgZGVzaWducyBhbmQgdXNlcnMuDQo+IA0KPiA+IEkg
Y2FuJ3Qgc2VlIGFueSBpc3N1ZSBpZiB5b3Ugd2FudCB0byBwbGFjZSBwczcgY2xlYW51cCBzY3Jp
cHQgb25seSB0byB0b29scyBmb2xkZXIuDQo+ID4NCj4gPiBJIGFsc28gZG9uJ3QgaGF2ZSBhIHBy
b2JsZW0gaWYgeW91IHVwZGF0ZSBaeW5xIGRvY3VtZW50YXRpb24gdG8gZGVzY3JpYmUgdGhpcw0K
PiA+IHByZXBhcmF0aW9uIHN0ZXAgYmV0dGVyLg0KPiANCj4gUGxhY2luZyBpdCBpbiBhIHRvb2wg
YW5kIGNvbXBsZXRlbHkgcmVtb3ZpbmcgdGhlIGZsb3cgb2YgLm1rDQo+IGNvbXBsZXRlbHkgYnJl
YWtzIG15IG9yaWdpbmFsIGlkZWEgb24gaG93IHNvYy1mcGdhIHNob3VsZCBwcmVwYXJlIHRoZQ0K
PiB1LWJvb3QuDQo+IA0KPiBNZWFudGltZSBJIGZ1bGx5IHJlc3BlY3QgdGhlIGNvbW1lbnQgeW91
IG1hZGUgYnV0IEkgc3RpbGwgZGlzYWdyZWUNCj4gd2l0aCB0aGUgdG9vbCBwbGFjZW1lbnQgcG9p
bnQuDQo+IFdoaWNoIGl0IGlzIHNhZCB0byBzYXkNCj4gDQo+IFRoYW5rcywNCj4gQnJpYW4NCj4g
DQo+ID4NCj4gPiBUaGFua3MsDQo+ID4gTWljaGFsDQoNCkl0IGlzIG5vdCBvbmx5IHRoZSBQUyBj
b25maWd1cmF0aW9uIChBWEksIEVNSU8sIGV0Yy4pIGJ1dCBhbHNvIHdoYXQgSVAgYmxvY2tzIHlv
dSBwbGFjZSBpbg0KdGhlIEJsb2NrIERlc2lnbi4gRXh0cmEgVUFSVHMsIFNQSSwgRXRoZXJuZXQs
IGV0Yy4gYXJlIGRlc2NyaWJlZCBpbiB0aGUgWFNBIGFuZCByZXN1bHQgaW4gYSBkaWZmZXJlbnQN
CmRldmljZSB0cmVlLiBFdmVyeSBuZXcgcHJvamVjdCBiYXNlZCBvbiB0aGUgc2FtZSBib2FyZCBz
dGFydHMgd2l0aCBhIG5ldyBCbG9jayBEZXNpZ24uDQoNCktpbmQgcmVnYXJkcywNCk1hYXJ0ZW4N
Cg0K
