Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F273606A31D
	for <u-boot@archiver.kernel.org>; Mon,  7 Dec 2026 10:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=c2APogCA;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DcF0UUz4;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=acQdl/aP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DBEF940699;
	Mon,  7 Dec 2026 10:32:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TaM3_VLYMXKq; Mon,  7 Dec 2026 10:32:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A5D1040661
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796639571;
	b=XcXPl1347RX3ilgu0Y3TrfEFMfXWih9rApHLgJHjCphCyibGYkx96y0c2rWez+AzI9hi
	 GdwdUskGY3AYFCvtrQIiEZTCToVt0d2mQP7U+5c5fZiF5CpYqq/vmAgGLpdm4Dhd08hbn
	 Eyd/fj3IlRyu4mbOsnhYKrPfcAEyUuYpAJ+RZHuR45OYvB8vL/3h1SDfYR9VVxe7oBS+M
	 oJvtbXnngtj+7WP7uZ2lNe4XFwLafQ1Z3/9T2AgLWdT1w7VpCN2aDINaywPgnE+FBUk3d
	 9wPShUwobgCxB+KrNUQuPi8WAUgf7fJL3m/+N0F98EFYT7Q1+ys+kGQq1XE8Zj4b2ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796639571;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=01Gu2aA2IiANiDjrJEHtsPqy8AlaFZoG+GiaRUZNBwQ=;
	b=QG3WZSYbD6qSWhIpcr4YpY6FXucuwnIVmw5MccTmv9/gvFR4TctSSTzb0VnOdlRRtJLX
	 LlKO0gIjP2qVLrYSEgPijXsHK6QgvmMmYVIC4u2kkv8kMfWxVEBdLDm1I4WG0aILjld6Q
	 Alisx53GJ3fcN0YLQKxWT+V8yTooWLpehqvgAeLkD9z0g4gp2HM8JQG3zPZ7XwW3OGegy
	 A056i41pkOIkS7DG02x5ZLzJUHbD/lQL50dQwwDw7jdKUTv9JfT9o/ZQIkWnOGHCfe+Rd
	 FNen+PS9Q7wKIccbxLdVxLA5teLoRpPSPgKEWmhD1dnLIsfo3he7BAMwb8XsHt3BZ9g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796639571;
	bh=01Gu2aA2IiANiDjrJEHtsPqy8AlaFZoG+GiaRUZNBwQ=;
	h=Date:Subject:To:CC:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=c2APogCAB96xgAo9VmPob4YCPj+mePKLwVSFkEzbLD8tAP2SksVt4G2Ft/VrAd684
	 8q//AXU5wCf9SHd/JASLJ18ze653ddqWxt06WxRiBLXtubbz2ggffdX4O2id51AE1g
	 5dXsBay4/HVpGqdJS2rgtUaybF5PYblD5S3plsCzoZcaGblB295WXE8jbkZG4r+oPI
	 dQqEDOxixt9tFKTrlUsAqcuEESPXYKUo9A5fl0XMW0MzMqkShCHkecOTB0mIIMQETy
	 CWUnzoozHffVFW+3kNQAR+5eZfOt8WL9NJZDm7IurXpDWAQGq3lPqsBFWQxn69L5WK
	 bwy1zF0Iy9RBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A5D1040661;
	Mon,  7 Dec 2026 10:32:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C50C425C
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:32:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B6FF4606F2
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:32:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7gB9BsmUOAXq for <u-boot@lists.u-boot-project.org>;
 Mon,  7 Dec 2026 10:32:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 14EC8606E5
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=148.163.150.75
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=148.163.150.75;
 helo=mx0a-0002e601.pphosted.com; envelope-from=u-kumar1@ti.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com
 header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=DcF0UUz4; 
 dkim=pass (1024-bit key,
 unprotected) header.d=ticloud.onmicrosoft.com
 header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256
 header.s=selector1-ticloud-onmicrosoft-com header.b=acQdl/aP
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com
 [148.163.150.75])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 14EC8606E5
 for <u-boot@lists.u-boot-project.org>; Mon,  7 Dec 2026 10:32:46 +0000 (UTC)
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
 by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B7APccH3053501;
 Mon, 7 Dec 2026 04:32:45 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=
 proofpoint-05-2026; bh=01Gu2aA2IiANiDjrJEHtsPqy8AlaFZoG+GiaRUZNB
 wQ=; b=DcF0UUz4tS3rJjhS6PvA4aM0rPojzSNh0GPwbb8nJjRsmnnuAhXz1mBoD
 zQ/fClwXKxTfo8pmS17J9mMFaopCAkmOP8kyDuEIUvL3bM65oB5hUA7QNTTOYuR5
 BUNGk6YH8Zvi8LUgtJzHFCJojw8/kVuYSJSMCh35shrJihaDb6ofd3Di3J5eNKLe
 HyZASqArw+ZcwS22QPU3A5AdkOnbMl/e0WY9Y+EYA+o77n2BAuo5SaI5ZvHlEMK2
 eScwN5RgxonwMwh3DM0q7NXVDDm44ekTFQn8zQKiyjOQr6wbodS1R/NEuVwVTSRm
 XKgYZDAk7R+R2C2G6W8gpNqIrBVVw==
Received: from ch5pr02cu005.outbound.protection.outlook.com
 (mail-northcentralusazon11012014.outbound.protection.outlook.com
 [40.107.200.14])
 by m0384305.ppops.net (PPS) with ESMTPS id 4jdnqxsk6y-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Mon, 07 Dec 2026 04:32:45 -0600 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=01Gu2aA2IiANiDjrJEHtsPqy8AlaFZoG+GiaRUZNBwQ=;
 b=acQdl/aPrZAX49fXeiGJFxfg4RHEc3VavUH47+EiHnBzz+uaDlG50cGlTnLkRRANEIfu1eU4x/wUpBYyh+EE83+PNXA5LOdzu59DZBuCqi6Y2v469yRI6cRLfkLu4G1Ux8O/WBvrYgIefin9+1SY8ILqNnIrHEMF6Bf1RZiqz2M=
Received: from MW4PR04CA0387.namprd04.prod.outlook.com (2603:10b6:303:81::32)
 by IA3PR10MB8516.namprd10.prod.outlook.com (2603:10b6:208:57d::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 10:32:39 +0000
Received: from CO1PEPF0001885C.namprd02.prod.outlook.com
 (2603:10b6:303:81:cafe::ad) by MW4PR04CA0387.outlook.office365.com
 (2603:10b6:303:81::32) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:32:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com;
 dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 CO1PEPF0001885C.mail.protection.outlook.com (10.167.249.245) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:32:38 +0000
Received: from DFLE203.ent.ti.com (10.64.6.61) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 04:31:51 -0600
Received: from DFLE212.ent.ti.com (10.64.6.70) by DFLE203.ent.ti.com
 (10.64.6.61) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Mon, 7 Dec
 2026 04:31:51 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE212.ent.ti.com
 (10.64.6.70) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Mon, 7 Dec 2026 04:31:51 -0600
Received: from [172.24.22.255] (lt5cg60819vj.dhcp.ti.com [172.24.22.255])
 by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B7AVlJ82906985;
 Mon, 7 Dec 2026 04:31:48 -0600
Message-ID: <8a548730-e107-410f-bb62-2aa0c06b653f@ti.com>
Date: Mon, 7 Dec 2026 16:01:47 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] configs: j721e_evm_a72_defconfig: Enable config to
 auto-probe the Sierra PHY
To: "Garg, Aksh" <a-garg7@ti.com>, "trini@konsulko.com" <trini@konsulko.com>, 
 "u-boot@lists.u-boot-project.org" <u-boot@lists.u-boot-project.org>
CC: "Vadapalli, Siddharth" <s-vadapalli@ti.com>, "Anwar, Md Danish"
 <danishanwar@ti.com>, <u-kumar1@ti.com>, <chandru@ti.com>
References: <20261204105549.667127-1-a-garg7@ti.com>
 <20261204105549.667127-3-a-garg7@ti.com>
 <4f03f416-2420-4794-a16f-5dcffb8fa6d6@ti.com>
 <f4767951-c3d0-4e98-8f5f-04994c8a8de5@ti.com>
 <55a96ba4-e6d5-4b89-95a0-82883378df94@ti.com>
 <dc7cd234-e8db-4d72-9645-67bc70fa1a2d@ti.com>
 <868e2f2e-4cb9-487b-991b-97e915c7d57d@ti.com>
 <7e9a1732-789e-491d-9349-d013f0196afd@ti.com>
Content-Language: en-US
From: "Kumar, Udit" <u-kumar1@ti.com>
In-Reply-To: <7e9a1732-789e-491d-9349-d013f0196afd@ti.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF0001885C:EE_|IA3PR10MB8516:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fd46cd2-1d2e-483b-9628-08df544d6a9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026140227099003|261021121427099003|261028144727099003|261022075727099003|261026121527099003|261022105027099003|261009223027099003|4143699003|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info: 87OdjCkUeOK9YHVPZ0RSLF1bOYzVmsuCHfq1uyCfAvGlkcVYhWzgANpX7jd1UAm2e8sO6fc/uGwHhhSV24+HWG3o3kK6QmmNyOtMb6oep5KlNytf1as67ZDOoYtL+qeV5aNrShBQb2UPb747tS+fD6GPa4w4q9GC0FVzRc53QsoFjJ4f05hbTNSlOrdLpCYhIu9cO4x8FKiEBeSVo60bHDHC0v/vWCKhnf4cpn378jxd5BSmnQ2E7D1k/MITC91MdyDUehouh3XIfs73AA0170i9DmL4whMtyWEJtyhj4SBdSqYyiAr34X9V0VLrabkWDjREJjdqkEHgCZsOEkvYIBziKw4z2KKatq/qxvxlgrTzlg9XuSgFUeG9OoBRgxmGhDt3EZf0iX8YkfQNja+nGjY4//8FstBmPkHax2AruIRssd7v6m37rJodHz4sYi2Cm5fAhL3+7UkLMkLw5ABZboaYNqDnTmXix+mtsiBQWwDqh9NzxMIZfJlJim2pipLuDm4aS75IGXFG0Ha2pp1N7H3/XYY4koQjDyO+HMCfJ+4q43TUj8BEr5Le2c57qJBoKX1NFHxfdnnOqt20gwFkxiNbZ3TcjCq8UhdALFi3cMNs5hMGIAI72UA3pd3nUVqsfJ40KSIQ8+KKorm9QhsYsA==
X-Forefront-Antispam-Report: CIP:198.47.21.194; CTRY:US; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:flwvzet200.ext.ti.com; PTR:ErrorRetry; CAT:NONE;
 SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261021121427099003)(261028144727099003)(261022075727099003)(261026121527099003)(261022105027099003)(261009223027099003)(4143699003)(6133799003)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: oWhI28qFGpZ8Yg/X++vKiDUZS/VZ2WfJOTTpqgNqJEEjJ6k0UonQBkCjHrI2ve86y0oPMOGmNByewBViwIgRxXVw9WXo+fFaEWoUDhoC+l4A9wUbiSuGR4vyG1sv2oAmrrNsmUUSn3OH49dSvdYC5PxLkTcQFdKqTtEiaIEKjBztDqH5IVVA1r8uxnV860v+RoanSb2w30xJJP06T1lLZ6N/rED2sYR3YdsnUXXJ9zkGAP3Fi8coLZy7Hu4ydpSoE494jlSQW2sDIo9ykucRRVBZOZ8cka5916LZrTB1pkdK/Afvs6tgZS9BlsohuYIS+BpLpgMwJuGtKpjQLU+IKkt5bROnhp5LzDbGBUbsZNeHpi4DXLitWWMLEe6Ym+8uM7iF8AM0vSwdo6LFw5z2cMWWF4aK7lW2+wDwLS5jUPTKdVTIMYfHPnk+bNYEc102
X-Exchange-RoutingPolicyChecked: X4ioPzBPhPW/ZBHUcmvVEL+BDhpE9C80kdt+wsehW3EbmOUJXdlyJ/wP5MoBYuCQvZ8ZOKQETKH+X3JIOiZlQhYU+AjzV9I622Vy4qE/Gu14dr3i3kB0wUT9/dcexYxDMdJ4vvREvenE0+bf84aV4SEx5CatzxfbPQ5tX+8tpZ7IkJypxXbeeTyJ+wXOtzse7jXep2nPKagYmDXljsWmDMS/8MaPGSyHQrK144K/aoSt2TYR7HvN2DSKGpUQmiGB9+SMquALQN3ARhYzqGJ70/d176oBLtbi+shj0kFLIPywP+vGuE/7iWzaS+2n5sYlDR036+VTMJC1mIHb5PUqVA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:32:38.6453 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fd46cd2-1d2e-483b-9628-08df544d6a9d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7; Ip=[198.47.21.194];
 Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: CO1PEPF0001885C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8516
X-Authority-Analysis: v=2.4 cv=a7GlZkSF c=1 sm=1 tr=0 ts=6b168b4d cx=c_pps
 a=3EeCZaq8L1ZepF5DamB/SA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=P-IC7800AAAA:8 a=sozttTNsAAAA:8
 a=XUSuo4379cSl3CiJCmkA:9 a=QEXdDO2ut3YA:10 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX3omZ94BeGWDb
 M85ZYXM24uuX2hoGJQw27YHYI+TptTW+Sxgqze1/8FGidW52X398nSRp9th3do0Ap0Y0AUWgwFI
 6M/3CxPRcxF/piBpWYMPJxbVnzWRo40=
X-Proofpoint-ORIG-GUID: 3KZdMlaOjmxlvjaA_yN6CpZu8UBFc8zW
X-Proofpoint-GUID: 3KZdMlaOjmxlvjaA_yN6CpZu8UBFc8zW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX8wFQGC1eVEFy
 T8l0tNWV56wHqL35dZ/JRZjBXy0itgHr/osdkJR8tRqq8wX/Tg/EoYxN5YroiDZ6N7iurthmZJ7
 GY+qXHAVCdfPv1zhod0bc4mxlvjBlFW1kDI+iTC8XDmYUjh06AKUvexqoE7craKBZMbfYS038jZ
 Ff6QG4Nf1oUiAbSlMexb1PE1jl9VRxkf+EKhHO+yr3jhpXcYZwGU1jv1WUMcLQut34XZixuscp+
 0AMwZZdZxcYdVj5NZTOFMv3HU8GGmCyFE+1gSe8PzDMP/6MfNETpoJ5EQCsfvREc9BYz23N+ofY
 iAAH+240VlcENi7+3QiffrdOMMvgQ3z38HmAAyS7nUY70pgaXtvpZRHty6L9TPfF4eqE/kUtKIw
 P9s2G2EtBQEmctpR+WqmJE+crm0n6i+oj2KxA9a9DmVv1RSYZUN3vTJa+LxlMDNxzL+JZXaDQcY
 GPa43q+tCzwoKlb63NQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 suspectscore=0 adultscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070030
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



On 12/7/2026 3:42 PM, Garg, Aksh wrote:
> On 07/12/26 15:06, Kumar, Udit wrote:
>>
>>
>> On 12/7/2026 2:52 PM, Garg, Aksh wrote:
>>> On 07/12/26 13:07, Kumar, Udit wrote:
>>>>
>>>>
>>>> On 12/7/2026 10:43 AM, Garg, Aksh wrote:
>>>>> On 05/12/26 14:05, Kumar, Udit wrote:
>>>>>>
>>>>>>
>>>>>> On 12/4/2026 4:25 PM, Aksh Garg wrote:
>>>>>>> TI's J721E EVM requires U-Boot to configure the Cadence Sierra PHY
>>>>>>> unconditionally after binding. This prevents any rproc firmware to
>>>>>>> configure the PHY, preventing multi-core race conditions.
>>>>>>>
>>>>>>> Enable the PHY_CADENCE_SIERRA_AUTO_PROBE config for this purpose.
>>>>>>>
>>>>>>> Signed-off-by: Aksh Garg <a-garg7@ti.com>
>>>>>>> ---
>>>>>>>     configs/j721e_evm_a72_defconfig | 1 +
>>>>>>>     1 file changed, 1 insertion(+)
>>>>>>>
>>>>>>> diff --git a/configs/j721e_evm_a72_defconfig b/configs/j721e_evm_a72_defconfig
>>>>>>> index ed94fff08853..e1c218062666 100644
>>>>>>> --- a/configs/j721e_evm_a72_defconfig
>>>>>>> +++ b/configs/j721e_evm_a72_defconfig
>>>>>>> @@ -155,6 +155,7 @@ CONFIG_TI_AM65_CPSW_NUSS=y
>>>>>>>     CONFIG_PHY=y
>>>>>>>     CONFIG_SPL_PHY=y
>>>>>>>     CONFIG_PHY_CADENCE_SIERRA=y
>>>>>>> +CONFIG_PHY_CADENCE_SIERRA_AUTO_PROBE=y
>>>>>>
>>>>>> Do you think adding this config in R5 stage will be better place to
>>>>>> configure this phy.
>>>>>> in case of falcon boot, this stage might be skipped
>>>>>
>>>>> During falcon boot, the rproc firmwares are not loaded by U-Boot, but it
>>>>> would be the rproc framework of Linux which would load these firmwares
>>>>> later. In this case, we won't face the issue of multiple cores trying to
>>>>> configure the PHY.
>>>>>
>>>>
>>>>
>>>> In normal boot
>>>> Step 1) Load rproc fw (rproc fw configures phy)
>>>> step 2) Linux comes up, since phy is already configured, Linux skip phy
>>>> configurations [0][1]
>>>>
>>>> With this patch, you are doing step 0), where A core configure the phy
>>>> and later rproc and Linux skip phy configuration
>>>
>>> For Linux to read the regmap to check for already_configured, it has to
>>> send power_on request for that PHY instance to DM. If rproc firmware
>>> (running on R5 core) configured the PHY instance, this request from
>>> Linux (running on A72 core) would be rejected by DM resulting in the
>>> probe to be deferred. Hence, step 0 becomes a necessary step here.
>>>
>>
>> This is what i said, step 0 is fixing issue with A core u-boot comes in
>> flow.
>>
>>>>
>>>> Problem is same even with falcon boot.
>>>> How will you ensure, Linux phy system comes first before rproc loading
>>>
>>> As I mentioned before, we cannot configure the PHY at the R5 stage, as
>>> we would end-up in the same issue as mentioned above.
>>>
>>
>> How you will end up same situation ?
>>
>> R5 stage configure the phy, now on some or this core, you load other
>> firmware and firmware skip phy configuration if already configured.
>>
> 
> When R5 core configures the PHY at the R5 stage, it becomes the owner of
> that PHY subsystem. For SerDes, we have power-domain as
> "TI_SCI_PD_EXCLUSIVE" in device tree.
> 

There is no DM when SPL is running.
So in DM records, there is no owner for such devices.

Chandru ?


> Later, when Linux boots and probes the PHY driver, it reads a register
> to determine whether the PHY is already configured (and skips the
> configuration if it is already configured). However, to read the
> register, the Linux first sends the power_on request to the DM. Because
> the power domain is exclusive and R5 core became the owner of the PHY
> instance, this request by A72 core is rejected by the DM, and hence we
> would see the probe to be deferred for the drivers which uses the PHY
> (e.g., PCIe).
> 
>>
>>
>>> Typically, the rproc firmwares are loaded by Linux at the later stage.
>>> However, if we encounter the rproc firmwares to be loaded even before
>>> the PHY is configured by Linux during falcon mode, we can eliminate this
>>> issue by making the PHY as built-in module, keeping ti_k3_r5_remoteproc
>>> as loaded module in Linux for falcon mode.
>>>
>>
>> Phy as built-in does not have upstream path.
>>
>>>>   > [0]
>>>> https://elixir.bootlin.com/linux/v7.3.4/source/drivers/phy/cadence/phy-cadence-torrent.c#L2968
>>>> [1]
>>>> https://elixir.bootlin.com/linux/v7.3.4/source/drivers/phy/cadence/phy-cadence-torrent.c#L1612
>>>>
>>>>
>>>>> Other than this, if we configure PHY from the R5 stage, we create the
>>>>> same multi-core conflict problem: when Linux boots later and the PHY
>>>>> subsystem (running on A72) attempts to configure the same PHY instance,
>>>>> it gets rejected as multiple cores cannot configure the same instance.
>>>>> Hence, the A72 core (where Linux runs) should be the one configuring the
>>>>> PHY.
>>>>>
>>>>>>
>>>>>>>     CONFIG_PHY_J721E_WIZ=y
>>>>>>>     CONFIG_PINCTRL=y
>>>>>>>     # CONFIG_PINCTRL_GENERIC is not set
>>>>>>
>>>>>
>>>>
>>>
>>
> 

