Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9574D606A32F
	for <u-boot@archiver.kernel.org>; Sat,  5 Dec 2026 08:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Wb51B8vR;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=COGCMSeH;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=qWyWn4z3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E377181F8B;
	Sat,  5 Dec 2026 08:36:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IxqyB2i7BL33; Sat,  5 Dec 2026 08:36:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2787181F0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796459782;
	b=aMeB6RZDk2PKFmR1Ee7yKq5MLo8aqvVSGTpTdL9rUKN116oJnUXFHrGZtZ9ntgv5Wcna
	 l37T3JC9wA4VyTfJGM0BcnkFfFlYR07thF/jt+NxKovBoDrs4GsbVdA5OlsYCflF3iZPN
	 baaeXB2Pw5+btoxkFBILDVUMc4Ag+ye3+P7DJ5lrAnGM6DASm3OKwWL0KHBP6RseS9uB0
	 X0luPF8PDRbX2GyxGxgvk5Df5yE6TBcQp/PPiptIFSJCdekMIj/DbLrX5PVeiMy3HttUy
	 NEvt1DbSdkQTP5SYunqFuB0Yodeu7F/tYQ1Ne+DDa4NGFd8rIAaf21MisGrSa4NzkIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796459782;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:CC:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YZkEAmTKu0sv4ABv/XIjV66APrOT5JfWv8KqacYsmXo=;
	b=a1r5IEhROXR+H5ILT8EIdqahzVA+E/U2m//chma4i0nJl6+ER0FryiEXxqTv0ghY8YLQ
	 xvSsG876y6ibxe6O8W2r4J2GycMfKlSrLr0oR+ASh/CqSdWomqkyNm/BSdeBxo93h/6vm
	 1Ya77c3alhjCC/dpGlSyguWXkLJtKbHnXMwmQ9pq5LRQ/mMiakHNz3stfvVzbdzL0npvh
	 HAem8nOz3hf+SLLqiZKqKQnMUVk1WvrXWEJ+KwznSoV3Gnf6DqlUcK1A6e2lmuA9ipPkG
	 mYIYpMS1R+pJMjM9Fm8rbA/i/rLR7grdqQ5PZeimfjOVr2E8aAyEPv5jA+sGajURYnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=COGCMSeH;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=qWyWn4z3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796459782;
	bh=YZkEAmTKu0sv4ABv/XIjV66APrOT5JfWv8KqacYsmXo=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Wb51B8vRoNOgXR2F+LHqCDYgQDfgTWzex5TSP3CiO6i4LERANY8ImbPezA8LuLWkN
	 SfxKd+BtAK0mAkakQrBfSjB45Gc/xur2+1Y5V8RbXqwSax72RA0sO0LnSA3Utd2mBH
	 XvReHxDAFH6DUmC0yOcNFr3aCY7/Xbv3NjICs8MLK+wwwKybguTFse4EAys//zHeXS
	 7SmuTfNhDK5sIKyZUqDgK+DERc9hwa8PV9QWejrNa67WcdttwGxXWZP3jkKvOrMjXb
	 8y3/M5LmYncTKGUSd0WAOv/yLTpmqW7F5rR4/tv7kNTQpMGtGFGeHfcn09tzmLSGYA
	 3icq6wQdLsCXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2787181F0F;
	Sat,  5 Dec 2026 08:36:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D06C32BD
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 08:36:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B3BA081F0F
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 08:36:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gkvxn9qp2zbK for <u-boot@lists.u-boot-project.org>;
 Sat,  5 Dec 2026 08:36:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4766381EF8
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=u-kumar1@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=COGCMSeH; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=qWyWn4z3
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4766381EF8
 for <u-boot@lists.u-boot-project.org>; Sat,  5 Dec 2026 08:36:18 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B55FK8P1565464;
 Sat, 5 Dec 2026 02:36:17 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=YZkEAmTKu0sv4ABv/XIjV66APrOT5JfWv8KqacYsm
 Xo=; b=COGCMSeHXt0BxzHJtVMTlMH7rxSq5/r+9O5BxXIFVND2DrEurwwTw/Tfr
 3jdUgse5qr4LafChIfB8tzJMjc2zISyJiAPZhVyTzxS/6vVFNuysN6cB0Pk8V5L9
 aGQ/d+0txXHwRKGJNp0DrXAD3IzPzbtP0H9ALXXAuLDqPSBzmNtOf0O+lio+S5WS
 qgIbjsFa4xlTxschf0kHP+biGXHz6SxjJw1Qdq5u//5Hew07OkBgdcct82Zij5Th
 orHhMWxvCI38aFIvcjFeCBa9d0asP1Bt/CZ8svgj8DA1mWZBlTzj5CdafjJh2WP2
 70pfSIt02ggOi7hk7ta7R8jvu7Brw==
Received: from ch4pr04cu002.outbound.protection.outlook.com
 (mail-northcentralusazon11013061.outbound.protection.outlook.com
 [40.107.201.61])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jcbjqrfrm-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Sat, 05 Dec 2026 02:36:16 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YZkEAmTKu0sv4ABv/XIjV66APrOT5JfWv8KqacYsmXo=;
 b=qWyWn4z3Ru/oD8jotDyc+9K7/TVe2jh1AFKG0GSR9WzN6vr+SYEsx7a/9PGdVqp6GYvdNIRocwgGf17TMld1VOD97v/YvrizcXXaPTvqx5fgHylUflHdFsdP5eyqw5xbSvRhPPxr4z3ULQn0YYPAUbq/7ZHspi0X+NoRatLkMJE=
Received: from CH0PR13CA0055.namprd13.prod.outlook.com (2603:10b6:610:b2::30)
 by IA6PR10MB997658.namprd10.prod.outlook.com (2603:10b6:208:5dc::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:36:15 +0000
Received: from DS2PEPF00006E1F.namprd05.prod.outlook.com
 (2603:10b6:610:b2:cafe::30) by CH0PR13CA0055.outlook.office365.com
 (2603:10b6:610:b2::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Sat, 5
 Dec 2026 08:36:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 DS2PEPF00006E1F.mail.protection.outlook.com (10.167.23.212) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Sat, 5 Dec 2026 08:36:13 +0000
Received: from DFLE201.ent.ti.com (10.64.6.59) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 5 Dec
 2026 02:35:37 -0600
Received: from DFLE211.ent.ti.com (10.64.6.69) by DFLE201.ent.ti.com
 (10.64.6.59) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sat, 5 Dec
 2026 02:35:37 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE211.ent.ti.com
 (10.64.6.69) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sat, 5 Dec 2026 02:35:37 -0600
Received: from [10.249.135.178] ([10.249.135.178])
 by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B58ZYtM2238404;
 Sat, 5 Dec 2026 02:35:35 -0600
Message-ID: <4f03f416-2420-4794-a16f-5dcffb8fa6d6@ti.com>
Date: Sat, 5 Dec 2026 14:05:34 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] configs: j721e_evm_a72_defconfig: Enable config to
 auto-probe the Sierra PHY
To: Aksh Garg <a-garg7@ti.com>, <trini@konsulko.com>,
 <u-boot@lists.u-boot-project.org>
CC: <s-vadapalli@ti.com>, <danishanwar@ti.com>, <u-kumar1@ti.com>
References: <20261204105549.667127-1-a-garg7@ti.com>
 <20261204105549.667127-3-a-garg7@ti.com>
Content-Language: en-US
From: "Kumar, Udit" <u-kumar1@ti.com>
In-Reply-To: <20261204105549.667127-3-a-garg7@ti.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E1F:EE_|IA6PR10MB997658:EE_
X-MS-Office365-Filtering-Correlation-Id: 9afed203-069d-437b-a407-08df52aad224
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|36860700016|82310400026|376014|22082099003|18002099003|56012099006|4143699003|261009223027099003|10067099003|261102123227099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: iICclRFh386Mrqy30ub5t/5iQV3A6Anuev467mM5z64kq8rEoH1gZCxx5kvDylivYUOWhZToAN7DbQCixaUAFEWmy/TnmxJlqcADowwClNNr7VXQ6HwTS8X8T2C4Z5Gy1hUkINysxl5/pC9KJC7EBLuIWdS1mT7o6PgrGDlLD9wsDIH0nwBNTTq/2oDxWEhsdSvA3SkrMPiEP+CzN8fLFUwq24EKOpkQa0gSeamN73PeOySmiznPjpILJyz1ZjKk8h4t/w1/h8oi1fCayGlIglKIjRvouzmKNxXou57lDmSWGmbzh1Owsszdi41WlGexKnbSSce0/tjzby5uLePyBucFD6FrgMv9KGqbrg89dRIfov866nmyHhjg8efbspHvnlXp7psGkcTsBU0ylYAd67qF+CWBGLNfST24yleEvfTKFWA6GIHOHyICMI3FEyR6lM7nniRiSDxfeghcKl9LdIlEB1+HuQ0EZ/Zafa4l/Ol5eorIhy5iMnqzzdI0MCDJEFtlDG3fxPpOLHrVJc43pLE1+W7llUag6E3O+UMT49VhtpBJoMKEBG+ASQjDTEtQUutBbh1iCliyAHIekex7thn2brt1Y8opIk9SkROss7kmH317RMFlpRAv0emCo3orhKlCPUp2o78X4NH95WX1NHpVL5deF/170FFJe/29xWlLmq4m9JQjjdo82P/vUbhCoys9VuTLyE05QCUydGjclw==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(36860700016)(82310400026)(376014)(22082099003)(18002099003)(56012099006)(4143699003)(261009223027099003)(10067099003)(261102123227099003)(261021121427099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: nFq1feaBNnqgDqfmr/zQFAt7E6eXsu/zjv3lYIC/EuMGM4qjmdVDTdHAMM05lB3GGl+RW5bx/y3WTJ/FMuyKisd4NGQvbGzFCHo79xbFGyUS6PqVfE5nvCJPggX4RFAu5P8v3d/wQ1qDg+F05v33wy54NB6lpnVg3hTVgWZvKijWzXyn8QdYrmT9XacWq1T7S9FIamAJ44t7EfYIA3Wlpp04AKgDD8sjoGKXZzWyEqRDLcTztqg5mM3yc6T+1ttGYy0msZVeemb7VlMewhuCosGJaMv17W593ypOUzRtzbdix8RJJz8sGqhqsY4oYHl7qM3VVNyoXUcKwz0J/Wn3xX2bb1e2zmNonyHjOOYaRDaYlyl9ybUI/FxGJl7DuePBaA5XIhIEUwzHEm5HbrLrrVLd98w0QEzmZ93YMDcSp4SeSgONzTGvJ/VwRMkVEI84
X-Exchange-RoutingPolicyChecked: eQ/dtru12G6Ny+5txXqH0s2FZ9Rson202tX5q+VBesOZ2s4Ukh8tfaRUiRyIrJwBuxwCCyKrZ+M2GNwdowNX2SFY7Bm+xjsuTHCFWTZxKPWchouy8iY0oC5TP0lg8CnSvfOTJfQ9qyz8kZ4XBVtPSnoHu+/ypMvnzzRnoRYa6AvaaILARPIBoUGU2+7VCJ66dT3QNvTRwyplxivCC6hcHffrEjLUG7a3TOw+yWg6FPUZw4x1BjxdiPivosca4Lt/jtI8U3X82oTRObzY7+E26zxnuPP+dpv9GNk66hmmlmXN6P2KMgnkH1BS8qqpotEZx5dvEYldO8jA8lhrdWGGcA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:36:13.2485 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9afed203-069d-437b-a407-08df52aad224
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: DS2PEPF00006E1F.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA6PR10MB997658
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAzNCBTYWx0ZWRfX102lde/z8CHK
 +ngrj17MHVoIZI3EI6sp1tLRmA6tqqUlW9hlkVO4xAht71GMSVArDhk14GQuQyye2+BM9qC3u4M
 VRD1mpr7ir69BgX2/mhAz+TheQg/esWW9G8zOv1ECRoH++m7xeEtIY0KV06ok7bEhontsX3GWbv
 JsfAQemV4iuB9TBR+z4lSZSieGg4xK6QwaIj3tcIadD5M6T3NROl0wCUzqPdA5fLxBjihiwGt+I
 pCsq68hegIwKk1rt7keMAExCODbGaGi7Chkjwefb26E8DWUi5pmHE4ALSoq0cIWeC1aRbRkCM8U
 pYM/lhkl4jBXWl4JzbcbxZ39cg3MjY45UwfIT4vPozTE8W4Ud2vJlwNN1YWdpOx+xdEEZj94VZe
 cP2lTMjlOSb37vTz7/OCjukwF6zcufRZpIyMgEPlRiGHHWfS0H/J0pqTbH0EzOQyv0t+Rz3n0S9
 +YmVjS8s8oVe64wxh2Q==
X-Authority-Analysis: v=2.4 cv=PqsG/AM3 c=1 sm=1 tr=0 ts=6b13cd00 cx=c_pps
 a=6O9SViV89A8ZJb2Gg0v8VA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=sozttTNsAAAA:8 a=HzqNfmNnRShcCzo5dIkA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAzNCBTYWx0ZWRfX6fasb2+KaK41
 e2Jyb58t0fH9sRv3+C3UvIhB6u0fDAThwQXWIuYAQlD4hS7U916Po/KzY4wN8Hzh3xgAlvdmBuX
 /pHUAHMXQy2H3FVx5yn+GcxtUrK2/ok=
X-Proofpoint-ORIG-GUID: fECrQOwfdGr0bEBVDDVqBwAXStL5WRRA
X-Proofpoint-GUID: fECrQOwfdGr0bEBVDDVqBwAXStL5WRRA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 phishscore=0 clxscore=1015
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050034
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



On 12/4/2026 4:25 PM, Aksh Garg wrote:
> TI's J721E EVM requires U-Boot to configure the Cadence Sierra PHY
> unconditionally after binding. This prevents any rproc firmware to
> configure the PHY, preventing multi-core race conditions.
> 
> Enable the PHY_CADENCE_SIERRA_AUTO_PROBE config for this purpose.
> 
> Signed-off-by: Aksh Garg <a-garg7@ti.com>
> ---
>  configs/j721e_evm_a72_defconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/configs/j721e_evm_a72_defconfig b/configs/j721e_evm_a72_defconfig
> index ed94fff08853..e1c218062666 100644
> --- a/configs/j721e_evm_a72_defconfig
> +++ b/configs/j721e_evm_a72_defconfig
> @@ -155,6 +155,7 @@ CONFIG_TI_AM65_CPSW_NUSS=y
>  CONFIG_PHY=y
>  CONFIG_SPL_PHY=y
>  CONFIG_PHY_CADENCE_SIERRA=y
> +CONFIG_PHY_CADENCE_SIERRA_AUTO_PROBE=y

Do you think adding this config in R5 stage will be better place to
configure this phy.
in case of falcon boot, this stage might be skipped

>  CONFIG_PHY_J721E_WIZ=y
>  CONFIG_PINCTRL=y
>  # CONFIG_PINCTRL_GENERIC is not set

