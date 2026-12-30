Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51A6606A335
	for <u-boot@archiver.kernel.org>; Wed, 30 Dec 2026 05:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=mUXIyp2a;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=oiKr4iZ6;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VYyq6cBa
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2A220404C8;
	Wed, 30 Dec 2026 05:54:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GSQLV3lJwWtC; Wed, 30 Dec 2026 05:54:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 83AE540396
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798610053;
	b=iPEBLBbeMs4pPo/yrHpflzht1YIXPGycpuaIqizD+rjgH4p2GvfY0+WzDNRAEJXE9uWI
	 onJM1zbU9wx1J+B2SYs7eQF9zgLRQCL+UKcp9jczpWA0WTEydKgZ3oaGOgIREkXp5WLkh
	 w4CUYDogKwcDHsckppHxteYxW92zHx6EBn1Xb00b+feJqtSkqeZpMWKkWSY1To1yu/tOt
	 pAPXbOguCe7mzEjl1gpcjgi+leKse9nE/mb4MNgkS50cy1kysmRBiSk5Rnx5q0zeL92Q/
	 ui10v0Ev5/Ei8ptDP+H3MatOxFIdU/wlYmxXPUdtln/aWifHtFHfbWVsc2lJFgJaNug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798610053;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Received:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=dZNqLQedxN+oZc2VS+klir/E41MpbV/94ElXmHxlVGg=;
	b=Emug/WHP0W2cTd18kD9bEmN71gyl4HYrHAlf6yeYV2yMujXQJnNYveyBUFXdUOLZG1S5
	 9alKGNqUPxK2F7kvo70EYvFbucoXh6pcxFsqJUknIuBbzeDnPyfBVRYa/Te9o4n2i+V0h
	 zNCqW4KAIsyR3FElJclxy9gH2QXLyYOxeSas4FsNl5Kszlc00gRGwP9HILbqt68TJurrh
	 ak/FW/7ok4b5ONjEgrVQR9bD/SiECyThXFmzHcGAz096A5eKPTqtFK2eZmJdYBm2j9nqD
	 Nq3PZFQLKc5HXsUD14mnvZ6qGj8q8ch3JghCMni1opzUkb2D1S2bbPnzcg5HzknfO6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=oiKr4iZ6;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=VYyq6cBa;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798610053;
	bh=dZNqLQedxN+oZc2VS+klir/E41MpbV/94ElXmHxlVGg=;
	h=From:To:CC:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mUXIyp2aUH0cZrTmPqYuIkZq/PZ2HZjewGd32AImXvzDbzjZ+0HkcPq64H/j+dLxA
	 iGzZ073wcCKctDJpiG0a3sP1+j0LmZFCbqkUtqsqsn1hVFk56Fj2XjqjWrFXw44oCX
	 VfzWzpkYEgt4S9i6Ww4tohanE+0MwkBz8elfBi65hmx1F8U10hxwLc4jn/2jRQBfnY
	 mgwN/atjiaDXQ1HnwHc4A6LTeatLEo2aeuI3FbnRkmEckGfsVksujZIet+f59bBQmu
	 M3jVg/Xl402PRJb15nvP91aNcQp5nGOU8aVnsQI+q5uFBz7OpKbCuPxqHvOlWyonQR
	 QukhlJVYxv7dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 83AE540396;
	Wed, 30 Dec 2026 05:54:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4268C106
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3409940396
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rYMNrE1syR4e for <u-boot@lists.u-boot-project.org>;
 Wed, 30 Dec 2026 05:54:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 30BBC402BC
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.154.28
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.154.28;
 helo=mx0b-0002e601.pphosted.com; envelope-from=a-garg7@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=oiKr4iZ6; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=VYyq6cBa
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com
 [148.163.154.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 30BBC402BC
 for <u-boot@lists.u-boot-project.org>; Wed, 30 Dec 2026 05:54:09 +0000 (UTC)
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
 by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BU2SRVP2467326; Tue, 29 Dec 2026 23:53:58 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=dZNqLQedxN+oZc2VS+klir/E41MpbV/94ElXmHxlV
 Gg=; b=oiKr4iZ6cO1j1Lmu/IsOQidOHEE2FJhHDcCudwvFbS72cJIxdTwWmACpT
 WO3oWIuk2lpkPpxUNeZBUJygnv012iv7DwD4vHaYK8vvuxcuVR+PA/CpyHYLaAlV
 CQArVB2na1H9x6BQ42Ska1shUdqS4p05H8G4E3Ums8gspRNUtWwLbwDw6J9kST0p
 vSzkY/AUuoe2bYOWh1gS0FrRmvROdzoftvr09RItp6zzSEIAz7S+t7vZrfVco3hf
 hz9nWibYs+ROiwSPWXazuCgf0T47JyzXc+nJGaBI4qk1l86qBqWa7+XMCkGwT0TZ
 eB6b1XPSKseE3+ce2/tdMfCNHouQw==
Received: from bn8pr05cu002.outbound.protection.outlook.com
 (mail-eastus2azon11011061.outbound.protection.outlook.com [52.101.57.61])
 by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jvs6wrp0m-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Tue, 29 Dec 2026 23:53:58 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dZNqLQedxN+oZc2VS+klir/E41MpbV/94ElXmHxlVGg=;
 b=VYyq6cBaWJjSPNKwLa8hfIvCnxVqPtFZXEJc5R8l7MfxioU/MxWVniqSgDccKZugZuRq86anxuX5gNQtUK75cOoVbpzHXIzP/Fbd+AqGhuITEXDeI3WmHqk5PssjT0yi9krPGFMFmFclbwvcTPGLzAjBPOVWWITubQ9uwLemWcs=
Received: from BLAPR03CA0146.namprd03.prod.outlook.com (2603:10b6:208:32e::31)
 by SJ5PPF1849371D1.namprd10.prod.outlook.com
 (2603:10b6:a0f:fc02::78e) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 05:53:54 +0000
Received: from BN3PEPF00022BBA.namprd04.prod.outlook.com
 (2603:10b6:208:32e:cafe::ad) by BLAPR03CA0146.outlook.office365.com
 (2603:10b6:208:32e::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.14 via Frontend Transport; Wed,
 30 Dec 2026 05:53:53 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BN3PEPF00022BBA.mail.protection.outlook.com (10.167.248.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8 via Frontend Transport; Wed, 30 Dec 2026 05:53:52 +0000
Received: from DFLE200.ent.ti.com (10.64.6.58) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:53:14 -0600
Received: from DFLE208.ent.ti.com (10.64.6.66) by DFLE200.ent.ti.com
 (10.64.6.58) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 29 Dec
 2026 23:53:14 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE208.ent.ti.com
 (10.64.6.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 29 Dec 2026 23:53:14 -0600
Received: from a0507033-hp.dhcp.ti.com (a0507033-hp.dhcp.ti.com [10.24.68.129])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BU5qpkp2082048;
 Tue, 29 Dec 2026 23:53:08 -0600
From: Aksh Garg <a-garg7@ti.com>
To: <trini@konsulko.com>, <lukma@nabladev.com>, <mkorpershoek@kernel.org>,
 <vigneshr@ti.com>, <m-chawdhry@ti.com>, <ccaione@baylibre.com>,
 <michal.simek@amd.com>, <Michael.Srba@seznam.cz>,
 <james.hilliard1@gmail.com>, <neil.armstrong@linaro.org>,
 <quentin.schulz@cherry.de>, <marek.vasut+renesas@mailbox.org>,
 <visitorckw@gmail.com>, <anshul@vominov.com>,
 <padmarao.begari@amd.com>, <daniel@makrotopia.org>
CC: <u-boot@lists.u-boot-project.org>, <danishanwar@ti.com>,
 <s-vadapalli@ti.com>, <a-garg7@ti.com>
Subject: [PATCH v2 3/6] dfu: Unify PCI DFU implementation for SPL and U-Boot
 proper
Date: Wed, 30 Dec 2026 11:22:47 +0530
Message-ID: <20261230055250.948122-4-a-garg7@ti.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230055250.948122-1-a-garg7@ti.com>
References: <20261230055250.948122-1-a-garg7@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BBA:EE_|SJ5PPF1849371D1:EE_
X-MS-Office365-Filtering-Correlation-Id: 3275d1a7-bf23-424d-336e-08df66394848
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|7416014|23010399003|1800799024|36860700016|376014|82310400026|261223233116899003|22082099003|18002099003|921020|261028144727099003|10067099003|261021121427099003|261021123027099003|261022105027099003|261022115727099003|261026121527099003|261009223027099003|261026140227099003|261022075727099003|261102123227099003|6133799003|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: PKjDHXsw9XQv9hfN93XAJN9Iyj/45gBYAkKndSK8iNAdLMY8/hSF8bBdu7DbCUIZVGeE7EJFBMN7odz5peDtRTyRCfpuPf7ZKcDfmLWiPm9CGN8LzNs9lSBXCyABquDOuR7vAd9WS+kGaoanHqsT5oJcR/9JR/bxaIyGAJK8V+6SKohYXORm2JNfZ6/PJjZ3buHgG+O5YZyX2/oQmhF7p/+IQui6s7sx/EJFkpVunJnpeQk3NiE3xzpriFUeINhAFqZvmcGZgXBvszIg52hRdSMG4PAMn8vClJJieHG2qaylRDuKaCJxpFDJg0mAjpB/CSfcViTcxi9js3RhFvoZkEGSu5ZwVLea/P9/SQG+Rlz/zk5Kwu7LoKdNnhTsqOfbFLguyMYR7o9NqPk/jM7a8RMdXtp6jLnxqA12qaOqxjNqz25SJwpU4mx3ao+E8+IOUjpV5W1zj66wL5177/d6PPdEtWMqT065U61LgoqxJZ9UJfoDBECbDubyneVKGvnSLTA6s9/o0rCjRcdDeIxPlVXcO+PYEYf2zoRxMh13pXUfsv2XNB5alB70MzseRHkIvbJI+VODftWWrCKgx8BwGOakB0LNr6ilOrtJTFCDXrWq9juDl9nHdzSB7HXDS3s5COu3wSmI8fHaLErOCMw2wec8GsWJG/i8Go+zKjOfsjLRXF+hEXBwb5uc7BlD/PFx4LKS3Xb70AUaFgKTn67x4KA1Hjqa0YXpPBF9ChFE0K5fr+BXO/4dxu93cnteZqJL
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(7416014)(23010399003)(1800799024)(36860700016)(376014)(82310400026)(261223233116899003)(22082099003)(18002099003)(921020)(261028144727099003)(10067099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022115727099003)(261026121527099003)(261009223027099003)(261026140227099003)(261022075727099003)(261102123227099003)(6133799003)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: iT17qJ8+xKcrnv73TXktWQMNbR6Wz6fuulmTg5Ax2q1PzJpDeABdfGcfDngmlaalgyr8a34c2XBa4QiTWJcbQQczQLEMbcIGnTP7JJGNrTt56gqd0/oInbEPwy5g1UGC4NOZKzrVZs5fc6kJi4aITL1elOktZ49/tHwHiU7okjyJ/PUO+mcO9iHvDU1B9fgLHak+o/i5HxXHt8s0TeQpiHvete5Kf+QA0BLQ0lWIBLRX1+jcmr3U5Ge7Uf08gojTnHV6zBhyCuIo5fzrPVRw5vl9zaH3gqEzljG83rJNpZJ2YekeDBeMKr8FKKVwEiGaRApddDYL9gIgwrbwzlK8gpPwJGmoUAVGpRV0KTFn3lBT8IKROn78xLGrqetB4sFC0b0GwKTywJzU8wxXwyCkEHgxxOnmRmJ8JsEKVtz4ARGf691a/Zop+H60RypvApP8
X-Exchange-RoutingPolicyChecked: PcQVdHEamw3lFkjJmegEW+s0nF056cEM9ZIoCEyQrvlSwKJFQpvYscR5P3VN5ETo9/uhjGTicH7YsGbBnB38+XmyaVd4DOhNI8QGCyh0cjHWI3+ZNOKugQCbC/ijuFtSX4oW7aW784Kw7KLIjnvNklu0fbfhYIH01tMdejoVn/Ld0+BLdlK0A2CI1EZ5SCO1Nn2dmhy2BoC52RjEBPoAreOj/CQTpa89V8ej4WZzeDjf4/7hAK8jWzSJGCHHSHgqzhr3Go/I0Lt3OsDzO5VjlJ41xoQJn3R2ONsWJBR4QTRSRqun7/c/PAYhZZL+LUa7ECk5WZZkSm+15qh7Qp/39A==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:53:52.0641 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3275d1a7-bf23-424d-336e-08df66394848
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN3PEPF00022BBA.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF1849371D1
X-Authority-Analysis: v=2.4 cv=efuo7LEH c=1 sm=1 tr=0 ts=6b349c76 cx=c_pps
 a=w38J/P5V5yn3hHxCpGhwCA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=sozttTNsAAAA:8 a=wm0Tohdgc7CaOUkK074A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfX5O1a3/yfjxQw
 vbtNiZBGiW5a4WwJgCfZ/dyOw1ixq519zLrNFShx0+B+9a0TvnSeeb2ou7bGwL6+Q65geLgsNBv
 7lc/vYK9bnJhGvpX81TnoD02Em2vBls=
X-Proofpoint-ORIG-GUID: 74F3aLPGkjqnkHmUkAWUGqAf6sIsiY3S
X-Proofpoint-GUID: 74F3aLPGkjqnkHmUkAWUGqAf6sIsiY3S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMyBTYWx0ZWRfXyv3SF9fGebAV
 TcGBTjLXjUO2ALBmunT2+gnJqebo51tL+9+I0L2xa2jVODzywcGCunWW6af8yNMUi9sI6H8bPzd
 kaqruCVDzV9KpoxdCQ639LzR0C9R6vOnsJhRotUHNKnLCSAaBtsgZJ39bSm0sTTJ91+GgEzuctl
 N5KGLX54xE0fwOdWlIhprplsNViOjXIDR9e0EGwWiVb71eBKg6es8Qb14NVMDsyKh4bYmNsdadE
 gpfBhM5+1sJqH+Amiu5lBHNVHzQ6CMkrc8wED4xiMeEDlrDxMbMCPMdFgftTKOztOb7l5+aI1Lc
 LTDxcl1IVkRkVl9LLcNe1CLiNVSbQCexQc3D4KeVH+UTFWzAkKZW6KPtYhiZvsKstwj/Qsxt40C
 Q75jZ3mT72mpX0hl2joYfH0i0zNcQuZgQcZwzqNzDWjDgz6grZtupIYAht6ooBPMm0k/jfeLwxa
 rULh+vWhs/EoO7aUBhg==
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=12010
 signatures=596817
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 phishscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300023
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, PCI DFU implementation has separate, duplicated code paths for
SPL and U-Boot proper, as well as phase-specific configurations scattered
across common/spl/Kconfig and drivers/dfu/Kconfig.

Refactor PCI DFU to follow the unified code approach for SPL and U-Boot
proper stage, where a single implementation handles both stage builds.
This reduces code duplication, improves maintainability, and aligns the
PCI DFU code with established patterns of the USB DFU subsystem.

Signed-off-by: Aksh Garg <a-garg7@ti.com>
---
 cmd/dfu.c                        | 87 +----------------------------
 common/dfu.c                     | 95 ++++++++++++++++++++++++++++++--
 common/spl/Kconfig               | 47 ----------------
 common/spl/spl_dfu.c             | 70 ++++-------------------
 common/spl/spl_ram.c             |  5 --
 configs/am64x_evm_a53_defconfig  |  9 ++-
 configs/am64x_evm_r5_defconfig   |  9 ++-
 configs/j784s4_evm_a72_defconfig |  9 ++-
 configs/j784s4_evm_r5_defconfig  |  9 ++-
 drivers/dfu/Kconfig              |  7 +--
 include/dfu.h                    |  5 +-
 include/spl.h                    |  5 +-
 12 files changed, 127 insertions(+), 230 deletions(-)

diff --git a/cmd/dfu.c b/cmd/dfu.c
index 5f8414429ce3..7ae7d2cf5593 100644
--- a/cmd/dfu.c
+++ b/cmd/dfu.c
@@ -17,88 +17,6 @@
 #include <g_dnl.h>
 #include <usb.h>
 #include <net.h>
-#include <cpu_func.h>
-
-#ifdef CONFIG_PCI_DFU
-
-#define ALT_NAME_STRING_SIZE	64
-#define ALT_IMG_SIZE		4
-#define MAGIC_WORD_SIZE		4
-#define PCI_DFU_CTRL_SIZE	(ALT_NAME_STRING_SIZE + \
-				 ALT_IMG_SIZE + \
-				 MAGIC_WORD_SIZE)
-
-static int pci_dfu_transfer(void)
-{
-	void *addr = (void *)CONFIG_PCI_DFU_SPL_LOAD_FIT_ADDRESS;
-	u32 magic_word_offset, image_size_offset, magic_word;
-	char *alt_name;
-	int ret;
-
-	alt_name = (char *)(addr + CONFIG_PCI_DFU_BAR_SIZE - PCI_DFU_CTRL_SIZE);
-	magic_word = CONFIG_PCI_DFU_MAGIC_WORD;
-	magic_word_offset = CONFIG_PCI_DFU_BAR_SIZE - MAGIC_WORD_SIZE;
-	image_size_offset = magic_word_offset - ALT_IMG_SIZE;
-
-#ifdef CONFIG_DFU_TIMEOUT
-	unsigned long start_time = get_timer(0);
-	unsigned long wait_time = dfu_get_timeout();
-#endif
-
-	while (1) {
-		struct dfu_entity *dfu;
-		u32 size;
-		int alt;
-
-		memset(alt_name, 0, ALT_NAME_STRING_SIZE);
-		(*(u32 *)(addr + magic_word_offset)) = 0;
-		flush_dcache_all();
-
-		while (1) {
-			if (*(u32 *)(addr + magic_word_offset) == magic_word)
-				break;
-			invalidate_dcache_all();
-			if (ctrlc())
-				return 0;
-
-#ifdef CONFIG_DFU_TIMEOUT
-			if (wait_time && get_timer(start_time) > wait_time) {
-				printf("Inactivity timeout, abort PCI DFU\n");
-				return 0;
-			}
-#endif
-		}
-
-		alt = dfu_get_alt(alt_name);
-		if (alt < 0) {
-			printf("PCI DFU: unknown alt '%s'\n", alt_name);
-			return -ENODEV;
-		}
-
-		dfu = dfu_get_entity(alt);
-		if (!dfu) {
-			printf("PCI DFU: entity not found for alt %d\n", alt);
-			return -ENODEV;
-		}
-
-		size = *(u32 *)(addr + image_size_offset);
-		if (!size || size > CONFIG_PCI_DFU_BAR_SIZE - PCI_DFU_CTRL_SIZE) {
-			printf("PCI DFU: invalid image size %u for '%s'\n",
-			       size, alt_name);
-			return -EINVAL;
-		}
-
-		ret = dfu_write_from_mem_addr(dfu, (void *)addr, (int)size);
-		if (ret) {
-			printf("PCI DFU: write failed for '%s': %d\n",
-			       alt_name, ret);
-			return ret;
-		}
-
-		printf("PCI DFU: write for '%s' complete\n", alt_name);
-	}
-}
-#endif /* CONFIG_PCI_DFU */
 
 static int do_dfu(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 {
@@ -172,10 +90,7 @@ static int do_dfu(struct cmd_tbl *cmdtp, int flag, int argc, char *const argv[])
 	if (!strcmp(argv[1], "pci")) {
 		int controller_index = simple_strtoul(argv[2], NULL, 0);
 
-		ret = pci_dfu_setup(controller_index);
-		if (ret)
-			goto done;
-		ret = pci_dfu_transfer();
+		ret = pci_dfu_transfer(controller_index, false);
 		goto done;
 	}
 #endif
diff --git a/common/dfu.c b/common/dfu.c
index cc297da14bb1..2642ec7e05a9 100644
--- a/common/dfu.c
+++ b/common/dfu.c
@@ -22,6 +22,7 @@
 #include <linux/kconfig.h>
 #include <dm/uclass.h>
 #include <pci_ep.h>
+#include <cpu_func.h>
 
 #ifdef CONFIG_DFU_OVER_USB
 int run_usb_dnl_gadget(int usbctrl_index, char *usb_dnl_gadget)
@@ -125,7 +126,14 @@ err_detach:
 #endif /* CONFIG_DFU_OVER_USB */
 
 #if CONFIG_IS_ENABLED(PCI_DFU)
-int pci_dfu_setup(int controller_index)
+
+#define DFU_IMAGE_SIZE_LEN	4
+#define MAGIC_WORD_SIZE		4
+#define PCI_DFU_CTRL_SIZE	(DFU_NAME_SIZE + \
+				 DFU_IMAGE_SIZE_LEN + \
+				 MAGIC_WORD_SIZE)
+
+static int pci_dfu_setup(int controller_index)
 {
 	struct pci_ep_header hdr = {};
 	struct pci_bar bar = {};
@@ -138,8 +146,8 @@ int pci_dfu_setup(int controller_index)
 		return -ENODEV;
 	}
 
-	hdr.vendorid = CONFIG_VAL(PCI_DFU_VENDOR_ID);
-	hdr.deviceid = CONFIG_VAL(PCI_DFU_DEVICE_ID);
+	hdr.vendorid = CONFIG_PCI_DFU_VENDOR_ID;
+	hdr.deviceid = CONFIG_PCI_DFU_DEVICE_ID;
 	hdr.baseclass_code = PCI_BASE_CLASS_MEMORY;
 	hdr.subclass_code = PCI_CLASS_MEMORY_RAM & 0xff;
 
@@ -150,12 +158,12 @@ int pci_dfu_setup(int controller_index)
 	}
 
 	bar.barno = BAR_0;
-	bar.phys_addr = (phys_addr_t)CONFIG_VAL(PCI_DFU_SPL_LOAD_FIT_ADDRESS);
+	bar.phys_addr = (phys_addr_t)CONFIG_PCI_DFU_BAR_ADDRESS;
 	bar.flags = PCI_BASE_ADDRESS_SPACE_MEMORY |
 		    PCI_BASE_ADDRESS_MEM_TYPE_32  |
 		    PCI_BASE_ADDRESS_MEM_PREFETCH;
 
-	bar.size = CONFIG_VAL(PCI_DFU_BAR_SIZE);
+	bar.size = CONFIG_PCI_DFU_BAR_SIZE;
 
 	ret = pci_ep_set_bar(dev, 0, &bar);
 	if (ret) {
@@ -171,4 +179,81 @@ int pci_dfu_setup(int controller_index)
 
 	return 0;
 }
+
+int pci_dfu_transfer(int controller_index, bool is_spl)
+{
+	void *addr = (void *)CONFIG_PCI_DFU_BAR_ADDRESS;
+	u32 magic_word_offset, image_size_offset, magic_word;
+	char *alt_name;
+	int ret;
+
+	ret = pci_dfu_setup(controller_index);
+	if (ret)
+		return ret;
+
+	alt_name = (char *)(addr + CONFIG_PCI_DFU_BAR_SIZE - PCI_DFU_CTRL_SIZE);
+	magic_word = CONFIG_PCI_DFU_MAGIC_WORD;
+	magic_word_offset = CONFIG_PCI_DFU_BAR_SIZE - MAGIC_WORD_SIZE;
+	image_size_offset = magic_word_offset - DFU_IMAGE_SIZE_LEN;
+
+#ifdef CONFIG_DFU_TIMEOUT
+	unsigned long start_time = get_timer(0);
+	unsigned long wait_time = dfu_get_timeout();
+#endif
+
+	do {
+		struct dfu_entity *dfu;
+		u32 size;
+		int alt;
+
+		memset(alt_name, 0, DFU_NAME_SIZE);
+		(*(u32 *)(addr + magic_word_offset)) = 0;
+		flush_dcache_all();
+
+		while (1) {
+			if (*(u32 *)(addr + magic_word_offset) == magic_word)
+				break;
+			invalidate_dcache_all();
+			if (ctrlc())
+				return 0;
+
+#ifdef CONFIG_DFU_TIMEOUT
+			if (wait_time && get_timer(start_time) > wait_time) {
+				pr_debug("Inactivity timeout, abort PCI DFU\n");
+				return 0;
+			}
+#endif
+		}
+
+		alt = dfu_get_alt(alt_name);
+		if (alt < 0) {
+			pr_err("Unknown alt '%s'\n", alt_name);
+			return -ENODEV;
+		}
+
+		dfu = dfu_get_entity(alt);
+		if (!dfu) {
+			pr_err("Entity not found for alt %d\n", alt);
+			return -ENODEV;
+		}
+
+		size = *(u32 *)(addr + image_size_offset);
+		if (!size || size > CONFIG_PCI_DFU_BAR_SIZE - PCI_DFU_CTRL_SIZE) {
+			pr_err("Invalid image size %u for '%s'\n",
+			       size, alt_name);
+			return -EINVAL;
+		}
+
+		ret = dfu_write_from_mem_addr(dfu, (void *)addr, (int)size);
+		if (ret) {
+			pr_err("Write failed for '%s': %d\n",
+			       alt_name, ret);
+			return ret;
+		}
+
+		pr_info("Write for '%s' complete\n", alt_name);
+	} while (!is_spl);
+
+	return ret;
+}
 #endif /* PCI_DFU */
diff --git a/common/spl/Kconfig b/common/spl/Kconfig
index 21648c09e922..477f6b7195d2 100644
--- a/common/spl/Kconfig
+++ b/common/spl/Kconfig
@@ -1426,53 +1426,6 @@ config SPL_PCI_DFU
 	  This config enables support to download bootloaders over PCIe
 	  when device is acting as an PCI endpoint.
 
-if SPL_PCI_DFU
-
-config SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS
-	hex "Address to load FIT image when booting via DFU over PCIe"
-	help
-	  Specify the load address of the fit image that will be loaded
-	  by SPL via DFU over PCIe.
-
-config SPL_PCI_DFU_BAR_SIZE
-	hex "BAR size to advertise for PCIe DFU"
-	default 0x800000
-	help
-	  This config sets the size of BAR to be advertised to the Root
-	  Complex. The size should be large enough to fit the FIT image
-	  being downloaded via DFU over PCIe.
-
-config SPL_PCI_DFU_MAGIC_WORD
-	hex "Completion magic word for PCIe DFU boot"
-	default 0xdeadbeef
-	help
-	  Specify the magic word which will be written to a specific
-	  address to signal the completion of transfer of FIT image
-	  when using DFU over PCIe to download the image. Size of magic
-	  word should be 32-bit.
-
-config SPL_PCI_DFU_VENDOR_ID
-	hex "PCI Vendor ID for PCI endpoint"
-	help
-	  PCI Vendor ID for endpoint device for DFU over PCIe. This should
-	  be set to your assigned 16-bit PCI Vendor ID.
-
-config SPL_PCI_DFU_DEVICE_ID
-	hex "PCI Vendor ID for PCI endpoint"
-	help
-	  A 16-bit PCI Vendor ID for endpoint device for DFU over PCIe.
-
-config SPL_PCI_DFU_BOOT_PHASE
-	string "Current boot phase for PCI DFU boot"
-	help
-	  Specify the current boot phase when booting via DFU over PCIe.
-	  This value can be read by the root complex to determine the
-	  current boot phase. Value of this config is written to memory
-	  location (BAR_start + PCI_DFU_BAR_SIZE - 70). Max size of this
-	  config is 63 bytes.
-
-endif
-
 config SPL_REMOTEPROC
 	bool "Support REMOTEPROCS"
 	default y if (CPU_V7R && ARCH_K3)
diff --git a/common/spl/spl_dfu.c b/common/spl/spl_dfu.c
index eba88246f0f2..ca1694ca93bd 100644
--- a/common/spl/spl_dfu.c
+++ b/common/spl/spl_dfu.c
@@ -15,80 +15,34 @@
 #include <usb.h>
 #include <dfu.h>
 #include <linux/printk.h>
-#include <cpu_func.h>
-#include <linux/io.h>
 
-/*
- * Macros define size of magic word and boot phase string
- * in bytes.
- */
-#define MAGIC_WORD_SIZE 4
-#define BOOT_PHASE_STRING_SIZE 63
-
-static int run_dfu(int usb_index, char *interface, char *devstring)
+static int run_dfu(int controller_index, char *interface, char *devstring)
 {
 	int ret;
 
 	ret = dfu_init_env_entities(interface, devstring);
-	if (ret) {
-		dfu_free_entities();
+	if (ret)
+		goto exit;
+
+#ifdef CONFIG_SPL_PCI_DFU
+	if (spl_boot_device() == BOOT_DEVICE_PCIE) {
+		ret = pci_dfu_transfer(controller_index, true);
 		goto exit;
 	}
+#endif
 
-	run_usb_dnl_gadget(usb_index, "usb_dnl_dfu");
+	run_usb_dnl_gadget(controller_index, "usb_dnl_dfu");
 exit:
 	dfu_free_entities();
 	return ret;
 }
 
-#ifdef CONFIG_SPL_PCI_DFU
-static int dfu_over_pcie(void)
-{
-	u32 offset, magic_word;
-	volatile void *addr;
-	int ret;
-	char *bootphase;
-
-	ret = pci_dfu_setup(0);
-	if (ret)
-		return ret;
-
-	addr = (void *)CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS;
-	offset = CONFIG_SPL_PCI_DFU_BAR_SIZE - MAGIC_WORD_SIZE;
-
-	if (sizeof(CONFIG_SPL_PCI_DFU_BOOT_PHASE) > BOOT_PHASE_STRING_SIZE) {
-		pr_err("Not copying boot phase. String too long\n");
-	} else {
-		bootphase = (char *)(addr + CONFIG_SPL_PCI_DFU_BAR_SIZE -
-				  (BOOT_PHASE_STRING_SIZE + MAGIC_WORD_SIZE + 1));
-		strlcpy(bootphase, CONFIG_SPL_PCI_DFU_BOOT_PHASE,
-			sizeof(CONFIG_SPL_PCI_DFU_BOOT_PHASE) + 1);
-	}
-
-	addr = addr + offset;
-	magic_word = CONFIG_SPL_PCI_DFU_MAGIC_WORD;
-	(*(int *)addr) = 0;
-	flush_dcache_all();
-	for (;;) {
-		if (*(int *)addr == magic_word)
-			break;
-		invalidate_dcache_all();
-	}
-
-	return 0;
-}
-#endif
-
-int spl_dfu_cmd(int usbctrl, char *dfu_alt_info, char *interface, char *devstr)
+int spl_dfu_cmd(int controller_index, char *dfu_alt_info, char *interface,
+		char *devstr)
 {
 	char *str_env;
 	int ret;
 
-#ifdef CONFIG_SPL_PCI_DFU
-	if (spl_boot_device() == BOOT_DEVICE_PCIE)
-		return dfu_over_pcie();
-#endif
-
 	/* set default environment */
 	env_set_default(NULL, 0);
 	str_env = env_get(dfu_alt_info);
@@ -104,5 +58,5 @@ int spl_dfu_cmd(int usbctrl, char *dfu_alt_info, char *interface, char *devstr)
 	}
 
 	/* invoke dfu command */
-	return run_dfu(usbctrl, interface, devstr);
+	return run_dfu(controller_index, interface, devstr);
 }
diff --git a/common/spl/spl_ram.c b/common/spl/spl_ram.c
index 17738ef99fb0..a32d97d0974a 100644
--- a/common/spl/spl_ram.c
+++ b/common/spl/spl_ram.c
@@ -121,11 +121,6 @@ static int spl_ram_load_image(struct spl_image_info *spl_image,
 	if (IS_ENABLED(CONFIG_SPL_LOAD_FIT)) {
 		addr = IF_ENABLED_INT(CONFIG_SPL_LOAD_FIT,
 				      CONFIG_SPL_LOAD_FIT_ADDRESS);
-
-#ifdef CONFIG_SPL_PCI_DFU
-		if (spl_boot_device() == BOOT_DEVICE_PCIE)
-			addr = CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS;
-#endif
 	}
 
 	if (CONFIG_IS_ENABLED(IMAGE_PRE_LOAD)) {
diff --git a/configs/am64x_evm_a53_defconfig b/configs/am64x_evm_a53_defconfig
index 1ae26ead54d2..012c2153ddf9 100644
--- a/configs/am64x_evm_a53_defconfig
+++ b/configs/am64x_evm_a53_defconfig
@@ -60,11 +60,6 @@ CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_RAM_SUPPORT=y
 CONFIG_SPL_RAM_DEVICE=y
 CONFIG_SPL_PCI_DFU=y
-CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS=0x81000000
-CONFIG_SPL_PCI_DFU_BAR_SIZE=0x400000
-CONFIG_SPL_PCI_DFU_VENDOR_ID=0x104c
-CONFIG_SPL_PCI_DFU_DEVICE_ID=0xb010
-CONFIG_SPL_PCI_DFU_BOOT_PHASE="tispl.bin"
 # CONFIG_SPL_SPI_FLASH_TINY is not set
 CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
 CONFIG_SPL_SPI_LOAD=y
@@ -103,6 +98,10 @@ CONFIG_SPL_CLK=y
 CONFIG_SPL_CLK_CCF=y
 CONFIG_CLK_CCF=y
 CONFIG_CLK_TI_SCI=y
+CONFIG_PCI_DFU_VENDOR_ID=0x104c
+CONFIG_PCI_DFU_DEVICE_ID=0xb010
+CONFIG_PCI_DFU_BAR_ADDRESS=0x82000000
+CONFIG_PCI_DFU_BAR_SIZE=0x400000
 CONFIG_DFU_MMC=y
 CONFIG_DFU_RAM=y
 CONFIG_DFU_SF=y
diff --git a/configs/am64x_evm_r5_defconfig b/configs/am64x_evm_r5_defconfig
index 5ff5f70c0642..4b74f7ee242e 100644
--- a/configs/am64x_evm_r5_defconfig
+++ b/configs/am64x_evm_r5_defconfig
@@ -54,11 +54,6 @@ CONFIG_SPL_DM_RESET=y
 CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_RAM_DEVICE=y
 CONFIG_SPL_PCI_DFU=y
-CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS=0x80800000
-CONFIG_SPL_PCI_DFU_BAR_SIZE=0x400000
-CONFIG_SPL_PCI_DFU_VENDOR_ID=0x104c
-CONFIG_SPL_PCI_DFU_DEVICE_ID=0xb010
-CONFIG_SPL_PCI_DFU_BOOT_PHASE="tiboot3.bin"
 # CONFIG_SPL_SPI_FLASH_TINY is not set
 CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
 CONFIG_SPL_SPI_LOAD=y
@@ -90,6 +85,10 @@ CONFIG_SPL_CLK=y
 CONFIG_SPL_CLK_CCF=y
 CONFIG_CLK_CCF=y
 CONFIG_CLK_TI_SCI=y
+CONFIG_PCI_DFU_VENDOR_ID=0x104c
+CONFIG_PCI_DFU_DEVICE_ID=0xb010
+CONFIG_PCI_DFU_BAR_ADDRESS=0x82000000
+CONFIG_PCI_DFU_BAR_SIZE=0x400000
 CONFIG_DFU_MMC=y
 CONFIG_DFU_RAM=y
 CONFIG_DFU_SF=y
diff --git a/configs/j784s4_evm_a72_defconfig b/configs/j784s4_evm_a72_defconfig
index c374024b0dd9..a5bc48aaafd9 100644
--- a/configs/j784s4_evm_a72_defconfig
+++ b/configs/j784s4_evm_a72_defconfig
@@ -51,11 +51,6 @@ CONFIG_SPL_DM_RESET=y
 CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_RAM_DEVICE=y
 CONFIG_SPL_PCI_DFU=y
-CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS=0x81000000
-CONFIG_SPL_PCI_DFU_BAR_SIZE=0x400000
-CONFIG_SPL_PCI_DFU_VENDOR_ID=0x104c
-CONFIG_SPL_PCI_DFU_DEVICE_ID=0xb012
-CONFIG_SPL_PCI_DFU_BOOT_PHASE="tispl.bin"
 # CONFIG_SPL_SPI_FLASH_TINY is not set
 CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
 CONFIG_SPL_SPI_LOAD=y
@@ -87,6 +82,10 @@ CONFIG_CLK=y
 CONFIG_SPL_CLK=y
 CONFIG_CLK_CCF=y
 CONFIG_CLK_TI_SCI=y
+CONFIG_PCI_DFU_VENDOR_ID=0x104c
+CONFIG_PCI_DFU_DEVICE_ID=0xb012
+CONFIG_PCI_DFU_BAR_ADDRESS=0x82000000
+CONFIG_PCI_DFU_BAR_SIZE=0x400000
 CONFIG_DFU_MMC=y
 CONFIG_DFU_RAM=y
 CONFIG_DFU_SF=y
diff --git a/configs/j784s4_evm_r5_defconfig b/configs/j784s4_evm_r5_defconfig
index 0fb4f1cab153..543d2b25b75c 100644
--- a/configs/j784s4_evm_r5_defconfig
+++ b/configs/j784s4_evm_r5_defconfig
@@ -54,11 +54,6 @@ CONFIG_SPL_DM_RESET=y
 CONFIG_SPL_POWER_DOMAIN=y
 CONFIG_SPL_RAM_DEVICE=y
 CONFIG_SPL_PCI_DFU=y
-CONFIG_SPL_PCI_DFU_SPL_LOAD_FIT_ADDRESS=0x80800000
-CONFIG_SPL_PCI_DFU_BAR_SIZE=0x400000
-CONFIG_SPL_PCI_DFU_VENDOR_ID=0x104c
-CONFIG_SPL_PCI_DFU_DEVICE_ID=0xb012
-CONFIG_SPL_PCI_DFU_BOOT_PHASE="tiboot3.bin"
 # CONFIG_SPL_SPI_FLASH_TINY is not set
 CONFIG_SPL_SPI_FLASH_SFDP_SUPPORT=y
 CONFIG_SPL_SPI_LOAD=y
@@ -87,6 +82,10 @@ CONFIG_SPL_CLK=y
 CONFIG_SPL_CLK_CCF=y
 CONFIG_SPL_CLK_K3_PLL=y
 CONFIG_SPL_CLK_K3=y
+CONFIG_PCI_DFU_VENDOR_ID=0x104c
+CONFIG_PCI_DFU_DEVICE_ID=0xb012
+CONFIG_PCI_DFU_BAR_ADDRESS=0x82000000
+CONFIG_PCI_DFU_BAR_SIZE=0x400000
 CONFIG_SYS_DFU_DATA_BUF_SIZE=0x40000
 CONFIG_DMA_CHANNELS=y
 CONFIG_TI_K3_NAVSS_UDMA=y
diff --git a/drivers/dfu/Kconfig b/drivers/dfu/Kconfig
index b418fefc11f1..0d3a09ac55e0 100644
--- a/drivers/dfu/Kconfig
+++ b/drivers/dfu/Kconfig
@@ -21,8 +21,6 @@ config PCI_DFU
 	  This config enables support to download firmwares on the target
 	  over PCI endpoint.
 
-if PCI_DFU
-
 config PCI_DFU_VENDOR_ID
 	hex "PCI Vendor ID advertised by the PCI DFU endpoint"
 	help
@@ -41,8 +39,9 @@ config PCI_DFU_MAGIC_WORD
 	  address to signal the completion of transfer of firmware
 	  when using DFU over PCIe.
 
-config PCI_DFU_SPL_LOAD_FIT_ADDRESS
+config PCI_DFU_BAR_ADDRESS
 	hex "Physical address of the PCI DFU staging buffer"
+	default SYS_LOAD_ADDR
 	help
 	  Specify the physical address used as a staging buffer to download
 	  the firmware via DFU over PCIe.
@@ -54,8 +53,6 @@ config PCI_DFU_BAR_SIZE
 	  Size of the BAR to be advertised to the Root Complex. The size should
 	  be larger than the biggest image to be transferred via DFU over PCIe.
 
-endif # PCI_DFU
-
 config DFU_WRITE_ALT
 	bool
 
diff --git a/include/dfu.h b/include/dfu.h
index 4fbea95460ef..3ca9454e9f94 100644
--- a/include/dfu.h
+++ b/include/dfu.h
@@ -451,13 +451,14 @@ int dfu_write_from_mem_addr(struct dfu_entity *dfu, void *buf, int size);
 
 #if CONFIG_IS_ENABLED(PCI_DFU)
 /**
- * pci_dfu_setup() - configure PCI EP controller for DFU and start the link
+ * pci_dfu_transfer() - set up PCI EP controller and perform DFU transfers
  *
  * @controller_index: index of the PCI EP controller to configure
+ * @is_spl: true if the DFU transfer is for SPL, false otherwise
  *
  * Return: 0 on success, negative errno on failure
  */
-int pci_dfu_setup(int controller_index);
+int pci_dfu_transfer(int controller_index, bool is_spl);
 #endif
 
 /* Device specific */
diff --git a/include/spl.h b/include/spl.h
index 524570e86d4a..75fc0d67b8e7 100644
--- a/include/spl.h
+++ b/include/spl.h
@@ -1008,12 +1008,13 @@ bool spl_was_boot_source(void);
 
 /**
  * spl_dfu_cmd- run dfu command with chosen mmc device interface
- * @param usb_index - usb controller number
+ * @param controller_index - usb/pci controller number
  * @param mmc_dev -  mmc device nubmer
  *
  * Return: 0 on success, otherwise error code
  */
-int spl_dfu_cmd(int usbctrl, char *dfu_alt_info, char *interface, char *devstr);
+int spl_dfu_cmd(int controller_index, char *dfu_alt_info, char *interface,
+		char *devstr);
 
 /**
  * spl_ram_load_fit() - Load a FIT from a RAM buffer
-- 
2.34.1

