Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC52606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 13:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=JwyBwKpi;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=VPEFBO4I;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=lUWmn4u/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8323480BA6;
	Thu, 31 Dec 2026 13:49:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7rClf2krcg03; Thu, 31 Dec 2026 13:49:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 190FD80BB5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798724992;
	b=rCyYK18ADu8Ab9YgYUJQG/uJpJtprgv7QTmtlqV+wK5kamKIyHpdbIZk/FMxX6/XBTUo
	 14Jt7f3EyXX/dwkyKip439Ax1XfHMAU+v6TArIew/WsYWJ9TFQ9QCqlXHB4mLGt4TB3jF
	 0JFF/VYya3aORZGELPoHU+GYwXKim8n7MSzkBf5Z2S9MtvhJwy9e/wSZV9rAzswE7YjAU
	 kFauImsXxmENyqajGZzeDEW3UxK9wZ4olh+7JyGd61Cg0cTf63MJJYBn85zl3AQv4oTh5
	 u9hCuAgD7DWsA3H/rO+YbQ4rtVzYnoyc9qeCRuGSM2kqHOFXf4ZeYWMfViDy7aQgFug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798724992;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+yQUJgfNBaPn6d0KVoPNlm4rls9MYJ+6eXKWzZnc2e0=;
	b=kWTygvAE46kYS0k5UJ6Pxqm79iv4WgCH0wA627yThCust5WN5LU12qxPqek3KXNIEw2d
	 jVfN0Hvgy+OadBGeNfxs69avdviTVOb1DJBcUEISKdpqYy/2iyzUw37biIhm2KBa8BKqH
	 WXgXbnIBUJC6bn01XCqXxZWv0KlNLkUgQPaXUdVP9Ff8/PWbBcS6SfYcY59TI/nI5UOly
	 EKlKiZm9AmS8nawbRVTrBXvc6fyBTIKWvRdWBIXU6uvg1oBYxRVmDn/fgMPCPBrHTbjuj
	 Icopr7Y3dgaZO7jMvF6kqEap/tSrMxp5UpIFgV+vgT7x6F246/85BuxqpgBY3ZT/UMQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798724992;
	bh=+yQUJgfNBaPn6d0KVoPNlm4rls9MYJ+6eXKWzZnc2e0=;
	h=From:To:CC:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=JwyBwKpiDJ3G4isS5KY72QNSoo3ZRPvi7dJAHoVQ2masfMcihwCv5Ebxs35T/60kL
	 eaCqow30HmCpuVWec1SAd5nRfFMkym7C07C9LBIi3wJPJ137vUzGDSbwyBgpm4DAbU
	 MPQijP3w4tRwUszkGtUlItGVEqdzSTVRW+vVn93gC5AeIJ1hcYGVrPP7lMuS80g0WH
	 iHROyZlNkYZaqDGsCxDzEnVyx6RONQ2EN8yXTNJ6NvYvnAGTa2o2LnmMAiPqnGjTQM
	 KQPtA3xA5C/Ey24JsS2uEAkk91Ns/n93/ElmribYjtlXWj+BIZvjY+m3HYYN934gfs
	 nTaaj4ctxD3FA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 190FD80BB5;
	Thu, 31 Dec 2026 13:49:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8519A448
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 10:30:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 76BB060718
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 10:30:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mDI4jGB6Z1Er for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 10:30:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2CC5860663
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=danishanwar@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=VPEFBO4I; 
 dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=lUWmn4u/
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2CC5860663
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 10:30:37 +0000 (UTC)
Received: from pps.filterd (m0380145.ppops.net [127.0.0.1])
 by m0380145.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BV78Q8V1551724;
 Thu, 31 Dec 2026 04:30:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=proofpoint-05-2026; bh=+yQUJgfNBaPn6
 d0KVoPNlm4rls9MYJ+6eXKWzZnc2e0=; b=VPEFBO4IzadnBad7AMfdaS0DFgFot
 1ozpqdDf1yFQLmoyU28vdRSWwkYg5u3Z3doM858Pq2DEUEMCHrPEmu7xiCixgO1I
 72JFMJSOKvgPL1vxGD66E1ou4mB63iaJyM+VPh1KFh8TzvbtqGHyhPggKEoTld9m
 cjFW/R9NcvlGttxpisepJxrhnlhrI0jAvyxQOgTiRkkXi8id6ACUIl3zBSiGBb6+
 IU/1NZpBMRXUaTAyqhKN5VE4fEuogjcvz55Y12Krhx7O5i4q57qxAwLbVYKZS72e
 6otEH8NBrpkVVOC0hXqjH8N/0M+T+kUsdaIYpR6qpCfiSSMqEvBADWSlg==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11012040.outbound.protection.outlook.com
 [40.107.200.40])
 by m0380145.ppops.net (PPS) with ESMTPS id 4jwf9q18h4-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Thu, 31 Dec 2026 04:30:35 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+yQUJgfNBaPn6d0KVoPNlm4rls9MYJ+6eXKWzZnc2e0=;
 b=lUWmn4u/DzVUZvKib/XEyAAybm0uyBxjS2/dp6NSXOY4+MsNSOQxKYQvvZDB0DHHBWStFKg57BNi8jAQI6S2iU4/Y8gHl/SJfUo7P4LBctB1H5TVzZ7HAkkDcOyNtIDdQpgCBSndoOtHBKKuToX35LPbmEzaUXZOhq1cnBBmO/o=
Received: from BY3PR03CA0014.namprd03.prod.outlook.com (2603:10b6:a03:39a::19)
 by MW4PR10MB6629.namprd10.prod.outlook.com (2603:10b6:303:22e::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Thu, 31 Dec
 2026 10:30:27 +0000
Received: from BY1PEPF000264B1.namprd02.prod.outlook.com
 (2603:10b6:a03:39a:cafe::32) by BY3PR03CA0014.outlook.office365.com
 (2603:10b6:a03:39a::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Thu,
 31 Dec 2026 10:30:25 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.195) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.195; helo=lewvzet201.ext.ti.com; pr=C
Received: from lewvzet201.ext.ti.com (198.47.23.195) by
 BY1PEPF000264B1.mail.protection.outlook.com (10.167.242.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.804.2 via Frontend Transport; Thu, 31 Dec 2026 10:30:25 +0000
Received: from DLEE207.ent.ti.com (157.170.170.95) by lewvzet201.ext.ti.com
 (10.4.14.104) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 31 Dec
 2026 04:30:07 -0600
Received: from DLEE210.ent.ti.com (157.170.170.112) by DLEE207.ent.ti.com
 (157.170.170.95) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 31 Dec
 2026 04:30:07 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE210.ent.ti.com
 (157.170.170.112) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 31 Dec 2026 04:30:07 -0600
Received: from lelv0854.itg.ti.com (lelv0854.itg.ti.com [10.181.64.140])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BVAU6mt164648;
 Thu, 31 Dec 2026 04:30:06 -0600
Received: from localhost (danish-tpc.dhcp.ti.com [10.24.73.69])
 by lelv0854.itg.ti.com (8.14.7/8.14.7) with ESMTP id 6BVAU5cO017697;
 Thu, 31 Dec 2026 04:30:06 -0600
From: MD Danish Anwar <danishanwar@ti.com>
To: Tom Rini <trini@konsulko.com>, Ilias Apalodimas
 <ilias.apalodimas@linaro.org>, Vaishnav Achath <vaishnav.a@ti.com>, "Jayesh
 Choudhary" <j-choudhary@ti.com>, Marek Vasut <marek.vasut+usb@mailbox.org>,
 "MD Danish Anwar" <danishanwar@ti.com>, Bryan Brattlof <bb@ti.com>
CC: <u-boot@lists.u-boot-project.org>, <n-francis@ti.com>
Subject: [PATCH 0/2] arm: k3: Add USB mass storage host option for AM64x and
 J722S EVMs
Date: Thu, 31 Dec 2026 16:00:02 +0530
Message-ID: <20261231103004.1001610-1-danishanwar@ti.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF000264B1:EE_|MW4PR10MB6629:EE_
X-MS-Office365-Filtering-Correlation-Id: f511a8d1-83b8-402a-d4a1-08df67291515
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|82310400026|376014|261223233116899003|36860700016|23010399003|1800799024|56012099006|261009223027099003|18002099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: gQ4aQ3NTKFkVTvOwAAyGco2jydeVkFpZTtUhprmocL3bSJIiC6iKMp5ZChj1IHFodyUjLrmG1MoTmP+nfMZwhgvqKJn3ICtk9E2NX0LQLU8rFCeYlx+MykR1tpZ7IcdFYA2o/T+zvd4gh4UU87gwbbL0x6Lou1+IPnuUyPoWxJO8zOl7b++TR6qP0M1k7BGPjklk8UL+6VJpi9IKGSn21vIBMEruzdMQdUTa4MUJJKcu+4ga3HoykC+jprjWqVbejeOiCB+JaRAPGKQpYZLza5E4l75+Bk1uyY1jXJ67Polg9ZBOC+l3/ymFV3RhteNo/YrxbTy2aA0an1lTjB/lDPT5RkfLS0/OLWIEbO/ZhWz309kf+Ozr6VA9Gfj2dxlmYmiRQjD4YJz3MaHkDHYXY8O/uvuAJJ7VAOmswACD5FrGAtQcscsdBroUs5A6x0dm2mYehVMWle4uX437IgYZLTmUv9HluB1P3zOmbj1mAoOAuVUVpq34H7n8t1NDJAaILn2dGrxqtGyMp9VDqgIWSKBdlDGIG0wtqLeo6xCM4f2UyQROyCoJgdC0IF2W9yZYZL9ziR5Ff33eFVdjs7JCqteLfUc4IFTnoJTXyFXq/kp79MGtudjfxH5cc2OqBd85aCM3I2+mmi6ryA6HRkszORr08vma9V+FCl2zOJjM/+SfpQojyNAGCIog/koJ3Tp28CdEB4LVhDJr2uy9/mq5AA==
X-Forefront-Antispam-Report: CIP:198.47.23.195; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:lewvzet201.ext.ti.com; PTR:InfoDomainNonexistent;
 CAT:NONE;
 SFS:(13230040)(82310400026)(376014)(261223233116899003)(36860700016)(23010399003)(1800799024)(56012099006)(261009223027099003)(18002099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: HEI8n1v8ROYPN5/EMaOexoWeM4NKyzMhQcY7vRkxp8ecMPV301yFf83iuw5TBI/BFIwmHSRwh2azIgc1Wwck0/RnnL92ZsKJCRuTbVYsdWRKXKbpCpq5RJz+vLyOFNkOwet7SQFm0Ewp/RtcmMy6IfrXlFMcOysIqbGVlndhqukgXLheL7mAtcLVTkSXljcTyWfxJAGt/FwDIn6Vuvj7naFKghxbbD4zti0Y7fsZECdXleBgVujyWBL3XeemQRc8eLOUDhB0U8spcx6WBeSa9t0q48tA3p7xtjj+uYj08dYbwSoD5pEhUUfKnwSnUGiX6hsh4Yrwbzj4s9tIW1Q4Oo+CE7I0pAswsgcYgmTcp8SkqE4DuOtxi/5FkRm96Pq/ejAa3W3HG+4zl1Lwa3n1koXvJLxbQwC/axeBvKxzSTIo11GrUm92kS8i/Pqqz+Zw
X-Exchange-RoutingPolicyChecked: OJ2yl/OzAs9OgpjmEi4ZIBZ7Or0D1aYmDa3Efv2ynrWcqTW8zF5ZdtpcclOSpZkQzBPhj2nqUa8R+T39E/vLIAcQrQat3JAhI4pRuw8Q5KwD1hA6uzh2Jo92VmCVebjuzq5vZuga4swOJ9XpVwnHthazTYay9eOg3wJnJIhKwfWsDT4IHNTB1MQWrnLroHpa614Z12b7gz6tGWabvbNp6jT4WalaBr+6lvyZ3fT3R7fY32ESZ1Xd/lHdIHjbCEyAMDgEosbopjbdRazgq2ycbk6YxHqjZOG7kM3il4ezQCDih1IkeGFptlpd+obheVmew1FSmIqyIitFw4b6Ec81Zg==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 31 Dec 2026 10:30:25.3587 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f511a8d1-83b8-402a-d4a1-08df67291515
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.23.195];
 Helo=[lewvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BY1PEPF000264B1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6629
X-Authority-Analysis: v=2.4 cv=EpxHPicA c=1 sm=1 tr=0 ts=6b362ecb cx=c_pps
 a=f2s2IY/meXrRFjAxVkB89g==:117 a=f+v6EHfkeJbVwR46tk4DMg==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=gO1vWkAQAl3rybz1DQOp:22 a=aT6LNL2NHku4eWkeZR0A:9
X-Proofpoint-ORIG-GUID: dsXUzdKJJ61pG7AzBWDuzx1zR1FUhxH_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX5jdgZESQRfii
 yBfmsCWbmEu5pgDuOkl6gVAYmgcDuDYZXfhNCuQSoUupxZJcC2eDWqVgSapCmiByWpupHuD3UNT
 ZDZ+TuYbyVFCUx+WW86KvHclIiVb0ao=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0MSBTYWx0ZWRfX4kisDruhmxdQ
 s+FGxrhubsoturZGlEawgbWpnJkBK1y6UrEpJisJbNA+TDnUnzONLDZ9QjcOU04LJpPXDIvnzuQ
 3xxTxYhzr1TrGfpHukAM/7hvMcgLWsy5HcEVYrKETXIlYddyDtNB3bN9sMZNZP7KIZVSJQ2P40W
 vhEPo5GiniAajQ1SgHyuUu1e7lL+9WksMFxWl1Rnff5InUmbnvwIAovKLCCL9g1WXNEk0DahGIT
 b5h8vtnR4OMBC2lw861rYLXfndd3d3qYV5ufvtnK0HsI6gcxyoC7rMUeDA4+qY/VgHcBlqdMrww
 Q6CyiIh9wJvvmTWff/06baJseK+4vh+onvseis3EG6hUK4qWNUtX1lCKpbS1C85fDRLiiXe95Y3
 DyH7rJA5rosD1IDTlnFaifJmEr6J4SN5FJmBIWJ15UjRr0dul1ILr56YSknt0sE/PJFxC/igJ6B
 riiyX7psxtQdgleDOhQ==
X-Proofpoint-GUID: dsXUzdKJJ61pG7AzBWDuzx1zR1FUhxH_
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12011
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 clxscore=1011 spamscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310041
X-Mailman-Approved-At: Thu, 31 Dec 2026 13:49:48 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These patches add a Kconfig option for the AM64x and J722S EVMs that
puts USB0 into host mode in U-Boot, so a USB mass storage device such
as a pen drive can be read from U-Boot. The option is off by default;
default builds keep the existing device tree mode.

Each board gets:
  - a CONFIG_*_EVM_USB_MSC option that selects USB host, USB storage
    and FAT support, and sets usb0 to dr_mode = "host" in the U-Boot DT
  - a defconfig that includes the base EVM A53 defconfig and enables
    the option

Testing
-------

Tested on AM642 EVM (rev D, HS-FS) and J722S EVM (SR1.0, HS-FS), using
a USB pen drive plugged into USB0 port. Both boards were booted from
UART with the tiboot3/tispl/u-boot.img built from the defconfigs in this
series. Logs from the test  "USB storage device detection in uboot" test
are excerpted below.

AM642 EVM, U-Boot 2027.01-rc5-00975-g7f642e191223:

    => usb reset
    resetting USB...
    USB XHCI 1.00
    Bus usb@f400000: 2 USB Device(s) found
    scanning usb for storage devices... 1 Storage Device(s) found
    => usb storage
    Device 0: Vendor: Kingston Rev: PMAP Prod: DataTraveler 3.0
    Type: Removable Hard Disk
    Capacity: 59136.0 MB = 57.7 GB (121110528 x 512)
    => usb tree
    USB device tree:
    1
    Hub (5 Gb/s, 0mA)
    |
    U-Boot XHCI Host Controller
    |
    |+-2
    Mass Storage (480 Mb/s, 300mA)
    Kingston DataTraveler 3.0 C87F54C69D25E951A9055C14

J722S EVM, U-Boot 2027.01-rc5-00975-g7f642e191223:

    => usb reset
    resetting USB...
    USB XHCI 1.10
    Bus usb@31000000: 2 USB Device(s) found
    scanning usb for storage devices... 1 Storage Device(s) found
    => usb storage
    Device 0: Vendor: Kingston Rev: PMAP Prod: DataTraveler 3.0
    Type: Removable Hard Disk
    Capacity: 59136.0 MB = 57.7 GB (121110528 x 512)
    => usb tree
    USB device tree:
    1
    Hub (5 Gb/s, 0mA)
    |
    U-Boot XHCI Host Controller
    |
    |+-2
    Mass Storage (480 Mb/s, 300mA)
    Kingston DataTraveler 3.0 9DB2C910CA10E8B1491207A9

MD Danish Anwar (2):
  arm: k3: am64x: Add AM642_EVM_USB_MSC to use USB0 as host in U-Boot
  arm: k3: j722s: Add J722S_EVM_USB_MSC to use USB0 as host in U-Boot

 arch/arm/dts/k3-am642-evm-u-boot.dtsi  |  6 +++++-
 arch/arm/dts/k3-j722s-evm-u-boot.dtsi  | 19 +++++++++++++++++++
 arch/arm/mach-k3/am64x/Kconfig         | 15 +++++++++++++++
 arch/arm/mach-k3/j722s/Kconfig         | 15 +++++++++++++++
 configs/am64x_evm_a53_usbmsc_defconfig |  3 +++
 configs/j722s_evm_a53_usbmsc_defconfig |  3 +++
 6 files changed, 60 insertions(+), 1 deletion(-)
 create mode 100644 configs/am64x_evm_a53_usbmsc_defconfig
 create mode 100644 configs/j722s_evm_a53_usbmsc_defconfig


base-commit: 4e1287c78c94482dd492405e7cce71df8aeeafde
-- 
2.34.1

