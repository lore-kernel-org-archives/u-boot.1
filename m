Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5774F606A334
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 12:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XfFR+iEN;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=X+8WC7LR;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lNiBvPcf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2990986508;
	Thu,  3 Dec 2026 12:06:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fz7cMhuVfxAa; Thu,  3 Dec 2026 12:06:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2C5F4864F7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796299612;
	b=OFR9Uo4hscPjzsqIU2k7GYtPnUL2Qacixut9eeTKnj4JXTF4Y8QNVQkXx1mXs0IORC29
	 pgHRQRfiWPBccGdlBgpZ3/rFUKc0TNDieCZPVhheD1MUFCO364+CKjizgEcCybYWCNa4j
	 xU+U3eEGcVyaXC8ez72FERnGdtkXrKWz1QR0qLQ0RK5bhN2G+bfTnc7laHZui6NNTTU8T
	 v4+YVHY0RZFZxKEbcCGPsmDAA48UKdtkX7aHu3NzbporkBGYoVpykHV3MLrm5FtUW4O1b
	 ygmJZd1xXfTwoCXLbZLlAl8VLO12oFKDBtxgstjwrmTQmoijzQWxc1EmJP5dWgB0UUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796299612;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 X-PGP-Fingerprint:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=T+ohdUazkVSpHr7HYfPXZ3/fR+OFuRhDjzajMNRW/J8=;
	b=e4nNmk86MFvbuAkQeVdrb2qYdtuX5EFJFGgqbY8I2aH0xXdtLyxtuYfOPJ/KMJI8+osp
	 9fNjeTaq9zo+6XO0vOLNWS+UScaXEPU/CHkmjyXwO3mJqV4PVm8W9h8Wkrq1Puc84ngmj
	 HvGdB+PM9W34+he5Sd7Eg0rPgUkdCNdgi9m4x54ZzRN11wfdEY5JfT5Bjatk9UnRFVqh0
	 EmA9Y5A3aFoMrr1DTn/XXGIaC3j7KH1PA0O2fA0dZN/nHVE6IPGLGdJAzdHz/aftkeZtB
	 FDK/4Jq52P3Cio2U916zpPONbmWRP2uOLZT+1Ufh8MiD2298mbK/RXEl8A1qsCn84+g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796299612;
	bh=T+ohdUazkVSpHr7HYfPXZ3/fR+OFuRhDjzajMNRW/J8=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XfFR+iENqinNAibhrAZGvBA9J3jdMiHCIrBRbmAR8xzqJYJzkPhRvIx83uYVYmmPe
	 zGeTSq1jEY3LetVAoWOiGN5xgASasj6O/b99HUfO4mmj3fjZB6fSgRnmnzpUEmL4mv
	 qfWDlYGnVS2ti/PSkHHNuxzHcJrKP9UhHO7semliEnf3xhzEdq/nGn+jvR2fFyNOOa
	 75Sgufwh4XMWGEzf4v7a7kbNEs31aGM8a6KcPM52EAUFx27j74sZ78spGPa4qm89Py
	 fQyfp7oufVuPdbUXQAU6zZraJ8W2SejR85dt1TETzI6+3PBYL+NyYK78uwUjM5vsyc
	 9NdZ8RW/LzcqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2C5F4864F7;
	Thu,  3 Dec 2026 12:06:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1EC8D325
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 12:06:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 10B4740A34
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 12:06:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4srufEy6FxGm for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 12:06:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D664540984
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=bb@ti.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=X+8WC7LR; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=lNiBvPcf
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D664540984
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 12:06:47 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B3AI2NB1063103; Thu, 3 Dec 2026 06:06:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=T+ohdUazkVSpHr7HYfPXZ3/fR+OFuRhDjzajMNRW/
 J8=; b=X+8WC7LR/rMXj7NPpSpWPUXa0G1tBwNVjaO7SELbkoYMN+MdfWzzhP6el
 g3/Z3NbRPKiWSU2O06E867gsdWPiJ8WjccDwqzwBhHFzMlpXOasGytNZnNZFhnZd
 bzhZtD4+majm4TALXdtsuzvy8Qn1HJpAfRzQ6GjuOpL42/pI5OxX5agf9MTyuRQN
 MilOuNBhZSGNdP2tKOccd173ZYOB3Oslw1wEus3XyzBeOO14Shal77qh/54hoOl3
 aACSIeIC5A3xGJUyVVbARXOJG9yq2SWRGZdUasYQlEeJ+G43AJtQ7Uru8ZUQuij7
 1JZiHJvmZjUY7dUW63M0SRwbSR75Q==
Received: from bl2pr02cu003.outbound.protection.outlook.com
 (mail-eastusazon11011013.outbound.protection.outlook.com [52.101.52.13])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jay942n7t-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 03 Dec 2026 06:06:39 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T+ohdUazkVSpHr7HYfPXZ3/fR+OFuRhDjzajMNRW/J8=;
 b=lNiBvPcfM1yDVs1iVLRGAZoqaNmQLufUC3rmEtLl9IURue71rFAxQanNoDmi7toICmYSI9NlNFOs2xALywdlMA/PLTdUvVba19wI07MmlD6ueo1mRbKMXrZoWQJuhp8bkczu1lxMWx46i6Z2J5KUjneqZKhtyNnmnbJkZVu6wsI=
Received: from CH5P220CA0009.NAMP220.PROD.OUTLOOK.COM (2603:10b6:610:1ef::11)
 by IA0PR10MB7547.namprd10.prod.outlook.com (2603:10b6:208:493::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 12:06:34 +0000
Received: from CH2PEPF00016D4E.namprd02.prod.outlook.com
 (2603:10b6:610:1ef:cafe::14) by CH5P220CA0009.outlook.office365.com
 (2603:10b6:610:1ef::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.639.12 via Frontend Transport; Thu, 3
 Dec 2026 12:06:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 CH2PEPF00016D4E.mail.protection.outlook.com (10.167.244.123) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 12:06:32 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 06:06:11 -0600
Received: from DLEE209.ent.ti.com (157.170.170.98) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 06:06:11 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE209.ent.ti.com
 (157.170.170.98) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 06:06:11 -0600
Received: from localhost (bb.dhcp.ti.com [128.247.75.137])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3C6BIe2561001;
 Thu, 3 Dec 2026 06:06:11 -0600
Date: Thu, 3 Dec 2026 06:06:11 -0600
From: Bryan Brattlof <bb@ti.com>
To: Frieder Schrempf <frieder.schrempf@kontron.de>
CC: <u-boot@lists.u-boot-project.org>, Anshul Dalal <anshuld@ti.com>, "Vignesh
 Raghavendra" <vigneshr@ti.com>,
 Paresh Bhagat <p-bhagat@ti.com>, Swamil Jain <s-jain1@ti.com>,
 Udit Kumar <u-kumar1@ti.com>, Chintan Vankar <c-vankar@ti.com>,
 Apurva Nandan <a-nandan@ti.com>, Siddharth Vadapalli <s-vadapalli@ti.com>,
 Manorit Chawdhry <m-chawdhry@ti.com>, Shiva Tripathi <s-tripathi1@ti.com>,
 Hrushikesh Salunke <h-salunke@ti.com>, "Neha Malcom
 Francis" <n-francis@ti.com>, Andrew Davis <afd@ti.com>, Peng Fan
 <peng.fan@nxp.com>, Tom Rini <trini@konsulko.com>, Dan Carpenter
 <dan.carpenter@linaro.org>, Simon Glass <sjg@chromium.org>,
 Alper Nebi Yasak <alpernebiyasak@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aristo Chen <aristo.chen@canonical.com>, Daniel Golle
 <daniel@makrotopia.org>, Johan Jonker <jbx6244@gmail.com>,
 Francesco Dolcini <francesco.dolcini@toradex.com>, Marek Vasut
 <marek.vasut+renesas@mailbox.org>
Subject: Re: [PATCH v4 00/11] arm: mach-k3: introduce basic support for the
 AM62L
Message-ID: <20261203120611.k4x47ieifvaaz3gz@bryanbrattlof.com>
X-PGP-Fingerprint: D3D1 77E4 0A38 DF4D 1853 FEEF 41B9 0D5D 71D5 6CE0
References: <20260804-am62lx-v4-0-01746157643d@ti.com>
 <260a4db7-8cff-402f-80e6-ea8b2fb93148@kontron.de>
 <dd51d5f9-b83a-4b28-bea4-03670f26c485@kontron.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <dd51d5f9-b83a-4b28-bea4-03670f26c485@kontron.de>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4E:EE_|IA0PR10MB7547:EE_
X-MS-Office365-Filtering-Correlation-Id: f03bd185-3298-4bbd-5dad-08df5135df39
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|82310400026|36860700016|376014|7416014|1800799024|4143699003|6133799003|22082099003|18002099003|13003099007|10067099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261021135927099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Fes5c2FGHAj/yATCEGJEPtLNPqJJCpusY+YEswDSSARfQL2g3awnQo8TXddfxeXnSCLI2Y83x5VZMlOJNA0b7PtnQ4wdrrbSXQqOX42vdA3R5DcluQMkpEcBK04X0bHhOIsUh+QMVapXJ/mw5WSI22YopS6hVCNF9uaFyQtuLzM8DaAJsPvbZ8yfZ9HomKsxtVSzucGJ5ws5IJnycR1S1+poSfoJ/BmuB/YsGqLgxq3dX/ramaS4JWEOd5KKYmXDF5ZPcb2LYaqYwoEm25Zpxc3RVTRACheUYofZVZsSvWE8/EeqKbt/iM4Zu8hLDhC90ZSDeW8Zyq86+IMYYaaoPykxxKbIvFhcQS7SBstWNFTuVc2GgvY8e3vuuvRjQBeBjC55zspRAEvPxorO+FUQR9uKQGdNF96zpbNNHNX/j9jlwa6xvZ0jXlKKPdOP5oTYscTCwjkTEFYeaOxqM3GhSreMgmHjQ9RRI9Fh3b4O728k0TEsn0qJaWCbNQjZBVsw/j9NWk2exTrDFzqIMC7JgORNRapgIhWGglkSIyBtmM97epbUq/kiLePHqWGZ8HtlVV1a28t5XwOg7XGSCTKKvUcWkv7BnmkiVR/jKJ8Oklngp7Pl2B34Id4/E7hHuudx83uOItKEQNdP9Caifqdlx8751uojoYYNq8qjtfKmbKg=
X-Forefront-Antispam-Report: CIP:198.47.23.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet200.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(7416014)(1800799024)(4143699003)(6133799003)(22082099003)(18002099003)(13003099007)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261021135927099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 6sqZH607qVmjaugcMPj0ROsiQYWD4jfRD0yHr//PHAjNTFEbrM97Zq2BZv4fw4dfIOMPgDMd5mS39zS35NnsvGBFzG8+EmFv3Ots1UA0j+JqA83cRFvkZSJ/2SV15dRaO57l2nprnqIAXfHLEtc47jBMCbsrXbMNYJCOE5F0KDQG5wQ86cv6MTUqUnDGKpiSnZikqtNxVGbt1UzEn78+IC0xtfooBb9My6V07wPuRVfRYOVEGjhMVPGjGTYS+aCt1YY5gnZy9q9YORlAXInKlOZ1CPjURgGaELuq2cl5Sl4TOXILgmLqzTRn5c221wMgbeDK4tNzrgH5c1HrnH5Kxaq4xhXXugckQYXDdYE1ME0PgcmTHD/gkSZQjZchHBpYSZAZrH3mh+DfsiWFI+cE0B67q14TUNQ7fvqWwJRw4GnuszWpJI7ltS6UYh5EtZ9Q
X-Exchange-RoutingPolicyChecked: eGUBcZXzFRI6+yAaB4mPGnkCN93I9uv20S8sIZ49UZ/1ys/z0ewQ7YHaFqP3geISDVgjvBSgrOAHlnV2FXzMF/TF3CBJIBgO5mtKuOnF5D3OVOEiWYNOqAlUc7dsicn2FLP8P82iSvmpGUA4kHx4WQwJ5rDF8zIWICKL9e5l367WNgYLskR9XAT/GWUeM/D6KpHGd8xK+scw0MQD8ekcisyKWq3Tn345a+wgesTo0hzrGvki2yOI+FjyAkrdNywPyRa2vzTodxcIHBCAf5eJM+FZsDMOy388LTXpXrQ6h2LtfqzJgySx5UeJkITvO+Bxx5Gu0PHaD/Tw90m83r2B/w==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 12:06:32.9214 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f03bd185-3298-4bbd-5dad-08df5135df39
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.194];
 Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CH2PEPF00016D4E.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR10MB7547
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX8UrzA4MKAz4g
 Q6NL77KN7au6CMiERuMJtsrc0M+jWE5mgnLBiYaT39pq8vPMumz4sxM20GqpfcLEFYC2BP9A+tc
 PprgN2cg9b5p/PFRwB02zWsXrsn1OgM=
X-Proofpoint-ORIG-GUID: awIRPFISjL2jFtpATrQjd7QfXOggDtE3
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b115b4f cx=c_pps
 a=0XF06BAwF4INxAelKEegqA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22 a=sozttTNsAAAA:8
 a=VwQbUJbxAAAA:8 a=IO4mhZTEUMqwXDhY4rcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX3qgOSlzjaUsd
 WioZqgGC80EgFQNJlGOtqOCEPg5E+lCBg3eSb4C37iDjih1XWwoMuJaAvZiqOZuwXV0AhUcdAJf
 MOnBBcpd0HuPLRBE6VYYYwBzzlpzMtt2DuYLBEFrbYrO7jdofdZhZ+Mx2XNyCjh29UVmISjxmgG
 MZd+/G9VXCcc4wNiNr/8C233y+EEZ5lLTzJSsn7MAA1p3K/u+Bgy4vcC6/TyD5lBlP12g7w1V6N
 GJDxpfHTs2S0Ap+XnMHimFpHeCLrQA75FceP28Ut4UEu8xI6+KCD93KBCMDZSMc+DEALQ1jl/bh
 bhRerBA6b2c3THWAgdtFvkFDUoBxPan52FQKkoJLBDdvfrsjppfeZaZu4jL8QpzcvJJvYpoHl6I
 0ndbEvJUIi/7B9cW45zRfiQKwTzpL8wZwPiHEF3KRe4z2kCZw+LJ3GqWA1GnE48Ly8gRS4Upnna
 z9vFPEV/jpqQFEWnb8Q==
X-Proofpoint-GUID: awIRPFISjL2jFtpATrQjd7QfXOggDtE3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 impostorscore=0 adultscore=0 clxscore=1011 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On November 30, 2026 thus sayeth Frieder Schrempf:
> On 14.09.26 13:01, Frieder Schrempf wrote:
> > Hi Bryan,
> > 
> > On 04.08.26 23:54, Bryan Brattlof wrote:
> >> Hello Everyone,
> >>
> >> This series adds the initial support TI's AM62L SoC family along with
> >> the AM62L-EVM reference board.
> >>
> >> The AM62L is a lite, low power and performance optimized family of
> >> application processors that are built for Linux application development.
> >> AM62L is well suited for a wide range of general-purpose applications
> >> with scalable ARM Cortex-A53 core performance and embedded features such
> >> as: Multimedia DSI/DPI support, integrated ADC on chip, advanced lower
> >> power management modes, and extensive security options for IP protection
> >> with the built-in security features.
> >>
> >> Additionally, the AM62Lx devices includes an extensive set of
> >> peripherals that make it a well-suited for a broad range of industrial
> >> applications while offering intelligent features and optimized power
> >> architecture as well. In addition, the extensive set of peripherals
> >> included in AM62Lx enables system-level connectivity, such as: USB,
> >> MMC/SD, OSPI, CAN-FD and an ADC.
> >>
> >> AM62L is a general purpose processor, however some of the applications
> >> well suited for it include: Human Machine Interfaces (HMI), Medical
> >> patient monitoring , Building automation, Smart secure gateways, Smart
> >> Thermostats, EV charging stations, Smart Metering, Solar energy and
> >> more.
> >>
> >> Some highlights of AM62L SoC are:
> >>
> >> - Single to Dual 64-bit Arm® Cortex®-A53 microprocessor subsystem up to
> >>   1.25GHz Integrated Giga-bit Ethernet switch supporting up to a total
> >>   of two external
> >>
> >> - 16-bit DDR Subsystem that supports LPDDR4, DDR4 memory types.
> >>
> >> - Display support: 1x display support over MIPI DSI (4 lanes DPHY) or
> >>   DPI (24-bit RGB LVCMOS)
> >>
> >> - Multiple low power modes support, ex: Deep sleep and Standby
> >>
> >> - Support for secure boot, Trusted Execution Environment (TEE) &
> >>   Cryptographic Acceleration
> >>
> >> For more information check out our Technical Reference Manual (TRM)
> >> which is located here:
> >>
> >>     https://www.ti.com/lit/ug/sprujb4/sprujb4.pdf
> >>
> >> Happy Hacking
> >> ~Bryan
> > 
> > What is the current status of this series? I would really like to see
> > this find its way into the main branch.
> > 
> > Thanks for your work!
> 
> Ping! Is there anyone at TI who feels responsible to move on with this?

Hey Frieder

I started to split up this up into smaller patches to help get this 
merged but yeah it's half finished. I was able to allocate some time to 
work on Anshul's patch[0] this week. After that the base support should 
fly into -next fairly easily.

Thanks for following up on this series. 

[0] https://lore.kernel.org/all/20260804-am62lx-v4-1-01746157643d@ti.com/

~Bryan
