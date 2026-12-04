Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E153F606A33D
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 17:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yRByyQzr;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=dissw1KL;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=NDXe8L7c
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5101240EC6;
	Fri,  4 Dec 2026 17:56:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Myy4f5-BRaIV; Fri,  4 Dec 2026 17:56:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 16E8040E9F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796406996;
	b=mKUbOD6h/y4mycxvSrnDDxRXSdCCtZXpaSGsch3PKQBS4yUI9SJ8VxfEupqtKq1lno5/
	 8PeYCD/RbNcQ5sj5fqMy8/hk9Of+Co979hbKJRDy8t4CVGGaPXg7nXLvabpETIAMH+egO
	 C3ROPmW6JYUe1cPWfXCBBZDrwAek3JWzZFOxqK7iUCVhs9rvC+MXkWwQ/fslrq82tI0rm
	 wGCrHisYxK3f/iuFHXRrblH7db1j7nf7fUy5kG+KttseY5rWEH2WhJX9FfxMgW2TYVdec
	 3PhZBcdfdheQZeOaGtZx+luimJychvzrCXySWNAZaJQwL074AjImTsd29dA16i3PVmw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796406996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-ID:From:To:CC:Subject:X-Mailer:References:
	 In-Reply-To:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Mtm1W2ncQyoNj6EnQHkN3W7eXeoYfI78SIddFtMa3ek=;
	b=YEKHekg5VRT0Ovy42PgCBHqt8LIF0miC9zS8alXM/lGWoSb7+wb2B3eMZR/EmRzDXDpR
	 W/ADZlQZMIt/K+xvU/MVHd6oNU+TCfE7J1Y8PGDLHc3cRbv2nHUqhgJ3ufiwJIeDznD9v
	 KJ77xPDfkYHnIkU8Q/RzExu8R+OwxGpSYar6IXrTUUsIW4Fsd6O4Y16/2PeKlxc8OvR+i
	 ZJN8XNqhN63olVhrzmSefDRS7058XPnEjHU/7iZBIlkAgxT3N39tQg5Lrmf4r6n1ksmNT
	 9wliGCgL9RG6GyGWpa1wzbjT/6X8JBRgGKpFAask27+Ys7ejpJmUhRVnQ+pYQs0s9/Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796406996;
	bh=Mtm1W2ncQyoNj6EnQHkN3W7eXeoYfI78SIddFtMa3ek=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yRByyQzrexSlnq0sGa6oW8tkJOvOQpdxuU+Rnkr4fe90R+LUagbBjVlhTnUAasMpM
	 dvSfAjNYtyubOybs+Ocn5Z7wdyMU7BZUZzpE4o9zavX0l6Dd4LKLxd5TgvElhzOoqz
	 2h0HVvDaeGvoz/xtuaovZ28Rhub6hDmaFThjlkMeSOmf+fBZINF0jM0EHBNkCboVCZ
	 9W/RSJxb98kDZHkHoc4f2AJbo/KTwvtCAxDrvdwc7Vp0w80Az74Q4pPwgmDZjhK+ye
	 g/FvVWHzMcSxbKyPtFZEe4jehJMadHyLEPTDKWiePTQFUDfXT1PtMW3EZUBBGql7Kh
	 w4msimogFDnPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 16E8040E9F;
	Fri,  4 Dec 2026 17:56:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 11548BF4
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:56:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EB10782220
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:56:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YJnpcru_N-KR for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 17:56:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B367182205
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=rs@ti.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=dissw1KL; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=NDXe8L7c
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B367182205
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 17:56:30 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B4ERrVX4132426;
 Fri, 4 Dec 2026 11:56:25 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=Mtm1W2ncQyoNj6EnQHkN3W7eXeoYfI78SIddFtMa3
 ek=; b=dissw1KLxAXUtuXxjAytCPR7Ee2sp86RfFP+tWcXfisB4sS49OPpuoMIU
 icFNXDV2h3k/nzF3Z7NsRlPST9kRvfEPhy7CmMof9ctbBDSE+LE6elR9tjgv2E8p
 yY8//DfPwuGhL1Vv6thljZdG78dQxTVvA4UAjJN7RNvWfmj+fz4qwIOYxX4ri3oQ
 rkrc89Ud5GyZNQjiUunsPWVDiCt9/c0kvgo+W5OGlYGNhK+uF0HWR1g7eYaUoIp9
 JFHHxiiyWoknL0xUCX/sdZ94DbSKlx4QKDuyRfCx8mdruzlC/PchrJ1i0XmUqOxp
 9upxwlCTQxZ/oMs1JDbUuPZTW3dJw==
Received: from ph7pr06cu001.outbound.protection.outlook.com
 (mail-westus3azon11010060.outbound.protection.outlook.com [52.101.201.60])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jbqa13sh1-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 04 Dec 2026 11:56:24 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mtm1W2ncQyoNj6EnQHkN3W7eXeoYfI78SIddFtMa3ek=;
 b=NDXe8L7ciRyLVuGnIgoXl2KBTDPcrwxmhhyDhK8jLvRhEvrw4dYWgbXfxF8lhADStBpfJ04V+YSBV+SfP3CdQpBLRYWAFgnkhlt+N04PK4jv5zsMJaX9pIGwaNrCaore9qr37HUQm3F4efUs+Mjc1u5lzZlPxNLY25PcL6W5WDk=
Received: from MW4PR03CA0162.namprd03.prod.outlook.com (2603:10b6:303:8d::17)
 by MN6PR10MB7517.namprd10.prod.outlook.com (2603:10b6:208:47d::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 17:56:21 +0000
Received: from MW3PEPF00001659.namprd21.prod.outlook.com
 (2603:10b6:303:8d:cafe::91) by MW4PR03CA0162.outlook.office365.com
 (2603:10b6:303:8d::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 17:56:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 MW3PEPF00001659.mail.protection.outlook.com (10.167.249.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.2 via Frontend Transport; Fri, 4 Dec 2026 17:56:19 +0000
Received: from DFLE214.ent.ti.com (10.64.6.72) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 11:55:24 -0600
Received: from DFLE215.ent.ti.com (10.64.6.73) by DFLE214.ent.ti.com
 (10.64.6.72) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 4 Dec
 2026 11:55:24 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 4 Dec 2026 11:55:24 -0600
Received: from localhost (rs-desk.dhcp.ti.com [128.247.75.60])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B4HtOsA1982175;
 Fri, 4 Dec 2026 11:55:24 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="UTF-8"
Date: Fri, 4 Dec 2026 11:55:24 -0600
Message-ID: <DNC53W3MW48H.2IDO6QOPAEP8V@ti.com>
From: Randolph Sapp <rs@ti.com>
To: "Julien Panis (TI)" <jpanis@baylibre.com>,
 <u-boot@lists.u-boot-project.org>
CC: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>, Tom Rini
 <trini@konsulko.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 "Andrew F. Davis" <afd@ti.com>, Peng Fan <peng.fan@nxp.com>, Marek Vasut
 <marek.vasut+usb@mailbox.org>, Nikita Kiryanov <nikita@compulab.co.il>
Subject: Re: [PATCH v3 0/7] arm: dts: am43xx: Switch to OF_UPSTREAM
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261125-v2026-10-next-topic-am45-ofupstream-am4-of-upstream-v3-0-7f5c72c1116b@baylibre.com>
In-Reply-To: <20261125-v2026-10-next-topic-am45-ofupstream-am4-of-upstream-v3-0-7f5c72c1116b@baylibre.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PEPF00001659:EE_|MN6PR10MB7517:EE_
X-MS-Office365-Filtering-Correlation-Id: 63a7dd8b-0402-4d94-971f-08df522fe6d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|1800799024|376014|22082099003|261009223027099003|18002099003|3023799007|10067099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|56012099006|261022075727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: yob9MNsNjra4iJiZ+WRhayDjBwk4pejRsmLqGsd967E2cAwvfpvW8y5RP0fbX3pbRvj8uNBqnxsrxVJ5KuzUCDqOLqeCdlDSze/CRp4WLejF8xpXvQKCYpGUvkOVyNAijBW48yWmddhuGv4jdYAudKY0jHim/OFWmFwNA3C7WVM+yHDMPfyr88fjtl3w01OQIkRxWx3DE60DCj209LKwoQxZDPD8EsvsBUswmeg3MCoclT7V86dMNyc/GwvqLEIWVnxgS5y1BarTugxQxD/pZ0+Jj6ktLJ3DIqVqCb6CWopndEaDohuF2+sIXwNHemQF/uVM0GgsrPT5M4Vm2Q32R3YOAYQX/cPtiGmSiikLKyvaPv010mnqjymGxplTnvOo7GJ0edUbavagnWHh0lM2q0T2SYLyXYFKgcI9GBWuQzinn634gtdvJn4RZkH+6jPNxLK2Pcg8tS3FWON1kdmhMbAlDGnlZGOa0pbH2JKV2PVZNVbRp6H1lE9Wt28spP4gOduMnk6Ois4bU8/aIeMj7iAOtTzySbnvZuYcji9KLSTHuLf8GGTxoLvP78KcNB4ISRdc2pOY8E+DA30VP8/wXrcBG7InLajx9qQPdTgO91ifTjlhNU7777xZIRIkYJQAZlu5bg1N0wsfx3poE7x3hQ==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(1800799024)(376014)(22082099003)(261009223027099003)(18002099003)(3023799007)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(56012099006)(261022075727099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: vWsmobhTseeik1+kWnFcsGAaxL/ddIAN2fzFFc6Khy3XISki0J6bXCCozJ/u1laJ3K9hzYaP5lFT7frzoyGsRVZww2Rkt6PnFbbN4CZi8bP+NSAf6BHctsYEnokk90pQGiVErYrOH+hthjRMPzUr2lgzxTdO8asfXhARZP8xkFRMfFYaY4VWRqG5KTwm7uHw1l9DgZAE1WR/lvmdxQpKrPR/P9l4f2tEWK/Qt+2QIdXcmE6yTJGN887s9YgtKOU/YGRJv5uGsrHC/Kdav4cDIKMhOijDTj+nXwe7/h+gyz+NcXQrNIdkq9MGXtrwLsa/IiTHr5KttbKP5HF9ojfTfjJp+Py1nBgKsSSABqxHtv+MTN25idgWCRLkhfbGaAbDorFuwfwtXB5gMMdbB2J7Em5+Lg6ckmCADXGl3IVshKTyLbYQv6sRtKVEVB7olxfh
X-Exchange-RoutingPolicyChecked: dr3VNkZ/u4hURQqmqsSMtIPCIMM+kae5VpgDgCbtQj67vktpmTGt3Urx3t1UQJO6xEKqVQXvVZBGQ+Hz2arXt4qQZJP+rJ7r9jjq5fdO/IGBq57m66594eKLlT3Zg1P8vpOK9KxyOOXOWVVVB7doCFWFJs65zpr4qcCjOk1XFIgMN7oF7Hm1Ysuietr+GHXtTBsAANCO5hsHrz3GoihnLojgHFXuW3r0CgkdlKuaE0lvdRx0CahYmsWdp0Oh2LYb+hBV7DQXa/LMfxjtzFrjQpddAv1aHeMLT0lIYcFnTJ/FfxfXqYE7r7V9UTyv6AgrYipjR+OJt28zu3UyiaBRYQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 17:56:19.8083 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 63a7dd8b-0402-4d94-971f-08df522fe6d2
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: MW3PEPF00001659.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR10MB7517
X-Proofpoint-GUID: pods6V-1K3ZA1Sj8yJKzsDTbDvPC9pLB
X-Authority-Analysis: v=2.4 cv=NvxE4MdJ c=1 sm=1 tr=0 ts=6b12fec9 cx=c_pps
 a=I+0LS1SYtwz2bRPArqNViQ==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8 a=IpJZQVW2AAAA:8 a=bC-a23v3AAAA:8
 a=1VxDqnHFAAAA:8 a=k-42gJp3AAAA:8 a=KKAkSRfTAAAA:8 a=sozttTNsAAAA:8
 a=8AirrxEcAAAA:8 a=b3CbU_ItAAAA:8 a=F9SGCOGy-Dd5L9F6ligA:9 a=QEXdDO2ut3YA:10
 a=IawgGOuG5U0WyFbmm1f5:22 a=FO4_E8m0qiDe52t0p3_H:22 a=aZ5uHUMKh6B-zo3GvD48:22
 a=uCSXFHLys93vLW5PjgO_:22 a=cvBusfyB2V15izCimMoJ:22 a=ST-jHhOKWsTCqRlWije3:22
 a=Rv2g8BkzVjQTVhhssdqe:22
X-Proofpoint-ORIG-GUID: pods6V-1K3ZA1Sj8yJKzsDTbDvPC9pLB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MSBTYWx0ZWRfX+rH3SATUEejC
 fVICIApsGYxOH3pclrC9uJmE3o6ImywSbZh2IWomzgedwuW9nqh9D0Bdkbg7KpeIIBayDsRhjia
 9HfE4JcNw//vEOtxlfuBJmU+0QJIiRhCJYC01gjsqBL+o114UVnQRcVQOEzQsOlAjoybONBp9bQ
 7Xo0lo7oygvTNuD2lZ7S5uvDgnEQOuIJVv+2HyWhY/7M4ZgUAF7VffRhLc3eS1yXjNW0X2bIq3H
 dJJVLt1JxGZ1tdjpS4b3kos9UsyT0Ui+uVCWht2KRA5g8Ds1jSfAKQjq3Ko6dWoYhQPgFs1ypge
 YGdS/5UORe4lPbN4y6LhD4otsj2AnFfTqLd6lwRSFW0JoA/0udxHFrnYDHrINtYrMCc7RZ3DKDt
 VJWujzOsSLHNQl19COYqIXTPR+Lu+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MSBTYWx0ZWRfX5pxJwQshPEbu
 b++WQX9GOCkjWN0PeKTm4W33UfwGWbqDs0Ip+v6+IcdI0rmIgi4Hr9c/WMPpqsKNF85IoK9oYsa
 x8p83CrSaXHREnJZmNAkhMxTEfgt+58=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 suspectscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612040071
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed Nov 25, 2026 at 5:30 AM CST, Julien Panis (TI) wrote:
> Hi,
>
> this series does the final changes to switch on OF_UPSTREAM on am43xx.
> Mainly it adds some -u-boot.dtsi files to define tick-timer and other
> necessary pieces. It changes the defconfigs and removes the old
> devicetrees.
>
> This series does not have any dependencies that are not merged.
>
> It was tested on am437x industrial EVM with mmc. Help testing is
> appreciated.
>
> Best,
> Markus / Julien
>
> Signed-off-by: Markus Schneider-Pargmann (TI) <msp@baylibre.com>
> Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
> ---
> Changes in v3:
> - Disable mmc3 in GP and SK board u-boot overrides.
>   This change is folded into the switch commit.
> - Link to v2: https://lore.kernel.org/r/20261104-v2026-10-next-topic-am45=
-ofupstream-am4-of-upstream-v2-0-6091edbb51fa@baylibre.com
>
> Changes in v2:
> - Rebased, all dependencies were merged
> - Add patch to remove the generic devicetree because of a missing
>   upstream one. This broke the build in v1 as I had a temporary
>   workaround still in place uncommitted.
> - Add patch enabling PHANDLE_CHECK_SEQ
> - Add patch to use usb aliases
> - Add bootph-some-ram to device nodes to be able to read EEPROM early
> - Link to v1: https://patch.msgid.link/20260903-v2026-10-next-topic-am45-=
ofupstream-am4-of-upstream-v1-0-47e1c63d188c@baylibre.com
>
> To: u-boot@lists.u-boot-project.org
> Cc: Tom Rini <trini@konsulko.com>
> Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
> Cc: "Andrew F. Davis" <afd@ti.com>
> Cc: Peng Fan <peng.fan@nxp.com>
> Cc: "Markus Schneider-Pargmann (TI)" <msp@baylibre.com>
> Cc: Marek Vasut <marek.vasut+usb@mailbox.org>
> Cc: Nikita Kiryanov <nikita@compulab.co.il>
>
> ---
> Markus Schneider-Pargmann (TI) (7):
>       board: ti: am43xx: Remove am4372-generic devicetree
>       arm: dts: am43xx: Add missing board u-boot.dtsi files
>       arm: dts: am4372-u-boot.dtsi: Add tick-timer
>       configs: am43xx: Enable PHANDLE_CHECK_SEQ
>       board: ti: am43xx: Use aliases for USB controllers
>       configs: am43xx: Switch to upstream devicetree
>       arm: dts: am43xx: Remove local devicetrees for migrated boards
>
>  arch/arm/dts/Makefile                     |    5 -
>  arch/arm/dts/am4372-generic-u-boot.dtsi   |   16 -
>  arch/arm/dts/am4372-generic.dts           |   23 -
>  arch/arm/dts/am4372-u-boot.dtsi           |   72 ++-
>  arch/arm/dts/am4372.dtsi                  | 1006 -----------------------=
------
>  arch/arm/dts/am437x-cm-t43-u-boot.dtsi    |   21 +
>  arch/arm/dts/am437x-cm-t43.dts            |  420 ------------
>  arch/arm/dts/am437x-gp-evm-u-boot.dtsi    |   13 +-
>  arch/arm/dts/am437x-gp-evm.dts            |  798 -----------------------
>  arch/arm/dts/am437x-idk-evm.dts           |  420 ------------
>  arch/arm/dts/am437x-sk-evm-u-boot.dtsi    |    5 +
>  arch/arm/dts/am437x-sk-evm.dts            |  710 --------------------
>  arch/arm/dts/am43x-epos-evm-u-boot.dtsi   |   21 +
>  arch/arm/dts/am43x-epos-evm.dts           |  803 -----------------------
>  arch/arm/dts/am43xx-clocks.dtsi           |  754 ---------------------
>  board/ti/am43xx/board.c                   |   10 +-
>  configs/am43xx_evm_defconfig              |   23 +-
>  configs/am43xx_evm_qspiboot_defconfig     |   15 +-
>  configs/am43xx_evm_rtconly_defconfig      |   23 +-
>  configs/am43xx_evm_usbhost_boot_defconfig |   23 +-
>  configs/am43xx_hs_evm_defconfig           |   23 +-
>  configs/am43xx_hs_evm_qspi_defconfig      |   15 +-
>  configs/cm_t43_defconfig                  |   17 +-
>  23 files changed, 242 insertions(+), 4994 deletions(-)
> ---
> base-commit: 903c9578eeb36d72f087082da494c605ddaed3b2
> change-id: 20260827-v2026-10-next-topic-am45-ofupstream-am4-of-upstream-7=
bc51b74cace
>
> Best regards,

No regressions on the gp evm or sk devices.

Tested-by: Randolph Sapp <rs@ti.com>
