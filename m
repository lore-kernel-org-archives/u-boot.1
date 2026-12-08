Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790DC606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 09:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=erxow3gT;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DfbKarSa;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VPo5XcAJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5631440556;
	Tue,  8 Dec 2026 09:39:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w7oy5qxQyWFa; Tue,  8 Dec 2026 09:38:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9A7A940574
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796722739;
	b=ia7S99XB3YToJUC1RawgyXS1vGG7nROF2p3TPTom1qkFE4PiK9AmYqktM/xDILuLzsAf
	 9iKhk4IncOp//dwK3lmh2I/41BdThRMs9986q8mjqO1gdrwhrEul99F3xFXyPsAJKbRID
	 XBGoE5uq1EYf1efHtYRvAjs2uzPSupiKUHiA3UT4TjFXoHtnwlEAvgvmvQR8lmfAL8qZv
	 PPlqPCuvSWcLnNhgsLISjyCobXoLVaRc9VOSpC9hpDVBXOQ5e8ALkjjB4sQ5CkLhtecpj
	 HNNc/8l0iFnA+CWGHvOmPEgiW/Xq9YsMdmA1bopcaaX0MQgwRVkGYThrDY2F9U0auFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796722739;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:CC:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=mMp366b1ifBthtYpCRMWcFiDDn12y+M5XiOP2d96afE=;
	b=FmfKpSKE+wifhFg1orQiWMGBhcW+S5H7Y6Pjq+DFfFSdC3zOJpqs5KzXco2+Ls52gWRN
	 5JtUNO19lhAPMZELVXzAQxQd7VMeD7ta+N9R6CRn7kJTM6Mknl9dUMSWPyBuZAXpg7pX0
	 sQegOB9AG+oZ+UJ+G08NqcTinYEYXNkPXNvNUoDOMnUIMrbjoijtAnplwLJwg9SqV42PG
	 EaMBY7UchmyoYOn5HsMklPkGQXYxvMW7dmiQosJ7c8EfVhRxf5QLlRtMClpsNTNUfs+dF
	 Sh5atDpAImkpDFyDIFLkoGhkEYocbYoP4/H7paN0X1zNHgg+d/43BNWCZVlvVubqrjQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796722739;
	bh=mMp366b1ifBthtYpCRMWcFiDDn12y+M5XiOP2d96afE=;
	h=Date:CC:Subject:To:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=erxow3gTQgjOiUGI2Oj9u0fTbfPF2ncri7wJrkPcyFocKYXvrkybePcZAoHORyZf3
	 bROp8iePnFxXBtUQ9djkszha/7ALT1dy5n37gerJnU9bPyBMG1QTvb6WnLkTwExIqm
	 Xqv6Pbu7UUOpqTU0pLph+U2r4mhLk2E8FCGl6WaEVZc48iwZxNbcyxa/iLFgSuFCq/
	 5aEIvehP2eyAAzj1YrVIv/jTfZEOr8Q7aoh7XOcURG94Nz/TauO4BQpBxk5FdQG7KM
	 Kg3pQI4JimJ6YSxjU/p/RIewXheBu64YiWkzHlcAADdWO5IBIfy3ZTA2GTQHK04IAg
	 PzQbATjavCFtQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9A7A940574;
	Tue,  8 Dec 2026 09:38:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 110A92BD
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:38:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0E3CB400CB
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:38:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oqTDuxfIrnrm for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 09:38:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org D810A400B4
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=s-vadapalli@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256
 header.s=proofpoint-05-2026 header.b=DfbKarSa; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=VPo5XcAJ
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D810A400B4
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 09:38:56 +0000 (UTC)
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B862KWN1662732; Tue, 8 Dec 2026 03:38:54 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=mMp366b1ifBthtYpCRMWcFiDDn12y+M5XiOP2d96a
 fE=; b=DfbKarSa+cCHL9DseoeyojaMVwA2F/YGdgSlG0sW0L++m/3mWDmiyWn+Q
 la8VYwQwJg5xUN6YH+181ezDwfEB1fsXxJnCVZoEUkCmltcyT6RIGLUGt30X5dyV
 Zm5cBm6Zs0521IOpFByrN8Kw6HOsrcrZZWOk8q+S6uXTpvRA4macd4eaBQaEG4UL
 3fkMH7XKY+9mExy5MO/1tNGQ7m4lI2awWoGZx9YhCE5L99JCKi+O1424GXpFyX3Z
 LVrTDEH5afIXJMxY9gL3WzD8uDHWBelj+5KtwJ36kO46E4TfdPIMurpATnfomdbL
 5gctio4shJfc220mwwf3IAkvhjTUQ==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11011008.outbound.protection.outlook.com [52.101.57.8])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4je6vntdq5-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 08 Dec 2026 03:38:53 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mMp366b1ifBthtYpCRMWcFiDDn12y+M5XiOP2d96afE=;
 b=VPo5XcAJGRk/4LLAgR8h4eN2wlCqtevebZoU5uVUBzny8eVOtugH1atlpVQGNPYOYpifdX+iYbtT+oZCOMTXwR85PDW407ek4qcsVoX5CZ7m1fMUocDuecY2NdROa/8VErNXRrR9pYvxjRPXV0kTCZe+LkgkdbGGum1LUVDCgEQ=
Received: from BY3PR03CA0001.namprd03.prod.outlook.com (2603:10b6:a03:39a::6)
 by CH2PR10MB4374.namprd10.prod.outlook.com (2603:10b6:610:af::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:38:51 +0000
Received: from PH5PEPF0000002A.namprd04.prod.outlook.com
 (2603:10b6:a03:39a:cafe::1f) by BY3PR03CA0001.outlook.office365.com
 (2603:10b6:a03:39a::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.11 via Frontend Transport; Tue, 8
 Dec 2026 09:38:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 PH5PEPF0000002A.mail.protection.outlook.com (10.167.243.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Tue, 8 Dec 2026 09:38:49 +0000
Received: from DFLE207.ent.ti.com (10.64.6.65) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 03:38:04 -0600
Received: from DFLE204.ent.ti.com (10.64.6.62) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 8 Dec
 2026 03:38:03 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 8 Dec 2026 03:38:03 -0600
Received: from [10.24.68.238] (uhda0492258.dhcp.ti.com [10.24.68.238])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B89bxcD865370;
 Tue, 8 Dec 2026 03:38:00 -0600
Message-ID: <898562ab-0a0b-487b-a42a-59afe27b7a45@ti.com>
Date: Tue, 8 Dec 2026 15:07:59 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
CC: <trini@konsulko.com>, <m-chawdhry@ti.com>, <a-nandan@ti.com>,
 <neil.armstrong@linaro.org>, <bb@ti.com>, <b-padhi@ti.com>,
 <ilias.apalodimas@linaro.org>, <vigneshr@ti.com>,
 <marek.vasut+renesas@mailbox.org>, <u-boot@lists.u-boot-project.org>,
 <danishanwar@ti.com>, <s-vadapalli@ti.com>
Subject: Re: [PATCH v3 2/4] configs: am64x_evm_r5_defconfig: Enable configs
 for PCIe boot
To: Aksh Garg <a-garg7@ti.com>
References: <20261208084954.1043485-1-a-garg7@ti.com>
 <20261208084954.1043485-3-a-garg7@ti.com>
Content-Language: en-US
From: Siddharth Vadapalli <s-vadapalli@ti.com>
In-Reply-To: <20261208084954.1043485-3-a-garg7@ti.com>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002A:EE_|CH2PR10MB4374:EE_
X-MS-Office365-Filtering-Correlation-Id: d7ea2872-4f7d-466a-a23c-08df550f108a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261009223027099003|4143699003;
X-Microsoft-Antispam-Message-Info: BWCnEw2TbjGvZMCqSDAYVBNd3UrKuUV5DGyzKoE2mhiCQrSNwCkM7/eCsprEd4jyZByrDl8UWqPBXHbLRIqtMS0ZHbJMDImkUFgvKgHKgpTV0uk7zgM4JLG7VpY+plX/BCaQ3wDnoiTzT5d12s5Q0PiDqfM1tNt0Q0V8jCLn+By80ST43KzfTvawIaJgKwLLg87z0U1Q/1ysxBHL6+QsfReeWIeahTGLnKI9mWvFi5Wn/q92jEljMgm4iB9ByLedf+snk0K2cEiSJa0lwJw11DPd9Xd7dgLm3x43q1mtHyekQYa2ow66Zw5zwZ+a84xkcOuahf82iuyvLcicP/yqR/Lai12X4S+Mmq2nBblaqwypUnY+bS7nAl0MAwlnQsjW156buWeDuXEbPHYivYpDFJmwu4S8UisSRXu5cdXiAe3+iEfix3pkoes+r9a9xIfaceoATWDVM74QiUExV6LWd2abDr30M8SM8io7Ngm6iMWM1E9vytpdJKRkCYh3OtqZvWvcwNHqvsk2sIqs6xBE8q6kLDMJDCCs6dZgi5jScfMIhvQVbI07L8TbUxxN5/c5TNCugbd4NtVJeuCJpbTrQ46pUR9U6/EqYCErTBX63YE/7KNME/oFAvrf48OG0rBXoZO6tGIp9KAFzF7/BblegVzcKs5NFoAD/bkvqmuwiLvopGmBXbt6H/7qAYfQ1Dzo
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261009223027099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: uZbJPG3iKdEiu3m9m1KEeyHxYuWqfi4ZDMCqljkIF2skh44jWfjBGNAI4mR4Wvy6zmxZWNleWwMamcesVGSSDwzvqrp6OXYpK1H7MKh3d8EX6VUFyCTbqRnNB7mXTyTTa/sY03YEeiebjxE2dyo81zFQfG/UqFM2UlQ5cedTy03K2f8OMAxkuH9O/fz0KpCEKgWXfXTiSnuTVy8yPkVboJGlF5SX7FViB22m7o+TGkF6K3vY0DVrQ+KFaHUEJDZrnQ+nZam4sTVDTxQubHXm1pS3khq7926NOAw3OPHCAhSDg+awiSiGtKtkcLc4i27/Mu/p2Sz+TddnpcFuBaJ/gCkTnjmZeT6uNr748q6xEq8ArQD5DbkUPb7dPCb14R2OKFL3OCYNouN5rHkqqCgtem32PmY0lfGe0awDfnl4MGKhSscMEauTuZWTHPXmfF/w
X-Exchange-RoutingPolicyChecked: PKWwtlXja8Uea0ofQvw8SPKRuk8mk5Z26NUi/7TOODFEdlyalGBkbJrVFAw6V2G2C079Rj84bAcKtjuGPoegBLFjzRXzIfx5T2WHpShRcULSMnJca5TLs66M7J6Pk3mobM6ioRQz1TmcOK8BiptfymqHGj1qLM8IPpm6syXX8CN/jolz4nSEXTS4uSi5kPVTHupuNMd8KE/l1X2jkjmZn4GTMayCzROmjuTRdKLz6cXq9I80FCR/UPxc6nh5a2sJZ1tC49pVjMT3ZQZa3gV3RbSEJwVW4ykuGBMVUA0HJyfx7n1htZCEmXhMJzQThsmNZ+TGcqwPzGck+4H9PLxbkg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:38:49.8829 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d7ea2872-4f7d-466a-a23c-08df550f108a
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: PH5PEPF0000002A.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR10MB4374
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfX6ztMplzK1LXP
 WI6cUhSvfFdI73mEG17DdaZB3m+H5jb0P5qxzEPoQlP44SjZLpLE9DTCH9RIz5YNpueF28Su0UJ
 +M4bke8CrbgMmVYL2XKQnLEQno8R0CA=
X-Proofpoint-ORIG-GUID: XHDusbvhXzWiS0GfY9vJz4rAzCuUyCqh
X-Authority-Analysis: v=2.4 cv=a4ClZkSF c=1 sm=1 tr=0 ts=6b17d02e cx=c_pps
 a=zYHeo5UF1QI7fA+G+QDVSw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=sozttTNsAAAA:8 a=cUmCTkgYvRyi2aO5Y68A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMSBTYWx0ZWRfX8W96gj3uBsNL
 yuilXJpiB+c+43g6Dz++qhbcDsnMzJ6OjQH2HG0dgsxDaAZXfv1YQZQnssH9GqnSwzrRyZUfGoG
 OOlQ7BOEpfWTKbOr2Ttxbit5Lt6JHztMJwKTADYCvOBs+ykqvsaGk7c/h8eB+lZk2C0gEuHmgpy
 JdczgRzrZmPJJoq+tireYeb1UH55Ru7p+X7YpMr3e64s9bC56Js1rn/CZfA9b5lZHbqqQHMC5fw
 NVdqkAAbletBAjtg/DZAdhO9HXSg+iPDJFh7kvixbYzQAy6bVs7Goz8eyKHiOUAj1qq9Y9IE795
 tLs/Br0MUG56ujxggAzyZsfnTVK6WfvNMd6jBK0cYn3Q5Fm7BMHn0qaahRM/SPtKja1/vw1ymKW
 vuqqjpg9DTE6O1sOpjD+96HyhiDECj+JQqCFP+7pXzErecPf5rc/7bWDnjHYUCJeCKr1t4PKRte
 NlYYaRuollP0BD5xcAQ==
X-Proofpoint-GUID: XHDusbvhXzWiS0GfY9vJz4rAzCuUyCqh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 impostorscore=0 clxscore=1015 priorityscore=1501
 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080031
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 2:19 PM, Aksh Garg wrote:
> From: Hrushikesh Salunke <h-salunke@ti.com>
> 
> TI's AM64x SoC has a single instance of PCIe Controller namely PCIe0
> and it supports PCIe boot. Enable configs options for PCIe boot.
> 
> Signed-off-by: Hrushikesh Salunke <h-salunke@ti.com>
> Signed-off-by: Aksh Garg <a-garg7@ti.com>

Reviewed-by: Siddharth Vadapalli <s-vadapalli@ti.com>

Regards,
Siddharth.

> ---
>   configs/am64x_evm_r5_defconfig | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/configs/am64x_evm_r5_defconfig b/configs/am64x_evm_r5_defconfig
> index b03b735fc515..5ff5f70c0642 100644
> --- a/configs/am64x_evm_r5_defconfig
> +++ b/configs/am64x_evm_r5_defconfig
> @@ -49,9 +49,16 @@ CONFIG_SPL_DM_MAILBOX=y
>   CONFIG_SPL_DM_SPI_FLASH=y
>   CONFIG_SPL_NET=y
>   CONFIG_SPL_NET_VCI_STRING="AM64X U-Boot R5 SPL"
> +CONFIG_SPL_PCI_ENDPOINT=y
>   CONFIG_SPL_DM_RESET=y
>   CONFIG_SPL_POWER_DOMAIN=y
>   CONFIG_SPL_RAM_DEVICE=y
> +CONFIG_SPL_PCI_DFU=y
> +CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS=0x80800000
> +CONFIG_SPL_PCI_DFU_BAR_SIZE=0x400000
> +CONFIG_SPL_PCI_DFU_VENDOR_ID=0x104c
> +CONFIG_SPL_PCI_DFU_DEVICE_ID=0xb010
> +CONFIG_SPL_PCI_DFU_BOOT_PHASE="tiboot3.bin"
>   # CONFIG_SPL_SPI_FLASH_TINY is not set
>   CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
>   CONFIG_SPL_SPI_LOAD=y
> @@ -109,6 +116,7 @@ CONFIG_SPI_FLASH_SPANSION=y
>   CONFIG_SPI_FLASH_S28HX_T=y
>   CONFIG_TI_AM65_CPSW_NUSS=y
>   CONFIG_PHY_TI_DP83867=y
> +CONFIG_PCIE_CDNS_TI_EP=y
>   CONFIG_PHY=y
>   CONFIG_SPL_PHY=y
>   CONFIG_PHY_CADENCE_SIERRA=y

